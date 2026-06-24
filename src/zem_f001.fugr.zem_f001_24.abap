DEFINE sifirbakiyekontrol .

  CLEAR:lt_t003 ,&4 .

  SELECT * FROM zem_t003 INTO CORRESPONDING FIELDS OF TABLE lt_t003 "#EC CI_ALL_FIELDS_NEEDED
        WHERE formn = ( SELECT  MAX( formn ) FROM zem_t003 WHERE bukrs  = &1    AND
                                                                 mtype  = &2    AND
                                                                 accno  = &3  ) AND
              seqno = ( SELECT  MAX( seqno ) FROM zem_t003
                          WHERE  formn = ( SELECT  MAX( formn ) FROM zem_t003 WHERE bukrs  = &1 AND
                                                                                    mtype  = &2 AND
                                                                                    accno  = &3     )
                      ).


  LOOP AT lt_t003 TRANSPORTING NO FIELDS WHERE netwr NE '0.00'.
    &4 = 'X'.
    EXIT.
  ENDLOOP.

END-OF-DEFINITION .



FUNCTION zem_f001_24.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_BUKRS) TYPE  BUKRS
*"     REFERENCE(I_LIFNR) TYPE  ZEM_TT001
*"     REFERENCE(I_UMSKZ) TYPE  ZEM_TT016
*"     VALUE(I_BLART) TYPE  ZEM_TT027 OPTIONAL
*"     REFERENCE(I_KDATE) LIKE  BAPI3008-KEY_DATE
*"     REFERENCE(I_KDAT1) LIKE  BAPI3008-FROM_DATE
*"     REFERENCE(I_KDAT2) LIKE  BAPI3008-TO_DATE
*"     REFERENCE(I_MSTAT) TYPE  ZEM_DE_006
*"     REFERENCE(I_ALLDOC) TYPE  XFELD
*"     REFERENCE(I_DETAIL) TYPE  XFELD
*"     REFERENCE(I_SPRAS) TYPE  LANGU
*"     VALUE(I_UMSCS) TYPE  XFELD OPTIONAL
*"     VALUE(I_BLRCS) TYPE  XFELD OPTIONAL
*"     REFERENCE(I_ITMCS) TYPE  XFELD
*"     VALUE(I_SITMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_OITMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_MUSITEMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_MSTATUS) TYPE  CHAR2 OPTIONAL
*"     VALUE(I_GSBER) TYPE  GSBER OPTIONAL
*"     VALUE(I_NETBK) TYPE  ZEM_T005-NETBK OPTIONAL
*"     VALUE(T_FIELDS) TYPE  TIHTTPNVP OPTIONAL
*"     VALUE(I_DENETIM) TYPE  CHAR1 OPTIONAL
*"     VALUE(I_BPIDVKN) TYPE  ZEM_TT012 OPTIONAL
*"     VALUE(I_BPID) TYPE  CHAR1 OPTIONAL
*"     VALUE(I_SECTOR) TYPE  STRING OPTIONAL
*"  EXPORTING
*"     REFERENCE(T_ITEMS) TYPE  ZEM_TT020
*"     VALUE(E_WARNING) TYPE  CHAR1
*"  TABLES
*"      T_KDACC TYPE  ZEM_TT017
*"      T_TOPLAM TYPE  ZEM_TT032 OPTIONAL
*"----------------------------------------------------------------------

  TYPES :BEGIN OF ty_temp_lfa1 ,
           lifnr    TYPE lifnr,
           stcd2    TYPE stcd2,
           stcd3    TYPE stcd3,
           a1_sperr TYPE sperr,
           a1_loevm TYPE loevm,
           b1_sperr TYPE sperr,
           b1_loevm TYPE loevm,
         END OF ty_temp_lfa1.

  DATA : lt_temp_lfa1    TYPE STANDARD TABLE OF ty_temp_lfa1,
         ls_temp_lfa1    TYPE ty_temp_lfa1,
         lt_accno        TYPE STANDARD TABLE OF ty_temp_lfa1,
         ls_accno        TYPE ty_temp_lfa1,
         lv_upb_typ      TYPE waers,
         lv_addyear      TYPE c,
         lt_split        TYPE TABLE OF string,
         ls_split        TYPE string,
         lv_lifnr        TYPE lifnr,
         lv_kunnr        TYPE kunnr,
         "         lv_umskz        type umskz,
         ls_items        TYPE bapi3008_2,
         lv_litems       TYPE bapi3008_2,
         lty_litems      TYPE TABLE OF bapi3008_2,
         lt_items        TYPE TABLE OF bapi3008_2,
         lt_items_end    TYPE TABLE OF bapi3008_2,
         lt_items2       TYPE TABLE OF bapi3008_2,
         " ls_return        like bapireturn,
         "  lt_return       like table of ls_return,
         ls_lifnr        TYPE zem_s001,
         ls_umskz        TYPE zem_s016,
         lv_lhigh        TYPE i,
         lv_llow         TYPE i,
         lv_count        TYPE i,
         lv_stcd2        TYPE stcd2,
         ls_acc          TYPE zem_s017,
         lt_acc2         TYPE STANDARD TABLE OF zem_s017,

         "         lt_acc          type zem_tt017,
         lv_seqno        TYPE seqno,
         lv_umscn        TYPE i,
         "       lv_cnums        type i,
*         lv_loop         type xfeld,
         lv_budat(10)    TYPE c,
         lv_kdate(8)     TYPE c,
         lv_ocount       TYPE i,
         lv_tcount       TYPE i,
         ls_fields       TYPE ihttpnvp,
         lv_addparam     TYPE c,
         lv_clvkn        TYPE char1,
         lv_loevm        TYPE c,
         lv_sperr        TYPE c,
         lv_cariborc     TYPE c,
         lv_addzero      TYPE c,
         lv_addzero_proc TYPE c,
         lv_mtype        TYPE zem_de_002,
         lv_addmounth(2) TYPE c,
         lv_addmove      TYPE c,
         lv_addmax       TYPE zem_t003-netwr,
         lv_addmin       TYPE zem_t003-netwr,
         lt_t003         TYPE STANDARD TABLE OF zem_t003,
         "ls_t003         type zem_t003,
         lt_lifnr        LIKE i_lifnr,
         " ls_t005         type zem_t005,
         lv_xfeld        TYPE xfeld,
         llty_litems     TYPE TABLE OF bapi3007_2,
         llsy_items      TYPE bapi3007_2,
         "llv_litems       type bapi3007_2,
         lt_t015_bpid    TYPE STANDARD TABLE OF zem_t015,
         ls_t015_bpid    TYPE zem_t015,
         lt_t018         TYPE TABLE OF  zem_t018,
         ls_t018         TYPE   zem_t018.


  DATA : BEGIN OF ly_lifnr OCCURS 0         ,
           stcd2 LIKE lfa1-stcd2,
           accno LIKE lfa1-lifnr,
           name1 TYPE text100,
           land1 LIKE lfa1-land1,
         END   OF ly_lifnr                  .

  DATA : BEGIN OF ls_ty_lifnr                  ,
           stcd2 LIKE lfa1-stcd2,
           accno LIKE lfa1-lifnr,
           name1 TYPE text100,
           land1 LIKE lfa1-land1,
         END   OF ls_ty_lifnr                  .

  TYPES : BEGIN OF tt_lifnr_Sel      ,
            stcd2 LIKE lfa1-stcd2,
            lifnr LIKE lfa1-lifnr,
            name1 TYPE text100,
            land1 LIKE lfa1-land1,
          END   OF tt_lifnr_Sel               .
*


  DATA: lt_lifnrbuf TYPE TABLE OF tt_lifnr_Sel,
        ls_lifnrbuf TYPE tt_lifnr_Sel.
*  data : begin of lt_umskz occurs 0         ,
*           umskz type umskz,
*         end of lt_umskz                    .

*  data : begin of lt_t074u occurs 0         ,
*           umskz type umskz,
*         end of lt_t074u                    .

  RANGES: lr_brsch FOR kna1-brsch.

*  select single * into ls_t005 from zem_t005 where bukrs = i_bukrs. "#EC CI_ALL_FIELDS_NEEDED
*  select waers from t001 into lv_upb_typ up to 1 rows where bukrs = i_bukrs.
*  endselect.

  IF lv_upb_typ IS INITIAL. lv_upb_typ = 'TRY'. ENDIF.


  SPLIT i_sector  AT ','  INTO TABLE lt_split.
  DESCRIBE TABLE lt_split LINES lv_count.

  DATA lt_t058 TYPE TABLE OF zem_t058  .

  DATA ls_t058 TYPE zem_t058  .

  DATA llty_litems2 TYPE TABLE OF bapi3008_2 .

  SELECT mandt
bukrs
obukr
rfcdest
      FROM zem_t058 INTO TABLE lt_t058
    WHERE bukrs EQ i_bukrs .  "#EC CI_NOORDER

  RANGES lr_umskz FOR bseg-umskz.

  SORT t_fields BY name.

  READ TABLE t_fields INTO ls_fields WITH KEY name = 'addchose' BINARY SEARCH.

  IF ls_fields-value IS NOT INITIAL.
    lv_addparam = ls_fields-value .

    CLEAR:ls_fields. READ TABLE t_fields INTO ls_fields WITH KEY name = 'addmove'    BINARY SEARCH. lv_addmove   = ls_fields-value.
    CLEAR:ls_fields. READ TABLE t_fields INTO ls_fields WITH KEY name = 'addmounths' BINARY SEARCH. lv_addmounth = ls_fields-value.
    CLEAR:ls_fields. READ TABLE t_fields INTO ls_fields WITH KEY name = 'addmax'     BINARY SEARCH. lv_addmax    = ls_fields-value.
    CLEAR:ls_fields. READ TABLE t_fields INTO ls_fields WITH KEY name = 'addmin'     BINARY SEARCH. lv_addmin    = ls_fields-value.
    CLEAR:ls_fields. READ TABLE t_fields INTO ls_fields WITH KEY name = 'addyear'    BINARY SEARCH. lv_addyear   = ls_fields-value.
    CLEAR:ls_fields. READ TABLE t_fields INTO ls_fields WITH KEY name = 'addzero'    BINARY SEARCH. lv_addzero   = ls_fields-value.

  ENDIF.

  CLEAR:ls_fields. READ TABLE t_fields INTO ls_fields WITH KEY name = 'vkncol'   BINARY SEARCH. lv_clvkn    = ls_fields-value.
  CLEAR:ls_fields. READ TABLE t_fields INTO ls_fields WITH KEY name = 'loevm'    BINARY SEARCH. lv_loevm    = ls_fields-value.
  CLEAR:ls_fields. READ TABLE t_fields INTO ls_fields WITH KEY name = 'sperr'    BINARY SEARCH. lv_sperr    = ls_fields-value.
  CLEAR:ls_fields. READ TABLE t_fields INTO ls_fields WITH KEY name = 'cariborc' BINARY SEARCH. lv_cariborc = ls_fields-value.


  RANGES :lr_pafkt FOR zem_t015-pafkt.
  lr_pafkt-sign = 'I'.
  lr_pafkt-option = 'EQ'.
  lr_pafkt-low = '99'.
  APPEND lr_pafkt.


  lv_mtype = '02'.
  IF i_denetim EQ 1.
    lv_mtype = '07'.

    lr_pafkt-sign = 'I'.
    lr_pafkt-option = 'EQ'.
    lr_pafkt-low = '94'.
    APPEND lr_pafkt.

  ELSE.

    lr_pafkt-sign = 'I'.
    lr_pafkt-option = 'EQ'.
    lr_pafkt-low = '97'.
    APPEND lr_pafkt.

  ENDIF.


  IF lv_count > 1.
    LOOP AT lt_split INTO ls_split.
      IF sy-tabix <> 1.
        lr_brsch-sign = 'I'.
        lr_brsch-option = 'EQ'.
        lr_brsch-low = ls_split.
        APPEND lr_brsch.
      ENDIF.
    ENDLOOP.
  ENDIF.

  IF i_alldoc NE 'X'.

    SELECT stcd2 lifnr name1 land1 INTO CORRESPONDING FIELDS OF TABLE lt_lifnrbuf FROM lfa1 AS a1 "#EC CI_ALL_FIELDS_NEEDED
                                                           INNER JOIN zem_t017 AS b1
                                                                   ON a1~lifnr EQ b1~accno
                                                                WHERE b1~cares EQ sy-uname
                                                                  AND b1~btype EQ 'K'
                                                                  AND a1~brsch IN lr_brsch
                                                                  AND b1~bukrs EQ i_bukrs.  "#EC CI_NOORDER
  ENDIF.

  SORT lt_lifnrbuf BY lifnr.

  lt_lifnr[] = i_lifnr .
  LOOP AT lt_lifnr INTO ls_lifnr .

    TRANSLATE ls_lifnr-sign   TO UPPER CASE .
    TRANSLATE ls_lifnr-option TO UPPER CASE .

    IF ls_lifnr-low+0(1)  CA '0123456789' . UNPACK ls_lifnr-low  TO ls_lifnr-low  . ENDIF .
    IF ls_lifnr-high+0(1) CA '0123456789' . UNPACK ls_lifnr-high TO ls_lifnr-high . ENDIF .

    MODIFY lt_lifnr FROM ls_lifnr .
  ENDLOOP .

  "perform user_exit_additional_data(zem_p000) "tables lt_lifnr     "#EC PF_TAB_CAT
  "using  'K'  .
  .
  DESCRIBE TABLE i_lifnr LINES lv_count.
  DESCRIBE TABLE i_umskz LINES lv_umscn.

  IF i_itmcs EQ 'X'.
    lv_kdate = i_kdate. date lv_kdate lv_budat.
  ELSE.
    lv_kdate = i_kdat2. date lv_kdate lv_budat.
  ENDIF.


  e_warning = '0'.
  IF lv_count GT 0.

    LOOP AT lt_lifnr INTO ls_lifnr.

      TRANSLATE ls_lifnr-option TO UPPER CASE.

      IF ls_lifnr-high IS NOT INITIAL AND ls_lifnr-option EQ 'BT'.

        lv_lhigh = ls_lifnr-high.
        lv_llow  = ls_lifnr-low.

        lv_count = lv_lhigh - lv_llow + 1.

        DO lv_count TIMES.

          lv_lifnr = lv_llow.

          CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
            EXPORTING
              input  = lv_lifnr
            IMPORTING
              output = lv_lifnr.


          IF lv_clvkn = 'X'.

            SORT lt_accno BY lifnr.
            READ TABLE lt_accno INTO ls_accno WITH KEY lifnr = lv_lifnr BINARY SEARCH.

            IF sy-subrc NE 0.
              SELECT SINGLE TaxNumber2
  FROM I_Supplier
  WHERE Supplier = @lv_lifnr
  INTO @lv_stcd2.

              IF sy-subrc EQ 0 AND lv_stcd2 IS NOT INITIAL.
                SELECT a1~lifnr
                        a1~stcd2
                        a1~stcd3
                        a1~sperr AS a1_sperr
                        a1~loevm AS a1_loevm
                        b1~sperr AS b1_sperr
                        b1~loevm AS b1_loevm  INTO CORRESPONDING FIELDS OF TABLE lt_temp_lfa1  FROM lfa1 AS a1
                                                                                         INNER JOIN lfb1 AS b1 ON b1~lifnr EQ a1~lifnr
                                                                                                            WHERE a1~stcd2 EQ lv_stcd2
                                                                                                              AND a1~brsch IN lr_brsch
                                                                                                              AND b1~bukrs EQ i_bukrs.  "#EC CI_NOORDER

              ENDIF.

            ENDIF.


          ELSE.

            SELECT a1~lifnr
                   a1~stcd2
                   a1~stcd3
                   a1~sperr AS a1_sperr
                   a1~loevm AS a1_loevm
                   b1~sperr AS b1_sperr
                   b1~loevm AS b1_loevm   INTO CORRESPONDING FIELDS OF TABLE lt_temp_lfa1  FROM lfa1 AS a1
                                                                                     INNER JOIN lfb1 AS b1  ON b1~lifnr EQ a1~lifnr
                                                                                                         WHERE a1~lifnr EQ lv_lifnr
                                                                                                           AND a1~brsch IN lr_brsch
                                                                                                           AND b1~bukrs EQ i_bukrs.  "#EC CI_NOORDER

          ENDIF.


          IF lv_loevm NE 'X'.
            DELETE lt_temp_lfa1 WHERE b1_loevm = 'X' OR a1_loevm = 'X'. "#EC CI_STDSEQ
          ENDIF.

          IF lt_temp_lfa1 IS INITIAL.
            e_warning = '4'.
          ENDIF.

          IF lv_sperr NE 'X'.
            DELETE lt_temp_lfa1 WHERE b1_sperr = 'X' OR a1_sperr = 'X'. "#EC CI_STDSEQ
          ENDIF.

          IF lt_temp_lfa1 IS INITIAL.
            e_warning = '3'.
          ENDIF.

          LOOP AT lt_temp_lfa1 INTO ls_temp_lfa1.  "#EC CI_NESTED
            ls_accno-lifnr = ls_temp_lfa1-lifnr.
            APPEND ls_accno TO lt_accno.

            IF i_alldoc EQ 'X'.
              lv_xfeld = 'X'.
            ELSE.
              READ TABLE lt_lifnrbuf TRANSPORTING NO FIELDS WITH KEY lifnr = ls_temp_lfa1-lifnr BINARY SEARCH.
              IF sy-subrc EQ 0.
                lv_xfeld = 'X'.
              ELSE.
                lv_xfeld = ''.
              ENDIF.
            ENDIF.

            IF lv_xfeld EQ 'X'.

              IF i_itmcs EQ 'X'.

                CALL FUNCTION 'BAPI_AP_ACC_GETOPENITEMS'
                  EXPORTING
                    companycode = i_bukrs
                    vendor      = ls_temp_lfa1-lifnr
                    keydate     = i_kdate
                    noteditems  = ' '
                  TABLES
                    lineitems   = lty_litems.

                LOOP AT lt_t058 INTO ls_t058 .  "#EC CI_NESTED
                  CLEAR llty_litems2[] .
                  IF ls_t058-rfcdest IS INITIAL .
*                    call function 'BAPI_AP_ACC_GETOPENITEMS'
*                      exporting
*                        companycode = lt_t058-obukr
*                        vendor      = ls_temp_lfa1-lifnr
*                        keydate     = i_kdate
*                        noteditems  = ' '
*                      importing
*                        return      = ls_return
*                      tables
*                        lineitems   = llty_litems2.
                  ELSE .
*                    call function 'ZBAPI_AP_ACC_GETOPENITEMS' destination lt_t058-rfcdest
*                      exporting
*                        companycode = lt_t058-obukr
*                        stcd2       = ls_temp_lfa1-stcd2
*                        keydate     = i_kdate
*                        noteditems  = ' '
*                      importing
*                        return      = ls_return
*                      tables
*                        lineitems   = llty_litems2.
                  ENDIF .

                  APPEND LINES OF llty_litems2 TO lty_litems .
                ENDLOOP .

              ENDIF.

              IF i_gsber IS NOT INITIAL . DELETE lty_litems WHERE bus_area NE i_gsber . ENDIF . "#EC CI_STDSEQ

              " Tüm Carileri ve Açık Kalemleri Seçtiyse 0'lı bakiyeler gelsin
              DESCRIBE TABLE lty_litems LINES lv_tcount.
              LOOP AT lty_litems INTO lv_litems WHERE sp_gl_ind IS NOT INITIAL. ADD 1 TO lv_ocount. ENDLOOP. "#EC CI_STDSEQ
              CLEAR lv_litems.



              IF lv_addzero = 't' AND  lty_litems[] IS INITIAL.
                sifirbakiyekontrol i_bukrs '02' ls_temp_lfa1-lifnr lv_addzero_proc. "#EC CI_STDSEQ
              ELSE.
                lv_addzero_proc = 'X'.
              ENDIF.


              IF ( lty_litems[] IS INITIAL OR ( lv_tcount EQ lv_ocount ) ) AND i_itmcs EQ 'X' AND  lv_addzero_proc EQ 'X'. "and i_mstatus eq '01'.
                lv_litems-comp_code    = i_bukrs.
                lv_litems-vendor       = ls_temp_lfa1-lifnr.
                lv_litems-currency     = lv_upb_typ.
                lv_litems-loc_currcy   = lv_upb_typ.
                lv_litems-db_cr_ind    = 'S'.
                lv_litems-lc_amount    = CONV #( 0 ).
                lv_litems-amt_doccur   = CONV #( 0 ).
                APPEND lv_litems TO lty_litems. CLEAR lv_litems.
              ENDIF.

*            clear lt_items[] .
              " append: ls_return to lt_return.
              LOOP AT lty_litems INTO lv_litems.  "#EC CI_NESTED
                lv_litems-vendor = lv_lifnr.MODIFY lty_litems FROM lv_litems.
              ENDLOOP.
              APPEND LINES OF lty_litems TO lt_items_end.
              CLEAR: lv_ocount, lv_tcount.

            ENDIF.

            CLEAR : lty_litems.

          ENDLOOP.

          CLEAR:lv_lifnr.
          ADD 1 TO lv_llow.

        ENDDO.

        lv_xfeld = ''.

      ELSEIF ls_lifnr-high IS INITIAL AND ls_lifnr-option EQ 'EQ'.

        lv_lifnr = ls_lifnr-low.

        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
          EXPORTING
            input  = lv_lifnr
          IMPORTING
            output = lv_lifnr.


        IF lv_clvkn = 'X'.

          SORT lt_accno BY lifnr.                      "#EC CI_SORTLOOP
          READ TABLE lt_accno INTO ls_accno WITH KEY lifnr = lv_lifnr BINARY SEARCH.

          IF sy-subrc NE 0.

            SELECT SINGLE taxnumber2 FROM i_supplier INTO @lv_stcd2 WHERE supplier = @lv_lifnr.

            IF sy-subrc EQ 0 AND lv_stcd2 IS NOT INITIAL.
              SELECT a1~lifnr
                      a1~stcd2
                      a1~stcd3
                      a1~sperr AS a1_sperr
                      a1~loevm AS a1_loevm
                      b1~sperr AS b1_sperr
                      b1~loevm AS b1_loevm   INTO CORRESPONDING FIELDS OF TABLE lt_temp_lfa1  FROM lfa1  AS a1
                                                                                          INNER JOIN lfb1 AS b1 ON b1~lifnr EQ a1~lifnr
                                                                                                             WHERE a1~stcd2 EQ lv_stcd2
                                                                                                               AND a1~brsch IN lr_brsch
                                                                                                              AND  b1~bukrs EQ i_bukrs.  "#EC CI_NOORDER

            ENDIF.
            .

          ENDIF.


        ELSE.

          SELECT a1~lifnr
                               a1~stcd2
                               a1~stcd3
                               a1~sperr AS a1_sperr
                               a1~loevm AS a1_loevm
                               b1~sperr AS b1_sperr
                               b1~loevm AS b1_loevm   INTO CORRESPONDING FIELDS OF TABLE lt_temp_lfa1  FROM lfa1  AS a1
                                                                                INNER JOIN lfb1 AS b1 ON b1~lifnr EQ a1~lifnr
                                                                                                   WHERE a1~lifnr EQ lv_lifnr
                                                                                                     AND a1~brsch IN lr_brsch
                                                                                                     AND b1~bukrs EQ i_bukrs.  "#EC CI_NOORDER

        ENDIF.

        IF lv_loevm NE 'X'.
          DELETE lt_temp_lfa1 WHERE b1_loevm = 'X' OR a1_loevm = 'X'. "#EC CI_STDSEQ
        ENDIF.
        IF lt_temp_lfa1 IS INITIAL.
          e_warning = '4'.
        ENDIF.

        IF lv_sperr NE 'X'.
          DELETE lt_temp_lfa1 WHERE b1_sperr = 'X' OR a1_sperr = 'X'. "#EC CI_STDSEQ
        ENDIF.
        IF lt_temp_lfa1 IS INITIAL.
          e_warning = '3'.
        ENDIF.


        LOOP AT lt_temp_lfa1 INTO ls_temp_lfa1.  "#EC CI_NESTED
          ls_accno-lifnr = ls_temp_lfa1-lifnr.
          APPEND ls_accno TO lt_accno.

          IF i_alldoc EQ 'X'.

            lv_xfeld = 'X'.

          ELSE.

            READ TABLE lt_lifnrbuf TRANSPORTING NO FIELDS WITH KEY lifnr = ls_temp_lfa1-lifnr BINARY SEARCH.
            IF sy-subrc EQ 0.
              lv_xfeld = 'X'.
            ELSE.
              lv_xfeld = ''.
            ENDIF.

          ENDIF.


          IF lv_xfeld EQ 'X'.

            IF i_itmcs EQ 'X'.


              CALL FUNCTION 'BAPI_AP_ACC_GETOPENITEMS'
                EXPORTING
                  companycode = i_bukrs
                  vendor      = ls_temp_lfa1-lifnr
                  keydate     = i_kdate
                  noteditems  = ' '
                TABLES
                  lineitems   = lty_litems.

              LOOP AT lt_t058 INTO ls_t058 .  "#EC CI_NESTED
                CLEAR llty_litems2[] .
                IF ls_t058-rfcdest IS INITIAL .
*                  call function 'BAPI_AP_ACC_GETOPENITEMS'
*                    exporting
*                      companycode = lt_t058-obukr
*                      vendor      = ls_temp_lfa1-lifnr
*                      keydate     = i_kdate
*                      noteditems  = ' '
*                    importing
*                      return      = ls_return
*                    tables
*                      lineitems   = llty_litems2.
                ELSE .
*                  call function 'ZBAPI_AP_ACC_GETOPENITEMS' destination lt_t058-rfcdest
*                    exporting
*                      companycode = lt_t058-obukr
*                      stcd2       = ls_temp_lfa1-stcd2
*                      keydate     = i_kdate
*                      noteditems  = ' '
*                    importing
*                      return      = ls_return
*                    tables
*                      lineitems   = llty_litems2.
                ENDIF .

                APPEND LINES OF llty_litems2 TO lty_litems .
              ENDLOOP .
            ELSE.



              CALL FUNCTION 'BAPI_AP_ACC_GETSTATEMENT'
                EXPORTING
                  companycode = i_bukrs
                  vendor      = ls_temp_lfa1-lifnr
                  date_from   = i_kdat1
                  date_to     = i_kdat2
                  noteditems  = ' '
                TABLES
                  lineitems   = lty_litems.

            ENDIF.

**********************************************************************
* - Oto için yapılan eklemedeki hata ..
**********************************************************************
***          if i_itmcs eq 'X'.
***
***            call function 'BAPI_AP_ACC_GETOPENITEMS'
***              exporting
***                companycode = i_bukrs
***                vendor      = lv_lifnr
***                keydate     = i_kdate
***                noteditems  = ' '
***              importing
***                return      = ls_return
***              tables
***                lineitems   = lt_items.
***
***          else.
***
***            call function 'BAPI_AP_ACC_GETSTATEMENT'
***              exporting
***                companycode = i_bukrs
***                vendor      = lv_lifnr
***                date_from   = i_kdat1
***                date_to     = i_kdat2
***                noteditems  = ' '
***              importing
***                return      = ls_return
***              tables
***                lineitems   = lt_items.
***
***          endif.
***
***          loop at lt_items into lv_litems .
***            move i_bukrs to lv_litems-comp_code .
***            append lv_litems to lty_litems .
***          endloop .

**********************************************************************

            IF i_alldoc EQ 'X' AND i_musitems  EQ 'X' AND i_detail EQ 'X'.


              CLEAR: llty_litems .

              SELECT kunnr  UP TO 1 ROWS INTO lv_kunnr FROM lfa1 WHERE lifnr = lv_lifnr.ENDSELECT.  "#EC CI_NOORDER

              CALL FUNCTION 'BAPI_AR_ACC_GETOPENITEMS'
                EXPORTING
                  companycode = i_bukrs
                  customer    = lv_kunnr
                  keydate     = i_kdate
                  noteditems  = ' '
                TABLES
                  lineitems   = llty_litems.

              FIELD-SYMBOLS:
                <fs_source> TYPE any,
                <fs_target> TYPE any.

              LOOP AT llty_litems INTO llsy_items.  "#EC CI_NESTED
                CLEAR lv_litems.

                " Dinamik olarak tüm alanları kopyala
                DO.
                  ASSIGN COMPONENT sy-index OF STRUCTURE llsy_items TO <fs_source>.
                  ASSIGN COMPONENT sy-index OF STRUCTURE lv_litems TO <fs_target>.
                  IF sy-subrc <> 0.
                    EXIT.
                  ENDIF.
                  <fs_target> = <fs_source>.
                ENDDO.

                " Vendor alanını manuel ekle
                lv_litems-vendor = lv_lifnr.

                " Sonucu tabloya ekle
                APPEND lv_litems TO lty_litems.
                CLEAR lv_litems.
              ENDLOOP.

            ENDIF .

            IF i_gsber IS NOT INITIAL .
              DELETE lty_litems WHERE bus_area NE i_gsber . "#EC CI_STDSEQ
            ENDIF .

            " Tüm Carileri ve Açık Kalemleri Seçtiyse 0'lı bakiyeler gelsin
            DESCRIBE TABLE lty_litems LINES lv_tcount.   "#EC CI_STDSEQ
            LOOP AT lty_litems INTO lv_litems WHERE sp_gl_ind IS NOT INITIAL. ADD 1 TO lv_ocount. ENDLOOP. "#EC CI_STDSEQ
            CLEAR lv_litems.


            IF lv_addzero = 't' AND  lty_litems[] IS INITIAL. "#EC CI_STDSEQ
              sifirbakiyekontrol i_bukrs '02' ls_temp_lfa1-lifnr lv_addzero_proc. "#EC CI_STDSEQ
            ELSE.
              lv_addzero_proc = 'X'.
            ENDIF.


            IF ( lty_litems[] IS INITIAL OR ( lv_tcount EQ lv_ocount ) ) AND i_itmcs EQ 'X' AND  lv_addzero_proc EQ 'X'. " and i_mstatus eq '01'.
              lv_litems-comp_code    = i_bukrs.
              lv_litems-vendor       = ls_temp_lfa1-lifnr.
              lv_litems-currency     = lv_upb_typ.
              lv_litems-loc_currcy   = lv_upb_typ.
              lv_litems-db_cr_ind    = 'S'.
              lv_litems-lc_amount    = CONV #( 0 ).
              lv_litems-amt_doccur   = CONV #( 0 ).
              APPEND lv_litems TO lty_litems. CLEAR lv_litems.
            ENDIF.

*          clear lt_items[] .
            "     append: ls_return to lt_return.
            LOOP AT lty_litems INTO lv_litems.  "#EC CI_NESTED
              lv_litems-vendor = lv_lifnr.
              MODIFY lty_litems FROM lv_litems.
            ENDLOOP.
            APPEND LINES OF lty_litems TO lt_items_end.
            CLEAR: lv_ocount, lv_tcount.

          ENDIF.

          CLEAR : lty_litems.
        ENDLOOP.
        CLEAR:lv_lifnr.
      ENDIF.

    ENDLOOP.

  ELSE.

    IF i_alldoc EQ 'X'.

*      select * from lfa1 into corresponding fields of table lt_lifnr.
*
*      select * from lfb1    "#EC CI_NOFIRST
*               into corresponding fields of table gt_lfb1
*              where bukrs eq i_bukrs.


      SORT lt_accno BY lifnr.
      LOOP AT gt_lfb1.  "#EC CI_NESTED

        IF lv_clvkn = 'X'.

          READ TABLE lt_accno INTO ls_accno WITH KEY lifnr = gt_lfb1-lifnr BINARY SEARCH.

          IF sy-subrc NE 0.

            SELECT SINGLE taxnumber2 FROM i_supplier INTO @lv_stcd2 WHERE supplier = @gt_lfb1-lifnr.

            IF sy-subrc EQ 0 AND lv_stcd2 IS NOT INITIAL.
              SELECT a1~lifnr
                      a1~stcd2
                      a1~stcd3
                      a1~sperr AS a1_sperr
                      a1~loevm AS a1_loevm
                      b1~sperr AS b1_sperr
                      b1~loevm AS b1_loevm   INTO CORRESPONDING FIELDS OF TABLE lt_temp_lfa1  FROM lfa1  AS a1
                                                                                          INNER JOIN lfb1 AS b1 ON b1~lifnr EQ a1~lifnr
                                                                                                             WHERE a1~stcd2 EQ lv_stcd2
                                                                                                               AND a1~brsch IN lr_brsch
                                                                                                               AND b1~bukrs EQ i_bukrs.  "#EC CI_NOORDER

            ENDIF.

          ENDIF.

        ELSE.

          SELECT a1~lifnr
                               a1~stcd2
                               a1~stcd3
                               a1~sperr AS a1_sperr
                               a1~loevm AS a1_loevm
                               b1~sperr AS b1_sperr
                               b1~loevm AS b1_loevm   INTO CORRESPONDING FIELDS OF TABLE lt_temp_lfa1  FROM lfa1  AS a1
                                                                                INNER JOIN lfb1 AS b1 ON b1~lifnr EQ a1~lifnr
                                                                                                   WHERE a1~lifnr EQ gt_lfb1-lifnr
                                                                                                     AND a1~brsch IN lr_brsch
                                                                                                     AND b1~bukrs EQ i_bukrs.  "#EC CI_NOORDER

        ENDIF.
        IF lv_loevm NE 'X'.
          DELETE lt_temp_lfa1 WHERE b1_loevm = 'X' OR a1_loevm = 'X'. "#EC CI_STDSEQ
        ENDIF.
        IF lt_temp_lfa1 IS INITIAL.
          e_warning = '4'.
        ENDIF.

        IF lv_sperr NE 'X'.
          DELETE lt_temp_lfa1 WHERE b1_sperr = 'X' OR a1_sperr = 'X'. "#EC CI_STDSEQ
        ENDIF.
        IF lt_temp_lfa1 IS INITIAL.
          e_warning = '3'.
        ENDIF.

        LOOP AT lt_temp_lfa1 INTO ls_temp_lfa1.  "#EC CI_NESTED
          ls_accno-lifnr = ls_temp_lfa1-lifnr.
          APPEND ls_accno TO lt_accno.


          IF i_itmcs EQ 'X'.


            CALL FUNCTION 'BAPI_AP_ACC_GETOPENITEMS'
              EXPORTING
                companycode = i_bukrs
                vendor      = ls_temp_lfa1-lifnr
                keydate     = i_kdate
                noteditems  = ' '
              TABLES
                lineitems   = lty_litems.

            LOOP AT lt_t058 INTO ls_t058.  "#EC CI_NESTED
              CLEAR llty_litems2[] .
              IF ls_t058-rfcdest IS INITIAL .
*                call function 'BAPI_AP_ACC_GETOPENITEMS'
*                  exporting
*                    companycode = lt_t058-obukr
*                    vendor      = ls_temp_lfa1-lifnr
*                    keydate     = i_kdate
*                    noteditems  = ' '
*                  importing
*                    return      = ls_return
*                  tables
*                    lineitems   = llty_litems2.
              ELSE .
*                call function 'ZBAPI_AP_ACC_GETOPENITEMS' destination lt_t058-rfcdest
*                  exporting
*                    companycode = lt_t058-obukr
*                    stcd2       = ls_temp_lfa1-stcd2
*                    keydate     = i_kdate
*                    noteditems  = ' '
*                  importing
*                    return      = ls_return
*                  tables
*                    lineitems   = llty_litems2.
              ENDIF .

              APPEND LINES OF llty_litems2 TO lty_litems .
            ENDLOOP .

          ELSE.



            CALL FUNCTION 'BAPI_AP_ACC_GETSTATEMENT'
              EXPORTING
                companycode = i_bukrs
                vendor      = ls_temp_lfa1-lifnr
                date_from   = i_kdat1
                date_to     = i_kdat2
                noteditems  = ' '
              TABLES
                lineitems   = lty_litems.


          ENDIF.

          IF i_gsber IS NOT INITIAL . DELETE lty_litems WHERE bus_area NE i_gsber . ENDIF . "#EC CI_STDSEQ

          " Tüm Carileri ve Açık Kalemleri Seçtiyse 0'lı bakiyeler gelsin
          DESCRIBE TABLE lty_litems LINES lv_tcount.     "#EC CI_STDSEQ
          LOOP AT lty_litems INTO lv_litems WHERE sp_gl_ind IS NOT INITIAL. ADD 1 TO lv_ocount. ENDLOOP. "#EC CI_STDSEQ
          CLEAR lv_litems.

          IF lv_addzero = 't' AND  lty_litems[] IS INITIAL. "#EC CI_STDSEQ
            sifirbakiyekontrol i_bukrs '02' ls_temp_lfa1-lifnr lv_addzero_proc. "#EC CI_STDSEQ
          ELSE.
            lv_addzero_proc = 'X'.
          ENDIF.

          IF ( lty_litems[] IS INITIAL OR ( lv_tcount EQ lv_ocount ) ) AND i_itmcs EQ 'X' AND lv_addzero_proc EQ 'X'. " and i_mstatus eq '01'.
            lv_litems-comp_code     = i_bukrs.
            lv_litems-vendor        = ls_temp_lfa1-lifnr.
            lv_litems-currency      = lv_upb_typ.
            lv_litems-loc_currcy    = lv_upb_typ.
            lv_litems-db_cr_ind     = 'S'.
            lv_litems-lc_amount     = CONV #( 0 ).
            lv_litems-amt_doccur    = CONV #( 0 ).
            APPEND lv_litems TO lty_litems. CLEAR lv_litems.
          ENDIF.

          " append: ls_return to lt_return.
          LOOP AT lty_litems INTO lv_litems.  "#EC CI_NESTED
            lv_litems-vendor = gt_lfb1-lifnr..MODIFY lty_litems FROM lv_litems.
          ENDLOOP.
          APPEND LINES OF lty_litems TO lt_items.
          APPEND LINES OF lty_litems TO lt_items_end.
          CLEAR: lty_litems,  lv_lifnr.
          CLEAR: lv_ocount, lv_tcount.

        ENDLOOP.

      ENDLOOP.

    ELSE.

*      select  stcd2  name1 land1    into corresponding fields of table lt_lifnr
*                                          from lfa1 as a1
*                                                       "inner join zem_t017 as b1
*                                                      "        on a1~lifnr eq b1~accno
*                                                          where "b1~cares eq sy-uname
**                                                            and b1~btype eq 'K'
**                                                            and b1~btype eq 'K'
**                                                            and a1~brsch in lr_brsch
*                                                            a1~brsch in lr_brsch .
**                                                            and b1~bukrs eq i_bukrs.
      lt_lifnr[] = lt_lifnrbuf[] .
      SORT lt_accno BY lifnr.
      LOOP AT ly_lifnr.  "#EC CI_NESTED

        IF lv_clvkn = 'X'.

          READ TABLE lt_accno INTO ls_accno WITH KEY lifnr = ly_lifnr-accno BINARY SEARCH.

          IF sy-subrc NE 0.
            SELECT SINGLE TaxNumber2
   FROM I_Supplier
   WHERE Supplier = @ly_lifnr-accno
   INTO @lv_stcd2.

            IF sy-subrc EQ 0 AND lv_stcd2 IS NOT INITIAL.
              SELECT a1~lifnr
                      a1~stcd2
                      a1~stcd3
                      a1~sperr AS a1_sperr
                      a1~loevm AS a1_loevm
                      b1~sperr AS b1_sperr
                      b1~loevm AS b1_loevm   INTO CORRESPONDING FIELDS OF TABLE lt_temp_lfa1  FROM lfa1  AS a1
                                                                                          INNER JOIN lfb1 AS b1 ON b1~lifnr EQ a1~lifnr
                                                                                                             WHERE a1~stcd2 EQ lv_stcd2
                                                                                                               AND a1~brsch IN lr_brsch
                                                                                                               AND b1~bukrs EQ i_bukrs.  "#EC CI_NOORDER
            ENDIF.

          ENDIF.

        ELSE.

          SELECT a1~lifnr
                 a1~stcd2
                 a1~stcd3
                 a1~sperr AS a1_sperr
                 a1~loevm AS a1_loevm
                 b1~sperr AS b1_sperr
                 b1~loevm AS b1_loevm   INTO CORRESPONDING FIELDS OF TABLE lt_temp_lfa1  FROM lfa1  AS a1
                                                                                INNER JOIN lfb1 AS b1 ON b1~lifnr EQ a1~lifnr
                                                                                                   WHERE a1~lifnr EQ ly_lifnr-accno
                                                                                                     AND a1~brsch IN lr_brsch
                                                                                                     AND b1~bukrs EQ i_bukrs.  "#EC CI_NOORDER
        ENDIF.
        IF lv_loevm NE 'X'.
          DELETE lt_temp_lfa1 WHERE b1_loevm = 'X' OR a1_loevm = 'X'. "#EC CI_STDSEQ
        ENDIF.
        IF lt_temp_lfa1 IS INITIAL.
          e_warning = '4'.
        ENDIF.

        IF lv_sperr NE 'X'.
          DELETE lt_temp_lfa1 WHERE b1_sperr = 'X' OR a1_sperr = 'X'. "#EC CI_STDSEQ
        ENDIF.
        IF lt_temp_lfa1 IS INITIAL.
          e_warning = '3'.
        ENDIF.

        LOOP AT lt_temp_lfa1 INTO ls_temp_lfa1.  "#EC CI_NESTED
          ls_accno-lifnr = ls_temp_lfa1-lifnr.
          APPEND ls_accno TO lt_accno.

          IF i_itmcs EQ 'X'.

            CALL FUNCTION 'BAPI_AP_ACC_GETOPENITEMS'
              EXPORTING
                companycode = i_bukrs
                vendor      = ls_temp_lfa1-lifnr
                keydate     = i_kdate
                noteditems  = ' '
              TABLES
                lineitems   = lty_litems.

            LOOP AT lt_t058 INTO ls_t058 .  "#EC CI_NESTED
              CLEAR llty_litems2[] .
              IF ls_t058-rfcdest IS INITIAL .
*                call function 'BAPI_AP_ACC_GETOPENITEMS'
*                  exporting
*                    companycode = lt_t058-obukr
*                    vendor      = ls_temp_lfa1-lifnr
*                    keydate     = i_kdate
*                    noteditems  = ' '
*                  importing
*                    return      = ls_return
*                  tables
*                    lineitems   = llty_litems2.
              ELSE .
*                call function 'ZBAPI_AP_ACC_GETOPENITEMS' destination lt_t058-rfcdest
*                  exporting
*                    companycode = lt_t058-obukr
*                    stcd2       = ls_temp_lfa1-stcd2
*                    keydate     = i_kdate
*                    noteditems  = ' '
*                  importing
*                    return      = ls_return
*                  tables
*                    lineitems   = llty_litems2.
              ENDIF .

              APPEND LINES OF llty_litems2 TO lty_litems .
            ENDLOOP .

          ELSE.

            CALL FUNCTION 'BAPI_AP_ACC_GETSTATEMENT'
              EXPORTING
                companycode = i_bukrs
                vendor      = ls_temp_lfa1-lifnr
                date_from   = i_kdat1
                date_to     = i_kdat2
                noteditems  = ' '
              TABLES
                lineitems   = lty_litems.
          ENDIF.


          IF i_gsber IS NOT INITIAL . DELETE lty_litems WHERE bus_area NE i_gsber . ENDIF . "#EC CI_STDSEQ

          " Tüm Carileri ve Açık Kalemleri Seçtiyse 0'lı bakiyeler gelsin
          DESCRIBE TABLE lty_litems LINES lv_tcount.
          LOOP AT lty_litems INTO lv_litems WHERE sp_gl_ind IS NOT INITIAL. ADD 1 TO lv_ocount. ENDLOOP. "#EC CI_STDSEQ
          CLEAR lv_litems.

          IF lv_addzero = 't' AND  lty_litems[] IS INITIAL. "#EC CI_STDSEQ
            sifirbakiyekontrol i_bukrs '02' ls_temp_lfa1-lifnr lv_addzero_proc. "#EC CI_STDSEQ
          ELSE.
            lv_addzero_proc = 'X'.
          ENDIF.

          IF ( lty_litems[] IS INITIAL OR ( lv_tcount EQ lv_ocount ) ) AND i_itmcs EQ 'X' AND  lv_addzero_proc EQ 'X' . " and i_mstatus eq '01'.
            lv_litems-comp_code    = i_bukrs.
            lv_litems-vendor       = ls_temp_lfa1-lifnr .
            lv_litems-currency     = lv_upb_typ.
            lv_litems-loc_currcy   = lv_upb_typ.
            lv_litems-db_cr_ind    = 'S'.
            lv_litems-lc_amount    = CONV #( 0 ).
            lv_litems-amt_doccur   = CONV #( 0 ).
            APPEND lv_litems TO lty_litems. CLEAR lv_litems.
          ENDIF.

          "   append: ls_return to lt_return.
          LOOP AT lty_litems INTO lv_litems.  "#EC CI_NESTED
            lv_litems-vendor = ly_lifnr-accno.MODIFY lty_litems FROM lv_litems.
          ENDLOOP.
*        append lines of lty_litems to lt_items.
          APPEND LINES OF lty_litems TO lt_items_end.
          CLEAR: lty_litems.
          CLEAR: lv_ocount, lv_tcount.

        ENDLOOP.
        CLEAR:lv_lifnr.
      ENDLOOP.

    ENDIF.

  ENDIF.

  CLEAR lt_items .
  APPEND LINES OF lt_items_end TO lt_items.

  IF lt_items[] IS NOT INITIAL .
    "    perform user_exit_change_vendor_items(zem_p000) .     "#EC PF_TAB_CAT

  ENDIF .

  IF lv_addmove = 't' OR ( lv_addmounth IS NOT INITIAL AND lv_addmounth GT 0 AND lv_addmounth LE 12 ) OR  lv_addyear = 't'.

    IF lt_lifnr IS INITIAL.

      TYPES : BEGIN OF ty_tab ,
                accno TYPE zem_t003-accno,
              END OF ty_tab.

      DATA: lt_all_lifnr TYPE STANDARD TABLE OF ty_tab,
            ls_all_lifnr TYPE ty_tab.
      lt_items2 = lt_items.
      SORT lt_items2 BY vendor.
      DELETE ADJACENT DUPLICATES FROM lt_items2 COMPARING vendor.


      LOOP AT lt_items2 INTO ls_items.  "#EC CI_NESTED

        ls_all_lifnr-accno = ls_items-vendor.
        APPEND ls_all_lifnr TO lt_all_lifnr.

      ENDLOOP.


    ELSE.

      LOOP AT lt_lifnr  INTO ls_lifnr.  "#EC CI_NESTED

        IF ls_lifnr-high IS INITIAL.

          ls_all_lifnr-accno = ls_lifnr-low.
          APPEND ls_all_lifnr TO lt_all_lifnr.

        ELSE.

          DATA : lv_max TYPE i,
                 lv_min TYPE i.

          lv_min = ls_lifnr-low.
          lv_max = ls_lifnr-high.
          DO.

            DATA lv_vend_num TYPE lfa1-lifnr.
            lv_vend_num = lv_min.

            CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
              EXPORTING
                input  = lv_vend_num
              IMPORTING
                output = lv_vend_num.

            ls_all_lifnr-accno = lv_vend_num.
            APPEND ls_all_lifnr TO lt_all_lifnr.

            IF lv_min = lv_max.
              EXIT.
            ELSE.
              lv_min = lv_min + 1.
            ENDIF.
          ENDDO.

        ENDIF.

        ls_all_lifnr-accno = ls_lifnr-low.
        APPEND ls_all_lifnr TO lt_all_lifnr.

      ENDLOOP.

    ENDIF.
  ENDIF.


*EK SECİM PARAMATERELRİ

  IF lv_addparam = 'X'.

    DATA : lv_date0 TYPE dats,
           lv_date1 TYPE bapi3007-from_date,
           lv_date2 TYPE bapi3007-to_date.
    lv_date0 = i_kdate.
    IF i_kdat2 IS NOT INITIAL.
      lv_date0 = i_kdat2.
    ENDIF.

    IF lv_addmove = 't'  OR lv_addyear = 't'.

      LOOP AT lt_all_lifnr INTO ls_all_lifnr  .  "#EC CI_NESTED


        CLEAR: ls_items.
        IF lv_addyear IS NOT INITIAL.

          lv_date2 = i_kdate.

          LOOP AT lt_items INTO ls_items  WHERE pstng_date  LE  lv_date2 "#EC CI_STDSEQ
                                           AND  pstng_date  NE  '00000000'
                                           AND  vendor      EQ  ls_all_lifnr-accno .
            EXIT.
          ENDLOOP .

          CONCATENATE lv_date0+0(4) '01' '01' INTO lv_date1.
          CONCATENATE lv_date0+0(4) '12' '31' INTO lv_date2.

        ELSE.

          CONCATENATE lv_date0+0(4) lv_date0+4(2) '01' INTO lv_date1.
          CONCATENATE lv_date0+0(4) lv_date0+4(2) '31' INTO lv_date2.

          LOOP AT lt_items INTO ls_items  WHERE pstng_date GE lv_date1 "#EC CI_STDSEQ
                                          AND   pstng_date LE lv_date2
                                          AND   pstng_date LE '00000000'
                                          AND   vendor     EQ ls_all_lifnr-accno .
            EXIT.
          ENDLOOP .

        ENDIF.


        IF ls_items IS INITIAL.

          IF i_itmcs EQ 'X'.
            "açık kalemse bunu tüm kalemden arıyoruz.
            CALL FUNCTION 'BAPI_AP_ACC_GETSTATEMENT'
              EXPORTING
                companycode = i_bukrs
                vendor      = ls_all_lifnr-accno
                date_from   = lv_date1
                date_to     = lv_date2
                noteditems  = ' '
              TABLES
                lineitems   = lty_litems.

            IF lty_litems IS INITIAL.

              IF i_alldoc EQ 'X' AND i_musitems  EQ 'X' AND i_detail EQ 'X'.


                CLEAR:lv_kunnr.
                SELECT kunnr  UP TO 1 ROWS INTO lv_kunnr FROM lfa1 WHERE lifnr = lv_lifnr.ENDSELECT.  "#EC CI_NOORDER
                IF  lv_kunnr IS INITIAL.
                  DELETE lt_items WHERE vendor EQ ls_all_lifnr-accno . "#EC CI_STDSEQ
                ELSE.

                  CALL FUNCTION 'BAPI_AR_ACC_GETSTATEMENT'
                    EXPORTING
                      companycode = i_bukrs
                      customer    = lv_kunnr
                      date_from   = lv_date1
                      date_to     = lv_date2
                      noteditems  = ' '
                    TABLES
                      lineitems   = llty_litems.

                  IF llty_litems IS INITIAL.
                    DELETE lt_items WHERE vendor EQ ls_all_lifnr-accno . "#EC CI_STDSEQ

                  ENDIF.
                ENDIF.
              ELSE.
                DELETE lt_items WHERE vendor EQ ls_all_lifnr-accno . "#EC CI_STDSEQ
              ENDIF.

            ENDIF.
          ELSE.
            DELETE lt_items WHERE vendor EQ ls_all_lifnr-accno . "#EC CI_STDSEQ
          ENDIF.
        ENDIF .

      ENDLOOP .

      IF lt_items IS INITIAL.
        e_warning = '1'.
        IF lv_addyear IS NOT INITIAL.
          e_warning = '2'.
        ENDIF.
      ENDIF.

    ENDIF.


    IF lv_addmounth IS NOT INITIAL AND lv_addmounth GT 0 AND lv_addmounth LE 12 .

* ... ay onceki tarih
      DATA : lv_date3  TYPE p0001-begda,
             lv_mounth TYPE t5a4a-dlymo.

      lv_mounth = lv_addmounth.

      CALL FUNCTION 'RP_CALC_DATE_IN_INTERVAL'
        EXPORTING
          date      = lv_date0
          days      = '00'
          months    = lv_mounth
          signum    = '-'
          years     = '00'
        IMPORTING
          calc_date = lv_date3.


      RANGES: lv_rangeacust FOR bapi3007_2-customer.
      RANGES: lr_budat FOR zem_t003-budat.
      DATA :"lv_budat1 type zem_t003-budat,
        lv_budat2 TYPE zem_t003-budat,
        lv_status TYPE c.
      DO.

        CONCATENATE  lv_date3+6(2) '.'  lv_date3+4(2) '.' lv_date3+0(4) INTO lv_budat2.

        lr_budat-sign = 'I'.
        lr_budat-option = 'EQ'.
        lr_budat-low = lv_budat2.
        APPEND lr_budat.

        IF lv_date3 = lv_date0.
          lv_status = 'X'.
        ENDIF.

        lv_date3 = lv_date3 + 1.

        IF  lv_status = 'X'.
          EXIT.
        ENDIF.

      ENDDO.

      DATA lt_t003_accno TYPE  STANDARD TABLE OF zem_t003-accno.
      DATA ls_t003_accno TYPE    zem_t003-accno.
      CHECK lt_all_lifnr IS NOT INITIAL.
      SELECT accno FROM zem_t003  INTO TABLE lt_t003_accno "#EC CI_FAE_NO_LINES_OK
                      FOR ALL ENTRIES IN lt_all_lifnr
                                            WHERE  budat  IN  lr_budat
                                               AND mtype  EQ  lv_mtype
                                               AND accno  EQ  lt_all_lifnr-accno ."group by accno.
      " and mstat  =  '2'.
      SORT lt_t003_accno .
      DELETE ADJACENT DUPLICATES FROM lt_t003_accno COMPARING ALL FIELDS.

      IF lt_t003_accno IS INITIAL.
        lv_rangeacust-sign = 'I'.
        lv_rangeacust-option = 'EQ'.
        lv_rangeacust-low = ''.
        APPEND lv_rangeacust.
      ELSE.
        LOOP AT lt_t003_accno INTO ls_t003_accno.  "#EC CI_NESTED
          lv_rangeacust-sign = 'I'.
          lv_rangeacust-option = 'EQ'.
          lv_rangeacust-low = ls_t003_accno.
          APPEND lv_rangeacust.
        ENDLOOP.
      ENDIF.

      DELETE lt_items WHERE vendor NOT IN lv_rangeacust. "#EC CI_STDSEQ

    ENDIF.

  ENDIF.


  IF i_detail NE 'X'.

    IF i_oitms EQ 'X'.

      "Standart kalem seçilmemiş ise
      IF i_sitms NE 'X'.
        DELETE lt_items WHERE sp_gl_ind IS INITIAL.      "#EC CI_STDSEQ
      ENDIF.


      IF  i_netbk IS NOT INITIAL.
        SORT lt_items BY currency sp_gl_ind.
      ENDIF.

      IF lv_umscn GT 0.

        LOOP AT i_umskz INTO ls_umskz.  "#EC CI_NESTED

          MOVE-CORRESPONDING ls_umskz TO lr_umskz.
          TRANSLATE lr_umskz-option TO UPPER CASE.
          TRANSLATE lr_umskz-sign   TO UPPER CASE.
          APPEND lr_umskz.

        ENDLOOP.

        IF i_umscs EQ 'X'.

          LOOP AT lt_items INTO ls_items WHERE sp_gl_ind IN lr_umskz OR sp_gl_ind IS INITIAL. "#EC CI_STDSEQ

            MOVE : ls_items-vendor      TO ls_acc-accno,
                   ls_items-amt_doccur  TO ls_acc-netwr,
                   ls_items-lc_amount   TO ls_acc-nettr,
                   ls_items-currency    TO ls_acc-waers,
                   1                    TO ls_acc-invcn.

            IF  i_netbk IS NOT INITIAL.
              MOVE :  ls_items-sp_gl_ind   TO  ls_acc-odk ,
                      '2'                  TO  ls_acc-ctype.
            ENDIF.


            IF ls_items-db_cr_ind EQ 'H'.
              ls_acc-netwr = ls_acc-netwr * -1.
              ls_acc-nettr = ls_acc-nettr * -1.
            ENDIF.

            COLLECT ls_acc INTO t_kdacc.

          ENDLOOP.

        ELSE.

          LOOP AT lt_items INTO ls_items WHERE sp_gl_ind NOT IN lr_umskz OR sp_gl_ind IS INITIAL. "#EC CI_STDSEQ

            MOVE : ls_items-vendor      TO ls_acc-accno,
                   ls_items-amt_doccur  TO ls_acc-netwr,
                   ls_items-lc_amount   TO ls_acc-nettr,
                   ls_items-currency    TO ls_acc-waers,
                   1                    TO ls_acc-invcn.
            IF  i_netbk IS NOT INITIAL.
              MOVE :  ls_items-sp_gl_ind   TO  ls_acc-odk ,
                      '2'                  TO  ls_acc-ctype.
            ENDIF.

            IF ls_items-db_cr_ind EQ 'H'.
              ls_acc-netwr = ls_acc-netwr * -1.
              ls_acc-nettr = ls_acc-nettr * -1.
            ENDIF.

            COLLECT ls_acc INTO t_kdacc.

          ENDLOOP.

        ENDIF.

      ELSEIF lv_umscn EQ 0.

        IF i_umscs EQ 'X'.

          LOOP AT lt_items INTO ls_items.  "#EC CI_NESTED

            MOVE : ls_items-vendor      TO ls_acc-accno,
                   ls_items-amt_doccur  TO ls_acc-netwr,
                   ls_items-lc_amount   TO ls_acc-nettr,
                   ls_items-currency    TO ls_acc-waers,
                   1                    TO ls_acc-invcn.

            IF  i_netbk IS NOT INITIAL.
              MOVE :  ls_items-sp_gl_ind   TO  ls_acc-odk ,
                      '2'                  TO  ls_acc-ctype.
            ENDIF.

            .
            IF ls_items-db_cr_ind EQ 'H'.
              ls_acc-netwr = ls_acc-netwr * -1.
              ls_acc-nettr = ls_acc-nettr * -1.
            ENDIF.

            COLLECT ls_acc INTO t_kdacc.

          ENDLOOP.

        ELSE.

          LOOP AT lt_items INTO ls_items WHERE sp_gl_ind IS INITIAL. "#EC CI_STDSEQ

            MOVE : ls_items-vendor     TO ls_acc-accno,
                   ls_items-amt_doccur TO ls_acc-netwr,
                   ls_items-lc_amount  TO ls_acc-nettr,
                   ls_items-currency   TO ls_acc-waers,
                   1                   TO ls_acc-invcn.
            IF  i_netbk IS NOT INITIAL.
              MOVE :  ls_items-sp_gl_ind   TO  ls_acc-odk ,
                      '2'                  TO  ls_acc-ctype.
            ENDIF.

            IF ls_items-db_cr_ind EQ 'H'.
              ls_acc-netwr = ls_acc-netwr * -1.
              ls_acc-nettr = ls_acc-nettr * -1.
            ENDIF.

            COLLECT ls_acc INTO t_kdacc.

          ENDLOOP.

        ENDIF.

      ENDIF.

    ELSEIF i_oitms NE 'X'.

      LOOP AT lt_items INTO ls_items WHERE sp_gl_ind IS INITIAL. "#EC CI_STDSEQ

        MOVE : ls_items-vendor      TO ls_acc-accno,
               ls_items-amt_doccur  TO ls_acc-netwr,
               ls_items-lc_amount   TO ls_acc-nettr,
               ls_items-currency    TO ls_acc-waers,
                1                   TO ls_acc-invcn.
        IF  i_netbk IS NOT INITIAL.
          MOVE :  ls_items-sp_gl_ind   TO  ls_acc-odk ,
                  '2'                  TO  ls_acc-ctype.
        ENDIF.

        IF ls_items-db_cr_ind EQ 'H'.
          ls_acc-netwr = ls_acc-netwr * -1.
          ls_acc-nettr = ls_acc-nettr * -1.
        ENDIF.

        COLLECT ls_acc INTO t_kdacc.

      ENDLOOP.

    ENDIF.

    IF i_mstatus EQ '02'.
      DELETE t_kdacc WHERE netwr EQ 0.                   "#EC CI_STDSEQ
    ENDIF.

    DATA lv_mandt TYPE mandt.
    " Eğer Şirket kodları tablosunda çek alanı
    SELECT SINGLE mandt FROM zem_t005 INTO lv_mandt WHERE bukrs EQ i_bukrs AND chemn EQ 'X'. "#EC WRITE_OK

    IF sy-subrc EQ 0.

      DATA: lv_begda TYPE begda,
            lv_endda TYPE endda,
            lv_lifn  TYPE lifnr.

      IF i_kdate IS INITIAL.

        MOVE: i_kdat1 TO lv_begda,
              i_kdat2 TO lv_endda.

      ELSEIF i_kdate IS NOT INITIAL.

        MOVE: i_kdate TO lv_begda.

      ENDIF.

      LOOP AT t_kdacc INTO ls_acc.  "#EC CI_NESTED

        MOVE ls_acc-accno TO lv_lifn.

        IF lv_endda IS NOT INITIAL.

          CALL FUNCTION 'ZEM_F001_38'
            EXPORTING
              i_bukrs  = i_bukrs
              i_lifnr  = lv_lifn
              i_begda  = lv_begda
              i_endda  = lv_endda
            IMPORTING
              e_text   = ls_acc-chktx
            TABLES
              t_toplam = t_toplam.


        ELSEIF lv_endda IS INITIAL.

          CALL FUNCTION 'ZEM_F001_38'
            EXPORTING
              i_bukrs  = i_bukrs
              i_lifnr  = lv_lifn
              i_begda  = lv_begda
            IMPORTING
              e_text   = ls_acc-chktx
            TABLES
              t_toplam = t_toplam.

        ENDIF.

        MODIFY t_kdacc FROM ls_acc.
        CLEAR: ls_acc.

      ENDLOOP.
    ENDIF.

*- Değerlenmiş tutar
    DATA lv_date_cur TYPE sy-datum .
    DATA lv_kwd      TYPE p DECIMALS 3  .

    SELECT SINGLE valtt FROM zem_t005 INTO CORRESPONDING FIELDS OF zem_t005 WHERE bukrs EQ i_bukrs . "#EC CI_ALL_FIELDS_NEEDED

    IF zem_t005-valtt EQ 'X' .
      IF i_kdate+6(2) EQ '01' . " Ayın ilk günü önceki ayın son günü kuru
        lv_date_cur = i_kdate - 1 .
      ELSE .
        lv_date_cur = i_kdate .
      ENDIF .

      LOOP AT t_kdacc INTO ls_acc WHERE waers NE 'TRY'   "#EC CI_STDSEQ
                                  AND   waers IS NOT INITIAL .
        CLEAR ls_acc-nettr .
        lv_kwd = ls_acc-netwr .

        IF ls_acc-waers EQ 'KWD' .
          CALL FUNCTION 'CONVERT_AMOUNT_TO_CURRENCY'
            EXPORTING
              date             = lv_date_cur
              foreign_currency = ls_acc-waers
              foreign_amount   = lv_kwd
              local_currency   = 'TRY'
            IMPORTING
              local_amount     = ls_acc-nettr.
        ELSE .
          CALL FUNCTION 'CONVERT_AMOUNT_TO_CURRENCY'
            EXPORTING
              date             = lv_date_cur
              foreign_currency = ls_acc-waers
              foreign_amount   = ls_acc-netwr
              local_currency   = 'TRY'
            IMPORTING
              local_amount     = ls_acc-nettr.
        ENDIF .

        MODIFY t_kdacc FROM ls_acc .
      ENDLOOP .
    ENDIF .
*- Değerlenmiş tutar

    DATA lv_formn TYPE zem_t003-formn.

    IF lv_cariborc = 'X'.                                "#EC CI_STDSEQ
      LOOP AT t_kdacc INTO ls_acc WHERE netwr GT 0 .     "#EC CI_STDSEQ
        DELETE t_kdacc WHERE accno = ls_acc-accno.       "#EC CI_STDSEQ
      ENDLOOP.
    ENDIF.

    IF i_bpidvkn IS NOT INITIAL.
      SELECT taxnumber2 AS stcd2 supplier AS lifnr suppliername AS name1 country AS land1 FROM i_supplier INTO CORRESPONDING FIELDS OF TABLE lt_lifnrbuf WHERE taxnumber2 IN i_bpidvkn.  "#EC CI_NOORDER
      SELECT * FROM zem_t015  INTO TABLE lt_t015_bpid WHERE bukrs EQ i_bukrs    AND "#EC CI_ALL_FIELDS_NEEDED
                                                            btype EQ 'B'        AND
                                                            pafkt IN lr_pafkt.  "#EC CI_NOORDER
    ENDIF.


    LOOP AT t_kdacc INTO ls_acc.  "#EC CI_NESTED

      CLEAR:lv_formn,lv_seqno,zem_t003,ls_lifnr.
      SELECT SINGLE * FROM lfa1 INTO CORRESPONDING FIELDS OF ls_ty_lifnr WHERE lifnr EQ ls_acc-accno. "#EC CI_ALL_FIELDS_NEEDED

      MOVE ls_ty_lifnr-name1 TO ls_acc-accnm.
      MOVE ls_ty_lifnr-land1 TO ls_acc-land1.
      MOVE ls_ty_lifnr-stcd2 TO ls_acc-stcd2.

      SELECT SINGLE stcd1 telf1 telfx INTO (ls_acc-stcd1,ls_acc-telno,ls_acc-faxno) FROM lfa1 WHERE lifnr EQ ls_acc-accno.


      IF i_bpidvkn IS NOT INITIAL.

        SELECT  MAX( formn ) FROM zem_t003 INTO lv_formn WHERE  stcd2 EQ ls_acc-stcd2
                                                                AND   bukrs EQ i_bukrs
                                                                AND   mtype EQ lv_mtype
                                                                AND   bpidv EQ 'X'
                                                                AND   budat EQ lv_budat.

        IF lv_formn IS NOT INITIAL.
          ls_acc-formn = lv_formn.
          SELECT  MAX( seqno ) FROM zem_t003 INTO lv_seqno  WHERE stcd2 EQ ls_acc-stcd2
                                                                  AND   formn EQ lv_formn
                                                                  AND   bukrs EQ i_bukrs
                                                                  AND   mtype EQ lv_mtype
                                                                  AND   bpidv EQ 'X'
                                                                  AND   budat EQ lv_budat.
          IF lv_seqno IS NOT INITIAL.
            ls_acc-seqno = lv_seqno.
            SELECT mstat FROM zem_t003 INTO CORRESPONDING FIELDS OF zem_t003 UP TO 1 ROWS  WHERE stcd2 EQ ls_acc-stcd2
                                                   AND bukrs EQ i_bukrs
                                                   AND seqno EQ lv_seqno
                                                   AND formn EQ lv_formn
                                                   AND mtype EQ lv_mtype
                                                   AND bpidv EQ 'X'
                                                   AND budat EQ lv_budat ORDER BY PRIMARY KEY.
            ENDSELECT.
          ENDIF.
        ENDIF.
      ELSE.

        SELECT  MAX( formn ) FROM zem_t003 INTO lv_formn
                                       WHERE accno EQ ls_acc-accno
                                       AND   bukrs EQ i_bukrs
                                       AND   mtype EQ lv_mtype
                                       AND   budat EQ lv_budat.


        IF lv_formn IS NOT INITIAL .

          ls_acc-formn = lv_formn.
          SELECT  MAX( seqno ) FROM zem_t003 INTO lv_seqno
                                    WHERE accno EQ ls_acc-accno
                                    AND   bukrs EQ i_bukrs
                                    AND   formn EQ lv_formn
                                    AND   mtype EQ lv_mtype
                                    AND   budat EQ lv_budat.
          IF lv_seqno IS NOT INITIAL .

            ls_acc-seqno = lv_seqno.
            SELECT mstat FROM zem_t003 INTO zem_t003-mstat UP TO 1 ROWS
                     WHERE accno EQ ls_acc-accno
                     AND bukrs EQ i_bukrs
                     AND seqno EQ lv_seqno
                     AND formn EQ lv_formn
                     AND mtype EQ lv_mtype
                     AND budat EQ lv_budat ORDER BY PRIMARY KEY.
            ENDSELECT.
          ENDIF.
        ENDIF.
      ENDIF.


      IF zem_t003-mstat IS INITIAL.

        IF i_bpid = 1.

          IF i_bpidvkn IS NOT INITIAL  .

            SORT lt_t015_bpid BY accno.                "#EC CI_SORTLOOP
            LOOP AT lt_lifnrbuf INTO ls_lifnrbuf WHERE stcd2 = ls_acc-stcd2. "#EC CI_STDSEQ
              CLEAR ls_t015_bpid.
              READ TABLE lt_t015_bpid INTO ls_t015_bpid WITH KEY accno = ls_lifnrbuf-lifnr BINARY SEARCH.

              IF ls_t015_bpid IS NOT INITIAL.
                EXIT.
              ENDIF.

            ENDLOOP.

            IF ls_t015_bpid IS  INITIAL.
              ls_acc-statu = '8'.
            ELSE.
              ls_acc-statu = '9'.
            ENDIF.

          ELSE.
            DATA lv_parnr2 TYPE zem_t015.
            DATA lv_parnr4 TYPE zem_t015.
            SELECT parnr FROM zem_t015 INTO lv_parnr2 UP TO 1 ROWS WHERE accno EQ ls_acc-accno "#EC CI_ALL_FIELDS_NEEDED
                                      AND btype EQ 'B'
                                      AND pafkt IN lr_pafkt
                                      AND bukrs EQ i_bukrs ORDER BY PRIMARY KEY.
            ENDSELECT.
            IF sy-subrc NE 0 .
              ls_acc-statu = '8'.
            ELSE.
              ls_acc-statu = '9'.
            ENDIF.
          ENDIF.

        ELSE.

          SELECT parnr FROM zem_t015 INTO lv_parnr2 UP TO 1 ROWS WHERE accno EQ ls_acc-accno "#EC CI_ALL_FIELDS_NEEDED
                                    AND ( btype EQ 'K'  OR  btype EQ 'A' )
                                    AND pafkt   IN lr_pafkt
                                    AND bukrs   EQ i_bukrs ORDER BY PRIMARY KEY.
          ENDSELECT.
          IF sy-subrc NE 0 .
            ls_acc-statu = '8'.
          ELSE.
            ls_acc-statu = '9'.
          ENDIF.
        ENDIF.



      ELSE.

        MOVE zem_t003-mstat TO ls_acc-statu.

      ENDIF.

      PERFORM user_exit_account_name(zem_p000) USING   'K' "#EC PF_NUM_ARG
                                                        ls_acc-accno
                                               CHANGING ls_ty_lifnr-name1 .

      MODIFY t_kdacc FROM ls_acc.
      CLEAR: ls_acc, zem_t003, ls_lifnr.

    ENDLOOP.

* No display ..
    SELECT
      mandt
bukrs
stcd2
accno
mtype
       FROM zem_t018 INTO TABLE lt_t018 WHERE bukrs EQ i_bukrs
                                              AND   mtype EQ '02' .  "#EC CI_NOORDER

    DATA lr_accno TYPE RANGE OF zem_t018-accno .
    DATA ls_accno_r LIKE LINE OF lr_accno .

    LOOP AT lt_t018 INTO ls_t018 WHERE accno IS NOT INITIAL . "#EC CI_STDSEQ
      ls_accno_r-sign = 'I' .
      FIND '*' IN ls_t018-accno .

      IF sy-subrc EQ 0 .
        ls_accno_r-option = 'CP' .
      ELSE .
        ls_accno_r-option = 'EQ' .
      ENDIF .
      ls_accno_r-low = ls_t018-accno .

      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = ls_accno_r-low
        IMPORTING
          output = ls_accno_r-low.

      APPEND ls_accno_r TO lr_accno .

    ENDLOOP .

    IF lr_accno[] IS NOT INITIAL .
      DELETE t_kdacc WHERE accno IN lr_accno .           "#EC CI_STDSEQ
    ENDIF .
***    loop at t_kdacc .
***      read table lt_t018 with key stcd2 = t_kdacc-stcd2 .
***      if sy-subrc eq 0 . delete t_kdacc where stcd2 eq lt_t018-stcd2 . endif .
***    endloop .

    "    perform user_exit_update_vend_data(zem_p000) . "#EC PF_TAB_CAT


*    EK SEÇİM PARAMETRELERİ

    IF lv_addparam = 'X'.
      SORT t_kdacc BY accno   .

      LOOP AT t_kdacc  INTO ls_acc.  "#EC CI_NESTED
        COLLECT ls_acc INTO lt_acc2.
      ENDLOOP.
      LOOP AT lt_acc2 INTO ls_acc .  "#EC CI_NESTED
        IF ( lv_addmin IS NOT INITIAL AND  ls_acc-netwr < lv_addmin ) OR ( lv_addmax IS NOT INITIAL AND ls_acc-netwr > lv_addmax ). "#EC CI_STDSEQ
          DELETE t_kdacc  WHERE accno = ls_acc-accno.    "#EC CI_STDSEQ
        ENDIF.

      ENDLOOP  .
    ENDIF.



    SORT t_kdacc BY accno odk .

    CHECK i_mstat IS NOT INITIAL .

    CASE i_mstat .
      WHEN '9'    .
        DELETE t_kdacc WHERE statu NE i_mstat            "#EC CI_STDSEQ
                       AND   statu NE '4' .
      WHEN '1'.
        DELETE t_kdacc WHERE statu NE i_mstat            "#EC CI_STDSEQ
                       AND   statu NE '7' .
      WHEN OTHERS .
        DELETE t_kdacc WHERE statu NE i_mstat.           "#EC CI_STDSEQ
    ENDCASE .

  ELSEIF i_detail EQ 'X'.

    IF i_oitms EQ 'X'.

      "Standart kalem seçilmemiş ise
      IF i_sitms NE 'X'.
        DELETE lt_items WHERE sp_gl_ind IS INITIAL.      "#EC CI_STDSEQ
      ENDIF.

      IF lv_umscn GT 0.

        LOOP AT i_umskz INTO ls_umskz.  "#EC CI_NESTED

          MOVE-CORRESPONDING ls_umskz TO lr_umskz.
          TRANSLATE lr_umskz-option TO UPPER CASE.
          TRANSLATE lr_umskz-sign   TO UPPER CASE.
          APPEND lr_umskz.

        ENDLOOP.

        IF i_umscs EQ 'X'.

          LOOP AT lt_items INTO ls_items WHERE sp_gl_ind NOT IN lr_umskz. "#EC CI_STDSEQ

            IF ls_items-sp_gl_ind IS NOT INITIAL.
              DELETE lt_items INDEX sy-tabix.
            ENDIF.

          ENDLOOP.

        ELSEIF i_umscs NE 'X'.

          LOOP AT lt_items INTO ls_items WHERE sp_gl_ind IN lr_umskz. "#EC CI_STDSEQ

            DELETE lt_items INDEX sy-tabix.

          ENDLOOP.

        ENDIF.

        APPEND LINES OF lt_items TO t_items.

      ELSEIF lv_umscn EQ 0.

        IF i_umscs EQ 'X'.

          APPEND LINES OF lt_items TO t_items.

        ELSE.

          LOOP AT lt_items INTO ls_items WHERE sp_gl_ind IS NOT INITIAL. "#EC CI_STDSEQ

            DELETE lt_items INDEX sy-tabix.

          ENDLOOP.

          APPEND LINES OF lt_items TO t_items.

        ENDIF.

      ENDIF.


    ELSEIF i_oitms NE 'X'.

      DELETE lt_items WHERE sp_gl_ind IS NOT INITIAL.    "#EC CI_STDSEQ
      APPEND LINES OF lt_items TO t_i