DEFINE sifirbakiyekontrol .

  CLEAR:lt_t003,&4 .

  SELECT * FROM zem_t003 INTO CORRESPONDING FIELDS OF TABLE lt_t003 "#EC CI_ALL_FIELDS_NEEDED
        WHERE formn = ( SELECT  MAX( formn ) FROM zem_t003 WHERE bukrs  = &1    AND
                                                                 mtype  = &2    AND
                                                                 accno  = &3  ) AND
              seqno = ( SELECT  MAX( seqno ) FROM zem_t003
                          WHERE  formn = ( SELECT  MAX( formn ) FROM zem_t003 WHERE bukrs  = &1 AND
                                                                                    mtype  = &2 AND
                                                                                    accno  = &3     )
                      ).


  LOOP AT lt_t003 TRANSPORTING NO FIELDS WHERE netwr NE '0.00'. "#EC CI_STDSEQ
    &4 = 'X'.
    EXIT.
  ENDLOOP.

END-OF-DEFINITION .



FUNCTION zem_f001_25.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(I_KUNNR) TYPE  ZEM_TT001 OPTIONAL
*"     VALUE(I_UMSKZ) TYPE  ZEM_TT016 OPTIONAL
*"     VALUE(I_BLART) TYPE  ZEM_TT027 OPTIONAL
*"     VALUE(I_KDATE) LIKE  BAPI3007-KEY_DATE OPTIONAL
*"     VALUE(I_KDAT1) LIKE  BAPI3007-FROM_DATE OPTIONAL
*"     VALUE(I_KDAT2) LIKE  BAPI3007-TO_DATE OPTIONAL
*"     VALUE(I_MSTAT) TYPE  ZEM_DE_006 OPTIONAL
*"     VALUE(I_ALLDOC) TYPE  XFELD OPTIONAL
*"     VALUE(I_DETAIL) TYPE  XFELD OPTIONAL
*"     VALUE(I_SPRAS) TYPE  LANGU OPTIONAL
*"     VALUE(I_UMSCS) TYPE  XFELD OPTIONAL
*"     VALUE(I_BLRCS) TYPE  XFELD OPTIONAL
*"     VALUE(I_ITMCS) TYPE  XFELD OPTIONAL
*"     VALUE(I_SITMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_OITMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_SATITEMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_MSTATUS) TYPE  CHAR2 OPTIONAL
*"     VALUE(I_GSBER) TYPE  GSBER OPTIONAL
*"     VALUE(I_SECTOR) TYPE  STRING OPTIONAL
*"     VALUE(I_NETBK) TYPE  ZEM_T005-NETBK OPTIONAL
*"     VALUE(T_FIELDS) TYPE  TIHTTPNVP OPTIONAL
*"     VALUE(I_DENETIM) TYPE  CHAR1 OPTIONAL
*"     VALUE(I_BPIDVKN) TYPE  ZEM_TT012 OPTIONAL
*"     VALUE(I_BPID) TYPE  CHAR1 OPTIONAL
*"  EXPORTING
*"     REFERENCE(T_ITEMS) TYPE  ZEM_TT021
*"     VALUE(E_WARNING) TYPE  CHAR1
*"  TABLES
*"      T_KDACC TYPE  ZEM_TT017
*"      T_TOPLAM TYPE  ZEM_TT032 OPTIONAL
*"----------------------------------------------------------------------

  TYPES :BEGIN OF ty_temp_kan1 ,
           kunnr    TYPE kunnr,
           stcd2    TYPE stcd2,
           stcd3    TYPE stcd3,
           a1_sperr TYPE sperr,
           a1_loevm TYPE loevm,
           b1_sperr TYPE sperr,
           b1_loevm TYPE loevm,
         END OF ty_temp_kan1.

  TYPES : BEGIN OF ty_t015_bpid,
            accno TYPE zem_t015-accno,
            email TYPE zem_t015-email,
          END OF ty_t015_bpid.

  RANGES: lr_umskz FOR bseg-umskz,
          lr_brsch FOR kna1-brsch.
  "          lr_kunnr for kna1-kunnr.
  "          lr_blart for bkpf-blart.

  TYPES:BEGIN OF tt_kunnr_sel,
          accno TYPE zem_t017-accno,
          kunnr TYPE kna1-kunnr,
        END OF tt_kunnr_sel.

  TYPES: BEGIN OF ty_dd07v,
           domain_name    TYPE c LENGTH 30,
           value_position TYPE n LENGTH 4,
           value_low      TYPE c LENGTH 10,
           value_high     TYPE c LENGTH 10,
           ddtext         TYPE string,
         END OF ty_dd07v.


  DATA : lt_ty_temp_kan1    TYPE STANDARD TABLE OF ty_temp_kan1,
         ls_ty_temp_kan1    TYPE ty_temp_kan1,
         lt_accno           TYPE STANDARD TABLE OF ty_temp_kan1,
         ls_accno           TYPE ty_temp_kan1,
         lv_upb_typ         TYPE t001-waers,
         lv_addyear         TYPE c,
         lv_addzero         TYPE c,
         lv_addzero_proc    TYPE c,
         "         ls_knaa1        type kna1,
         lv_accno           TYPE kunnr,
         "         lv_lifnr        type lifnr,
         "         lv_umskz        type umskz,
         ls_items           TYPE bapi3007_2,
         ls_blitems         TYPE bapi3007_2,
         lt_blitems         TYPE TABLE OF bapi3007_2,
         llt_blitems        TYPE TABLE OF bapi3008_2,
         lls_blitems        TYPE  bapi3008_2,
         lt_items           TYPE TABLE OF bapi3007_2,
         lt_items2          TYPE TABLE OF bapi3007_2,
         ls_return          LIKE bapireturn,
         lt_return          LIKE TABLE OF ls_return,
         ls_kunnr           TYPE zem_s001,
         ls_umskz           TYPE zem_s016,
         lv_lhigh           TYPE i,
         lv_llow            TYPE i,
         lv_count           TYPE i,
         ls_acc             TYPE zem_s017,
         lt_acc2            TYPE STANDARD TABLE OF zem_s017,
         " ls_wacc         type zem_s017,
         "         lt_acc          type zem_tt017,
         lv_seqno           TYPE seqno,
         lv_umscn           TYPE i,
         "lv_cnums        type i,
         "         lv_loop         type xfeld,
         lv_budat(10)       TYPE c,
         lv_stcd2           TYPE kna1-stcd2,
         "         lv_stcd3        type kna1-stcd3,
         lv_kdate(8)        TYPE c,
         lv_ocount          TYPE i,
         lv_tcount          TYPE i,
         ls_fields          TYPE ihttpnvp,
         lv_lifnr2          TYPE kna1-lifnr,
         lt_kunnr           TYPE  TABLE OF tt_kunnr_sel,
         " ls_kunnr         type LT_KUNNR_SEL,
         lt_split           TYPE TABLE OF string,
         ls_split           TYPE string,
         lt_zfica_list      TYPE zem_tt042,
         ls_zfica_list      TYPE LINE OF zem_tt042,
         lv_xfeld           TYPE xfeld,
         lv_type            TYPE char2,
         lv_key_date        TYPE sydats,
         lv_subitem         TYPE c,
         lt_tcvknt          TYPE zem_tt037,
         " lv_tcvkn        type zem_se044,
         lv_subitems        TYPE TABLE OF ty_dd07v,
         ls_subitems        TYPE ty_dd07v,
         lv_ty_tabix_sub(2) TYPE c,
         lv_sub_string      TYPE string,
         lt_gpart           TYPE zem_tt038,
         lv_mtype           TYPE zem_de_002,
         ls_gpart           TYPE LINE OF zem_tt038.

  DATA : BEGIN OF lty_kunnr OCCURS 0,
           stcd2        LIKE kna1-stcd2,
           accno        LIKE kna1-kunnr,
           name1        TYPE text100,
           lt_t015_bpid TYPE zem_t015,
           land1        LIKE kna1-land1,
         END   OF lty_kunnr             .



  DATA : BEGIN OF lt_kunnrbuf OCCURS 0 ,
           stcd2 LIKE kna1-stcd2,
           kunnr LIKE kna1-kunnr,
           name1 TYPE text100,
           land1 LIKE kna1-land1,
         END   OF lt_kunnrbuf          .

*  data : begin of lt_umskz occurs 0 ,
*           umskz type umskz,
*         end of lt_umskz               .

*  data : begin of lt_t074u occurs 0    ,
*           umskz type umskz,
*         end of lt_t074u             .

  DATA : lv_addparam     TYPE c,
         lv_addmounth(2) TYPE c,
         lv_addmove      TYPE c,
         lv_loevm        TYPE c,
         lv_sperr        TYPE c,
         lv_carialacak   TYPE c,
         lt_t003_accno   TYPE STANDARD TABLE OF zem_t003-accno,
         lt_t003         TYPE STANDARD TABLE OF zem_t003,
         " ls_t003         type zem_t003,
         ls_t003_accno   TYPE zem_t003-accno,
         lv_clvkn        TYPE char1,
         lv_addmax       TYPE zem_t003-netwr,
         lv_addmin       TYPE zem_t003-netwr,
         "     ls_t005         type zem_t005,

         lt_t015_bpid    TYPE STANDARD TABLE OF ty_t015_bpid,
         ls_t015_bpid    TYPE ty_t015_bpid.


  " select single * into ls_t005 from zem_t005 where bukrs = i_bukrs. "#EC CI_ALL_FIELDS_NEEDED


  SELECT currency FROM i_companycode INTO @lv_upb_typ UP TO 1 ROWS WHERE companycode = @i_bukrs.  "#EC CI_NOORDER
  ENDSELECT.

  IF lv_upb_typ IS INITIAL.
    lv_upb_typ = 'TRY'.
  ENDIF.


  SPLIT i_sector  AT ','  INTO TABLE lt_split.

  DESCRIBE TABLE lt_split LINES lv_count.

  DATA lt_t058    TYPE TABLE OF zem_t058 WITH HEADER LINE .
  DATA lt_blitems2 TYPE TABLE OF bapi3007_2 .

*  select * from zem_t058 into table lt_t058 "#EC CI_ALL_FIELDS_NEEDED
*    where bukrs eq i_bukrs .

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

  CLEAR:ls_fields. READ TABLE t_fields INTO ls_fields WITH KEY name = 'vkncol'     BINARY SEARCH. lv_clvkn    = ls_fields-value.
  CLEAR:ls_fields. READ TABLE t_fields INTO ls_fields WITH KEY name = 'loevm'      BINARY SEARCH. lv_loevm    = ls_fields-value.
  CLEAR:ls_fields. READ TABLE t_fields INTO ls_fields WITH KEY name = 'sperr'      BINARY SEARCH. lv_sperr    = ls_fields-value.
  CLEAR:ls_fields. READ TABLE t_fields INTO ls_fields WITH KEY name = 'carialacak' BINARY SEARCH. lv_carialacak = ls_fields-value.


  RANGES :lr_pafkt FOR zem_t015-pafkt.
  lr_pafkt-sign = 'I'.
  lr_pafkt-option = 'EQ'.
  lr_pafkt-low = '99'.
  APPEND lr_pafkt.


  lv_mtype = '01'.
  IF i_denetim EQ 1.
    lv_mtype = '06'.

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


  CLEAR: ls_fields. READ TABLE t_fields INTO ls_fields WITH KEY name = 'subitem' BINARY SEARCH.
  IF  ls_fields-value IS NOT INITIAL.
    lv_subitem = 'X'.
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

  DATA : lt_t018 TYPE TABLE OF zem_t018,
         ls_t018 TYPE  zem_t018.

  lt_kunnr[] = i_kunnr .
  LOOP AT lt_kunnr INTO ls_kunnr .

    TRANSLATE ls_kunnr-sign   TO UPPER CASE .
    TRANSLATE ls_kunnr-option TO UPPER CASE .

    IF ls_kunnr-low+0(1)  CA '0123456789' .
      UNPACK ls_kunnr-low  TO ls_kunnr-low  .
    ENDIF .
    IF ls_kunnr-high+0(1) CA '0123456789' .
      UNPACK ls_kunnr-high TO ls_kunnr-high .
    ENDIF .

    MODIFY lt_kunnr FROM ls_kunnr .

  ENDLOOP .

  IF i_alldoc NE 'X'.

    SELECT a1~taxnumber2   AS stcd2,
           a1~customer     AS kunnr,
           a1~customername AS name1,
           a1~country      AS land1
      FROM i_customer AS a1
      INNER JOIN zem_t017 AS b1
        ON a1~customer EQ b1~accno
      WHERE b1~cares EQ @sy-uname
        AND b1~btype  EQ 'D'
        AND a1~industry IN @lr_brsch
        AND b1~bukrs EQ @i_bukrs
      INTO CORRESPONDING FIELDS OF TABLE @lt_kunnrbuf.  "#EC CI_NOORDER

  ENDIF.

  SORT lt_kunnrbuf BY kunnr.

  "  perform user_exit_additional_data(zem_p000) "tables lt_kunnr using  'D' .     "#EC PF_TAB_CAT
*  gelen kunnr sektore ilişkilendiriyor
  .
  DESCRIBE TABLE lt_kunnr LINES lv_count.
  DESCRIBE TABLE i_umskz LINES lv_umscn.

  IF i_itmcs EQ 'X'.
    lv_kdate = i_kdate. date lv_kdate lv_budat.
  ELSE.
    lv_kdate = i_kdat2. date lv_kdate lv_budat.
  ENDIF.

  e_warning = '0'.
  IF lv_count GT 0.

    LOOP AT lt_kunnr INTO ls_kunnr.

      TRANSLATE ls_kunnr-option TO UPPER CASE.

      IF ls_kunnr-high IS NOT INITIAL AND ls_kunnr-option EQ 'BT'.

        lv_lhigh = ls_kunnr-high.
        lv_llow  = ls_kunnr-low.

        lv_count = lv_lhigh - lv_llow + 1.

        DO lv_count TIMES.

          lv_accno = lv_llow.

          CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
            EXPORTING
              input  = lv_accno
            IMPORTING
              output = lv_accno.



          IF lv_clvkn = 'X'.

            SORT lt_accno BY kunnr.
            READ TABLE lt_accno INTO ls_accno WITH KEY kunnr = lv_accno BINARY SEARCH.

            IF sy-subrc NE 0.
              CLEAR:lv_stcd2.
              SELECT SINGLE taxnumber2 FROM i_customer INTO @lv_stcd2 WHERE  customer = @lv_accno.

              IF sy-subrc EQ 0 AND lv_stcd2 IS NOT INITIAL.
                SELECT a1~customer          AS kunnr,
          a1~taxnumber2       AS stcd2,
          a1~taxnumber3       AS stcd3,
          a1~postingisblocked AS a1_sperr,
          a1~deletionindicator AS a1_loevm,
          "b1~postingisblocked as b1_sperr,
          b1~deletionindicator AS b1_loevm
     FROM i_customer AS a1
     INNER JOIN i_customercompany AS b1
       ON b1~customer = a1~customer
     WHERE a1~taxnumber2 = @lv_stcd2
       AND a1~industry IN @lr_brsch
       AND b1~companycode EQ @i_bukrs
     INTO CORRESPONDING FIELDS OF TABLE @lt_ty_temp_kan1.  "#EC CI_NOORDER
              ENDIF.


            ENDIF.


          ELSE.

            SELECT a1~customer           AS kunnr,
                   a1~taxnumber2        AS stcd2,
                   a1~taxnumber3        AS stcd3,
                   a1~postingisblocked  AS a1_sperr,
                   a1~deletionindicator AS a1_loevm,
                   "b1~postingisblocked  as b1_sperr,
                   b1~deletionindicator AS b1_loevm
              FROM i_customer AS a1
              INNER JOIN i_customercompany AS b1
                ON b1~customer = a1~customer
              WHERE a1~customer = @lv_accno
                AND a1~industry IN @lr_brsch
                AND b1~companycode EQ @i_bukrs
              INTO CORRESPONDING FIELDS OF TABLE @lt_ty_temp_kan1.  "#EC CI_NOORDER

          ENDIF.


          IF lv_loevm NE 'X'.
            DELETE lt_ty_temp_kan1 WHERE b1_loevm = 'X' OR a1_loevm = 'X'. "#EC CI_STDSEQ
          ENDIF.


          IF lt_ty_temp_kan1 IS INITIAL.
            e_warning = '4'.
          ENDIF.


          IF lv_sperr NE 'X'.
            DELETE lt_ty_temp_kan1 WHERE b1_sperr = 'X' OR a1_sperr = 'X'. "#EC CI_STDSEQ
          ENDIF.


          IF lt_ty_temp_kan1 IS INITIAL.
            e_warning = '3'.
          ENDIF.


          LOOP AT lt_ty_temp_kan1 INTO ls_ty_temp_kan1.  "#EC CI_NESTED
*          if sy-subrc = 0.
            ls_accno-kunnr = ls_ty_temp_kan1-kunnr.APPEND ls_accno TO lt_accno.

            IF i_alldoc EQ 'X'.
              lv_xfeld = 'X'.
            ELSE.
              READ TABLE lt_kunnrbuf WITH KEY kunnr = ls_ty_temp_kan1-kunnr BINARY SEARCH.
              IF sy-subrc EQ 0.
                lv_xfeld = 'X'.
              ELSE.
                lv_xfeld = ''.
              ENDIF.
            ENDIF.
            IF lv_xfeld EQ 'X'.
              IF i_itmcs EQ 'X'.


                CALL FUNCTION 'BAPI_AR_ACC_GETOPENITEMS'
                  EXPORTING
                    companycode = i_bukrs
                    customer    = ls_ty_temp_kan1-kunnr
                    keydate     = i_kdate
                    noteditems  = ' '
                  IMPORTING
                    return      = ls_return
                  TABLES
                    lineitems   = lt_blitems.

                LOOP AT lt_t058 .  "#EC CI_NESTED
                  CLEAR lt_blitems2[] .
                  IF lt_t058-rfcdest IS INITIAL .
*                    call function 'BAPI_AR_ACC_GETOPENITEMS'
*                      exporting
*                        companycode = lt_t058-obukr
*                        customer    = ls_ty_temp_kan1-kunnr
*                        keydate     = i_kdate
*                        noteditems  = ' '
*                      importing
*                        return      = ls_return
*                      tables
*                        lineitems   = lt_blitems2.
                  ELSE .
*                    call function 'ZBAPI_AR_ACC_GETOPENITEMS' destination lt_t058-rfcdest
*                      exporting
*                        companycode = lt_t058-obukr
*                        stcd2       = ls_ty_temp_kan1-stcd2
*                        keydate     = i_kdate
*                        noteditems  = ' '
*                      importing
*                        return      = ls_return
*                      tables
*                        lineitems   = lt_blitems2.
                  ENDIF .

                  APPEND LINES OF lt_blitems2 TO lt_blitems .
                ENDLOOP .

              ELSE.

                CALL FUNCTION 'BAPI_AR_ACC_GETSTATEMENT'
                  EXPORTING
                    companycode = i_bukrs
                    customer    = ls_ty_temp_kan1-kunnr
                    date_from   = i_kdat1
                    date_to     = i_kdat2
                    noteditems  = ' '
                  IMPORTING
                    return      = ls_return
                  TABLES
                    lineitems   = lt_blitems.
              ENDIF.


              IF i_gsber IS NOT INITIAL .
                DELETE lt_blitems WHERE bus_area NE i_gsber . "#EC CI_STDSEQ
              ENDIF .
              " Tüm Carileri ve Açık Kalemleri Seçtiyse 0'lı bakiyeler gelsin
              DESCRIBE TABLE lt_blitems LINES lv_tcount.
              LOOP AT lt_blitems INTO ls_blitems WHERE sp_gl_ind IS NOT INITIAL. "#EC CI_STDSEQ
                ADD 1 TO lv_ocount.
              ENDLOOP.

              CLEAR: ls_blitems.

              IF lv_addzero = 't' AND  lt_blitems[] IS INITIAL.
                sifirbakiyekontrol i_bukrs '01' ls_ty_temp_kan1-kunnr lv_addzero_proc.
              ELSE.
                lv_addzero_proc = 'X'.
              ENDIF.

              IF lt_return IS NOT INITIAL.
              ENDIF.

              IF ( lt_blitems[] IS INITIAL OR ( lv_tcount EQ lv_ocount ) ) AND i_itmcs EQ 'X' AND  lv_addzero_proc EQ 'X'. " and i_mstatus eq '01'.
                ls_blitems-comp_code   = i_bukrs.
                ls_blitems-customer    = ls_ty_temp_kan1-kunnr.
                ls_blitems-currency    = lv_upb_typ.
                ls_blitems-loc_currcy  = lv_upb_typ.
                ls_blitems-db_cr_ind   = 'S'.
                ls_blitems-lc_amount   = CONV #( 0 ).
                ls_blitems-amt_doccur  = CONV #( 0 ).
                APPEND ls_blitems TO lt_blitems. CLEAR ls_blitems.
              ENDIF.
              APPEND: ls_return TO lt_return.
              LOOP AT lt_blitems INTO ls_blitems.  "#EC CI_NESTED
                ls_blitems-customer = lv_accno.MODIFY lt_blitems FROM ls_blitems.
              ENDLOOP.
              APPEND LINES OF lt_blitems TO lt_items.
              CLEAR: lv_ocount, lv_tcount.
            ENDIF.
*          endif .
          ENDLOOP.

          ADD 1 TO lv_llow.
          CLEAR : lt_blitems, ls_return, ls_ty_temp_kan1.

        ENDDO.

        lv_xfeld = ''.

      ELSEIF ls_kunnr-high IS INITIAL AND ls_kunnr-option EQ 'EQ'.
        lv_accno = ls_kunnr-low.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
          EXPORTING
            input  = lv_accno
          IMPORTING
            output = lv_accno.

*        select * into ls_knaa1 up to 1 rows  from kna1 where kunnr = lv_accno and brsch in lr_brsch. endselect.


        IF lv_clvkn = 'X'.

          SORT lt_accno BY kunnr.                      "#EC CI_SORTLOOP
          READ TABLE lt_accno INTO ls_accno WITH KEY kunnr = lv_accno BINARY SEARCH.

          IF sy-subrc NE 0.

            CLEAR:lv_stcd2.
            SELECT SINGLE taxnumber2 FROM i_customer INTO @lv_stcd2 WHERE  customer = @lv_accno.

            IF sy-subrc EQ 0 AND lv_stcd2 IS NOT INITIAL.
              SELECT a1~customer           AS kunnr,
         a1~taxnumber2        AS stcd2,
         a1~taxnumber3        AS stcd3,
         a1~postingisblocked  AS a1_sperr,
         a1~deletionindicator AS a1_loevm,
       "  b1~postingisblocked  as b1_sperr,
         b1~deletionindicator AS b1_loevm
    FROM i_customer AS a1
    INNER JOIN i_customercompany AS b1
      ON b1~customer = a1~customer
    WHERE a1~taxnumber2 = @lv_stcd2
      AND a1~industry IN @lr_brsch
      AND b1~companycode EQ @i_bukrs
    INTO CORRESPONDING FIELDS OF TABLE @lt_ty_temp_kan1.  "#EC CI_NOORDER

            ENDIF.

          ENDIF.


        ELSE.

          SELECT a1~kunnr
                 a1~stcd2
                 a1~stcd3
                 a1~sperr AS a1_sperr
                 a1~loevm AS a1_loevm
                 b1~sperr AS b1_sperr
                 b1~loevm AS b1_loevm   INTO CORRESPONDING FIELDS OF TABLE lt_ty_temp_kan1  FROM kna1  AS a1
                                                                  INNER JOIN knb1 AS b1 ON b1~kunnr = a1~kunnr
                                                                                     WHERE a1~kunnr = lv_accno
                                                                                          AND brsch IN lr_brsch AND b1~bukrs EQ i_bukrs.  "#EC CI_NOORDER

        ENDIF.

        IF lv_loevm NE 'X'.
          DELETE lt_ty_temp_kan1 WHERE b1_loevm = 'X' OR a1_loevm = 'X'. "#EC CI_STDSEQ
        ENDIF.
        IF lt_ty_temp_kan1 IS INITIAL.
          e_warning = '4'.
        ENDIF.
        IF lv_sperr NE 'X'.
          DELETE lt_ty_temp_kan1 WHERE b1_sperr = 'X' OR a1_sperr = 'X'. "#EC CI_STDSEQ
        ENDIF.
        IF lt_ty_temp_kan1 IS INITIAL.
          e_warning = '3'.
        ENDIF.
*        if sy-subrc = 0.
        LOOP AT lt_ty_temp_kan1 INTO ls_ty_temp_kan1.  "#EC CI_NESTED

          ls_accno-kunnr = ls_ty_temp_kan1-kunnr.
          APPEND ls_accno TO lt_accno.

          IF i_alldoc EQ 'X'.
            lv_xfeld = 'X'.
          ELSE.
            READ TABLE lt_kunnrbuf WITH KEY kunnr = ls_ty_temp_kan1-kunnr. "#EC CI_STDSEQ
            IF sy-subrc EQ 0.
              lv_xfeld = 'X'.
            ELSE.
              lv_xfeld = ''.
            ENDIF.
          ENDIF.

          IF lv_xfeld EQ 'X'.


            IF i_itmcs EQ 'X'.

              CALL FUNCTION 'BAPI_AR_ACC_GETOPENITEMS'
                EXPORTING
                  companycode = i_bukrs
                  customer    = ls_ty_temp_kan1-kunnr
                  keydate     = i_kdate
                  noteditems  = ' '
                IMPORTING
                  return      = ls_return
                TABLES
                  lineitems   = lt_blitems.

              LOOP AT lt_t058 .  "#EC CI_NESTED
                CLEAR lt_blitems2[] .
                IF lt_t058-rfcdest IS INITIAL .
*                  call function 'BAPI_AR_ACC_GETOPENITEMS'
*                    exporting
*                      companycode = lt_t058-obukr
*                      customer    = ls_ty_temp_kan1-kunnr
*                      keydate     = i_kdate
*                      noteditems  = ' '
*                    importing
*                      return      = ls_return
*                    tables
*                      lineitems   = lt_blitems2.
                ELSE .
*                  call function 'ZBAPI_AR_ACC_GETOPENITEMS' destination lt_t058-rfcdest
*                    exporting
*                      companycode = lt_t058-obukr
*                      stcd2       = ls_ty_temp_kan1-stcd2
*                      keydate     = i_kdate
*                      noteditems  = ' '
*                    importing
*                      return      = ls_return
*                    tables
*                      lineitems   = lt_blitems2.
                ENDIF .

                APPEND LINES OF lt_blitems2 TO lt_blitems .
              ENDLOOP .

              IF i_alldoc EQ 'X' AND i_satitems  EQ 'X' AND i_detail EQ 'X'.





                SELECT SINGLE Supplier
                FROM I_Customer
                WHERE Customer = @ls_ty_temp_kan1-kunnr
                INTO @lv_lifnr2.
                CALL FUNCTION 'BAPI_AP_ACC_GETOPENITEMS'
                  EXPORTING
                    companycode = i_bukrs
                    vendor      = lv_lifnr2
                    keydate     = i_kdate
                    noteditems  = ' '
                  IMPORTING
                    return      = ls_return
                  TABLES
                    lineitems   = llt_blitems.



                FIELD-SYMBOLS:
                  <fs_source> TYPE any,
                  <fs_target> TYPE any.

                LOOP AT llt_blitems INTO lls_blitems.  "#EC CI_NESTED
                  CLEAR ls_blitems.

                  " Dinamik olarak tüm alanları kopyala
                  DO.
                    ASSIGN COMPONENT sy-index OF STRUCTURE lls_blitems TO <fs_source>.
                    ASSIGN COMPONENT sy-index OF STRUCTURE ls_blitems TO <fs_target>.
                    IF sy-subrc <> 0.
                      EXIT.
                    ENDIF.
                    <fs_target> = <fs_source>.
                  ENDDO.

                  " Ek alanı manuel ekle
                  ls_blitems-customer = ls_ty_temp_kan1-kunnr.

                  APPEND ls_blitems TO lt_blitems.
                ENDLOOP.

              ENDIF.
              IF  i_alldoc EQ 'X' AND lv_subitem  EQ 'X' AND i_detail EQ 'X'.

                ls_gpart-sign = 'I'.
                ls_gpart-low = ls_ty_temp_kan1-kunnr.
                ls_gpart-option = 'EQ'.
                APPEND ls_gpart TO lt_gpart.

                lv_key_date = i_kdate.
                IF i_kdate = 00000000.
                  lv_key_date = i_kdat2.
                ENDIF.

                CALL FUNCTION 'ZEM_F001_46'
                  EXPORTING
                    i_date   = lv_key_date
                    i_gpart  = lt_gpart
                    i_tcvkn  = lt_tcvknt
                    i_augst  = i_itmcs
                    i_sirkod = i_bukrs
                    i_type   = '00'
                  CHANGING
                    lt_items = lt_zfica_list.

                LOOP AT lt_zfica_list INTO ls_zfica_list.  "#EC CI_NESTED

                  MOVE :  ls_zfica_list-gpart  TO  ls_blitems-customer,

                          ls_zfica_list-bldat  TO  ls_blitems-doc_date,
                          ls_zfica_list-bldat  TO  ls_blitems-pstng_date,
                          ls_zfica_list-erdat  TO  ls_blitems-entry_date,

                          ls_zfica_list-waers  TO  ls_blitems-currency,
                          ls_zfica_list-blart  TO  ls_blitems-doc_type,

                          ls_zfica_list-waers  TO  ls_blitems-loc_currcy,
                          'ISU'                TO  ls_blitems-bus_area,
                          i_bukrs              TO  ls_blitems-comp_code ,
                          ls_zfica_list-xblnr  TO  ls_blitems-ref_doc_no,
                          ls_zfica_list-opbel  TO  ls_blitems-ref_key_1 .


                  ls_blitems-db_cr_ind  = 'S'  .
                  ls_blitems-amt_doccur = ls_zfica_list-betrh .
                  ls_blitems-lc_amount  = ls_zfica_list-betrh .

                  IF ls_blitems-lc_amount LE 0 .
                    ls_blitems-amt_doccur = ls_blitems-amt_doccur * -1 .
                    ls_blitems-lc_amount  = ls_blitems-lc_amount  * -1 .
                    ls_blitems-db_cr_ind  = 'H' .
                  ENDIF .
                  APPEND ls_blitems TO lt_blitems.CLEAR:ls_blitems.

                ENDLOOP.

                SELECT
                  domname
                  valpos
                  domvalue_l
                   domvalue_h
                   FROM dd07v INTO TABLE lv_subitems WHERE domname = 'ZEM_DO_115' AND ddlanguage = 'T'. "#EC CI_ALL_FIELDS_NEEDED

                LOOP AT  lv_subitems INTO ls_subitems.  "#EC CI_NOORDER

                  IF ls_subitems IS INITIAL.
                  ENDIF.


                  lv_ty_tabix_sub = sy-tabix.
                  lv_ty_tabix_sub = lv_ty_tabix_sub - 1 .

                  CONCATENATE 'subitemlist[' lv_ty_tabix_sub '][val]' INTO lv_sub_string.
                  CLEAR: ls_fields.
                  READ TABLE t_fields INTO ls_fields WITH KEY name = lv_sub_string BINARY SEARCH.

                  IF  ls_fields-value IS NOT INITIAL.

                    lv_type  = ls_fields-value.
                    CALL FUNCTION 'ZEM_F001_46'
                      EXPORTING
                        i_date   = lv_key_date
                        i_gpart  = lt_gpart
                        i_tcvkn  = lt_tcvknt
                        i_augst  = i_itmcs
                        i_type   = lv_type
                      CHANGING
                        lt_items = lt_zfica_list.


                    LOOP AT lt_zfica_list INTO ls_zfica_list.  "#EC CI_NESTED

                      MOVE :  ls_zfica_list-gpart  TO  ls_blitems-customer,

                              ls_zfica_list-bldat  TO  ls_blitems-doc_date,
                              ls_zfica_list-bldat  TO  ls_blitems-pstng_date,
                              ls_zfica_list-erdat  TO  ls_blitems-entry_date,

                              ls_zfica_list-waers  TO  ls_blitems-currency,
                              ls_zfica_list-blart  TO  ls_blitems-doc_type,

                              ls_zfica_list-waers  TO  ls_blitems-loc_currcy,
                              'ISU'                TO  ls_blitems-bus_area,
                              i_bukrs              TO  ls_blitems-comp_code ,
                              ls_zfica_list-xblnr  TO  ls_blitems-ref_doc_no,
                              ls_zfica_list-opbel  TO  ls_blitems-ref_key_1 .

                      ls_blitems-db_cr_ind  = 'S'  .
                      ls_blitems-amt_doccur = ls_zfica_list-betrh .
                      ls_blitems-lc_amount  = ls_zfica_list-betrh .

                      IF ls_blitems-lc_amount LE 0 .
                        ls_blitems-amt_doccur = ls_blitems-amt_doccur * -1 .
                        ls_blitems-lc_amount  = ls_blitems-lc_amount  * -1 .
                        ls_blitems-db_cr_ind  = 'H' .
                      ENDIF .

                      APPEND ls_blitems TO lt_blitems.CLEAR:ls_blitems.
                    ENDLOOP.
                  ENDIF.
                ENDLOOP.
              ENDIF.

            ELSE.

              CALL FUNCTION 'BAPI_AR_ACC_GETSTATEMENT'
                EXPORTING
                  companycode = i_bukrs
                  customer    = ls_ty_temp_kan1-kunnr
                  date_from   = i_kdat1
                  date_to     = i_kdat2
                  noteditems  = ' '
                IMPORTING
                  return      = ls_return
                TABLES
                  lineitems   = lt_blitems.


              IF i_alldoc EQ 'X' AND i_satitems  EQ 'X' AND i_detail EQ 'X'.




                SELECT lifnr stcd2 UP TO 1 ROWS INTO (lv_lifnr2 , lv_stcd2 ) FROM kna1 WHERE kunnr = ls_ty_temp_kan1-kunnr .ENDSELECT.  "#EC CI_NOORDER
                CALL FUNCTION 'BAPI_AP_ACC_GETSTATEMENT'
                  EXPORTING
                    companycode = i_bukrs
                    vendor      = lv_lifnr2
                    date_from   = i_kdat1
                    date_to     = i_kdat2
                    noteditems  = ' '
                  IMPORTING
                    return      = ls_return
                  TABLES
                    lineitems   = llt_blitems.

                CLEAR:
                  <fs_source> ,<fs_target> .

                LOOP AT llt_blitems INTO lls_blitems.  "#EC CI_NESTED
                  CLEAR ls_blitems.

                  " Dinamik olarak tüm alanları kopyala
                  DO.
                    ASSIGN COMPONENT sy-index OF STRUCTURE lls_blitems TO <fs_source>.
                    ASSIGN COMPONENT sy-index OF STRUCTURE ls_blitems TO <fs_target>.
                    IF sy-subrc <> 0.
                      EXIT.
                    ENDIF.
                    <fs_target> = <fs_source>.
                  ENDDO.

                  " Ek alanı manuel ekle
                  ls_blitems-customer = ls_ty_temp_kan1-kunnr.

                  APPEND ls_blitems TO lt_blitems.
                ENDLOOP.
              ENDIF.

              IF  i_alldoc EQ 'X' AND lv_subitem  EQ 'X' AND i_detail EQ 'X'.

                ls_gpart-sign = 'I'.
                ls_gpart-low = ls_ty_temp_kan1-kunnr.
                ls_gpart-option = 'EQ'.
                APPEND ls_gpart TO lt_gpart.

                lv_key_date = i_kdate.
                IF i_kdate = 00000000.
                  lv_key_date = i_kdat2.
                ENDIF.


                CALL FUNCTION 'ZEM_F001_46'
                  EXPORTING
                    i_date   = lv_key_date
                    i_gpart  = lt_gpart
                    i_tcvkn  = lt_tcvknt
                    i_augst  = i_itmcs
                    i_sirkod = i_bukrs
                    i_type   = '00'
                  CHANGING
                    lt_items = lt_zfica_list.

                LOOP AT lt_zfica_list INTO ls_zfica_list.  "#EC CI_NESTED

                  MOVE :  ls_zfica_list-gpart  TO  ls_blitems-customer,

                          ls_zfica_list-bldat  TO  ls_blitems-doc_date,
                          ls_zfica_list-bldat  TO  ls_blitems-pstng_date,
                          ls_zfica_list-erdat  TO  ls_blitems-entry_date,

                          ls_zfica_list-waers  TO  ls_blitems-currency,
                          ls_zfica_list-blart  TO  ls_blitems-doc_type,

                          ls_zfica_list-waers  TO  ls_blitems-loc_currcy,
                          'ISU'                TO  ls_blitems-bus_area,
                          i_bukrs              TO  ls_blitems-comp_code ,
                          ls_zfica_list-xblnr  TO  ls_blitems-ref_doc_no,
                          ls_zfica_list-opbel  TO  ls_blitems-ref_key_1 .

                  ls_blitems-db_cr_ind  = 'S'  .
                  ls_blitems-amt_doccur = ls_zfica_list-betrh .
                  ls_blitems-lc_amount  = ls_zfica_list-betrh .

                  IF ls_blitems-lc_amount LE 0 .
                    ls_blitems-amt_doccur = ls_blitems-amt_doccur * -1 .
                    ls_blitems-lc_amount  = ls_blitems-lc_amount  * -1 .
                    ls_blitems-db_cr_ind  = 'H' .
                  ENDIF .
                  APPEND ls_blitems TO lt_blitems.CLEAR:ls_blitems.

                ENDLOOP.

                SELECT value_position
                  FROM ddcds_customer_domain_value(
                         p_domain_name = 'ZEM_DO_115' )
                  INTO TABLE @lv_subitems.  "#EC CI_NOORDER

                LOOP AT  lv_subitems INTO ls_subitems.  "#EC CI_NESTED

                  lv_ty_tabix_sub = sy-tabix.
                  lv_ty_tabix_sub = lv_ty_tabix_sub - 1 .

                  CONCATENATE 'subitemlist[' lv_ty_tabix_sub '][val]' INTO lv_sub_string.
                  CLEAR: ls_fields.
                  READ TABLE t_fields INTO ls_fields WITH KEY name = lv_sub_string BINARY SEARCH.

                  IF  ls_fields-value IS NOT INITIAL.

                    lv_type  = ls_fields-value.
                    CALL FUNCTION 'ZEM_F001_46'
                      EXPORTING
                        i_date   = lv_key_date
                        i_gpart  = lt_gpart
                        i_tcvkn  = lt_tcvknt
                        i_augst  = i_itmcs
                        i_type   = lv_type
                      CHANGING
                        lt_items = lt_zfica_list.

                    LOOP AT lt_zfica_list INTO ls_zfica_list.  "#EC CI_NESTED

                      MOVE :  ls_zfica_list-gpart  TO  ls_blitems-customer,

                              ls_zfica_list-bldat  TO  ls_blitems-doc_date,
                              ls_zfica_list-bldat  TO  ls_blitems-pstng_date,
                              ls_zfica_list-erdat  TO  ls_blitems-entry_date,

                              ls_zfica_list-waers  TO  ls_blitems-currency,
                              ls_zfica_list-blart  TO  ls_blitems-doc_type,

                              ls_zfica_list-waers  TO  ls_blitems-loc_currcy,
                              'ISU'                TO  ls_blitems-bus_area,
                              i_bukrs              TO  ls_blitems-comp_code ,
                              ls_zfica_list-xblnr  TO  ls_blitems-ref_doc_no,
                              ls_zfica_list-opbel  TO  ls_blitems-ref_key_1 .

                      ls_blitems-db_cr_ind  = 'S'  .
                      ls_blitems-amt_doccur = ls_zfica_list-betrh .
                      ls_blitems-lc_amount  = ls_zfica_list-betrh .

                      IF ls_blitems-lc_amount LE 0 .
                        ls_blitems-amt_doccur = ls_blitems-amt_doccur * -1 .
                        ls_blitems-lc_amount  = ls_blitems-lc_amount  * -1 .
                        ls_blitems-db_cr_ind  = 'H' .
                      ENDIF .
                      APPEND ls_blitems TO lt_blitems.CLEAR:ls_blitems.

                    ENDLOOP.
                  ENDIF.

                ENDLOOP.

              ENDIF.

            ENDIF.

            IF i_gsber IS NOT INITIAL .
              DELETE lt_blitems WHERE bus_area NE i_gsber . "#EC CI_STDSEQ
            ENDIF .

            " Tüm Carileri ve Açık Kalemleri Seçtiyse 0'lı bakiyeler gelsin
            DESCRIBE TABLE lt_blitems LINES lv_tcount.
            LOOP AT lt_blitems INTO ls_blitems WHERE sp_gl_ind IS NOT INITIAL. "#EC CI_STDSEQ
              ADD 1 TO lv_ocount.
            ENDLOOP.
            CLEAR ls_blitems.


            IF lv_addzero = 't' AND  lt_blitems[] IS INITIAL.
              sifirbakiyekontrol i_bukrs '01' ls_ty_temp_kan1-kunnr lv_addzero_proc.

***              clear:lt_t003,ls_t003,lv_addzero_proc .
***
***              select * from zem_t003 into corresponding fields of table lt_t003  where formn = ( select  max( formn ) from zem_t003 where bukrs  = i_bukrs and mtype  = '01' and  accno  = ls_ty_temp_kan1-kunnr  ) and
***                seqno = ( select  max( seqno ) from zem_t003 where  formn = ( select  max( formn ) from zem_t003 where bukrs  = i_bukrs and mtype  = '01' and  accno  = ls_ty_temp_kan1-kunnr  ) ).
***
***
***
****              endselect.
***
***              loop at lt_t003 into ls_t003 where netwr ne '0.00'.
***                lv_addzero_proc = 'X'.
***                break-point.
***              endloop.


            ELSE.
              lv_addzero_proc = 'X'.
            ENDIF.


            IF ( lt_blitems[] IS INITIAL OR ( lv_tcount EQ lv_ocount ) ) AND i_itmcs EQ 'X' AND  lv_addzero_proc = 'X'. " and i_mstatus eq '01'.
              ls_blitems-comp_code    = i_bukrs.
              ls_blitems-customer     = ls_ty_temp_kan1-kunnr.
              ls_blitems-currency     = lv_upb_typ.
              ls_blitems-loc_currcy   = lv_upb_typ.
              ls_blitems-db_cr_ind    = 'S'.
              ls_blitems-lc_amount    = CONV #( 0 ).
              ls_blitems-amt_doccur   = CONV #( 0 ).
              APPEND ls_blitems TO lt_blitems. CLEAR ls_blitems.
            ENDIF.

            APPEND: ls_return TO lt_return.
            LOOP AT lt_blitems INTO ls_blitems.  "#EC CI_NESTED
              ls_blitems-customer = lv_accno.MODIFY lt_blitems FROM ls_blitems.
            ENDLOOP.
            APPEND LINES OF lt_blitems TO lt_items.
            CLEAR: lv_ocount, lv_tcount.

          ENDIF.
        ENDLOOP.
*        endif.
        lv_xfeld = ''.
        CLEAR : lt_blitems, ls_return, ls_ty_temp_kan1-kunnr.

      ENDIF.

    ENDLOOP.

  ELSE.

    IF i_alldoc EQ 'X'.

*      select * from kna1 into corresponding fields of table lt_kunnr.
      SELECT * INTO CORRESPONDING FIELDS OF TABLE gt_knb1  FROM knb1 AS b1 "#EC CI_ALL_FIELDS_NEEDED
                                                     INNER JOIN kna1 AS a1 ON a1~kunnr = b1~kunnr
                                                          WHERE b1~bukrs EQ i_bukrs
                                                            AND a1~brsch IN lr_brsch.  "#EC CI_NOORDER





      SORT lt_accno BY kunnr.
      LOOP AT gt_knb1.  "#EC CI_NESTED



        IF lv_clvkn = 'X'.

          READ TABLE lt_accno INTO ls_accno WITH KEY kunnr = gt_knb1-kunnr BINARY SEARCH.

          IF sy-subrc NE 0.

            CLEAR:lv_stcd2.
            SELECT SINGLE taxnumber2 FROM i_customer INTO @lv_stcd2 WHERE customer = @gt_knb1-kunnr.

            IF sy-subrc EQ 0 AND lv_stcd2 IS NOT INITIAL.
              SELECT a1~kunnr
                     a1~stcd2
                     a1~stcd3
                     a1~sperr AS a1_sperr
                     a1~loevm AS a1_loevm
                     b1~sperr AS b1_sperr
                     b1~loevm AS b1_loevm   INTO CORRESPONDING FIELDS OF TABLE lt_ty_temp_kan1  FROM   kna1  AS a1
                                                                                          INNER JOIN knb1 AS b1 ON b1~kunnr = a1~kunnr
                                                                                            WHERE a1~stcd2 = lv_stcd2
                                                                                                AND brsch IN lr_brsch AND b1~bukrs EQ i_bukrs.  "#EC CI_NOORDER

            ENDIF.

          ENDIF.


        ELSE.

          SELECT a1~kunnr
                 a1~stcd2
                 a1~stcd3
                 a1~sperr AS a1_sperr
                 a1~loevm AS a1_loevm
                 b1~sperr AS b1_sperr
                 b1~loevm AS b1_loevm   INTO CORRESPONDING FIELDS OF TABLE lt_ty_temp_kan1  FROM kna1  AS a1
                                                                  INNER JOIN knb1 AS b1 ON b1~kunnr = a1~kunnr
                                                                                     WHERE a1~kunnr = gt_knb1-kunnr
                                                                                          AND brsch IN lr_brsch AND b1~bukrs EQ i_bukrs.  "#EC CI_NOORDER

        ENDIF.

        IF lv_loevm NE 'X'.
          DELETE lt_ty_temp_kan1 WHERE b1_loevm = 'X' OR a1_loevm = 'X'. "#EC CI_STDSEQ
        ENDIF.
        IF lt_ty_temp_kan1 IS INITIAL.
          e_warning = '4'.
        ENDIF.
        IF lv_sperr NE 'X'.
          DELETE lt_ty_temp_kan1 WHERE b1_sperr = 'X' OR a1_sperr = 'X'. "#EC CI_STDSEQ
        ENDIF.
        IF lt_ty_temp_kan1 IS INITIAL.
          e_warning = '3'.
        ENDIF.
*        if sy-subrc = 0.
        LOOP AT lt_ty_temp_kan1 INTO ls_ty_temp_kan1.  "#EC CI_NESTED

          ls_accno-kunnr = ls_ty_temp_kan1-kunnr.
          APPEND ls_accno TO lt_accno.


          IF i_itmcs EQ 'X'.

            CALL FUNCTION 'BAPI_AR_ACC_GETOPENITEMS'
              EXPORTING
                companycode = i_bukrs
                customer    = ls_ty_temp_kan1-kunnr
                keydate     = i_kdate
                noteditems  = ' '
              IMPORTING
                return      = ls_return
              TABLES
                lineitems   = lt_blitems.

            LOOP AT lt_t058 .  "#EC CI_NESTED
              CLEAR lt_blitems2[] .
              IF lt_t058-rfcdest IS INITIAL .
*                  call function 'BAPI_AR_ACC_GETOPENITEMS'
*                    exporting
*                      companycode = lt_t058-obukr
*                      customer    = ls_ty_temp_kan1-kunnr
*                      keydate     = i_kdate
*                      noteditems  = ' '
*                    importing
*                      return      = ls_return
*                    tables
*                      lineitems   = lt_blitems2.
              ELSE .
*                  call function 'ZBAPI_AR_ACC_GETOPENITEMS' destination lt_t058-rfcdest
*                    exporting
*                      companycode = lt_t058-obukr
*                      stcd2       = ls_ty_temp_kan1-stcd2
*                      keydate     = i_kdate
*                      noteditems  = ' '
*                    importing
*                      return      = ls_return
*                    tables
*                      lineitems   = lt_blitems2.
              ENDIF .

              APPEND LINES OF lt_blitems2 TO lt_blitems .
            ENDLOOP .

          ELSE.

            CALL FUNCTION 'BAPI_AR_ACC_GETSTATEMENT'
              EXPORTING
                companycode = i_bukrs
                customer    = ls_ty_temp_kan1-kunnr
                date_from   = i_kdat1
                date_to     = i_kdat2
                noteditems  = ' '
              IMPORTING
                return      = ls_return
              TABLES
                lineitems   = lt_blitems.

          ENDIF.

          IF i_alldoc EQ 'X' AND i_satitems  EQ 'X' AND i_detail EQ 'X'.

            SELECT lifnr UP TO 1 ROWS INTO lv_lifnr2 FROM kna1 WHERE kunnr = lv_accno.ENDSELECT.  "#EC CI_NOORDER
            CALL FUNCTION 'BAPI_AP_ACC_GETSTATEMENT'
              EXPORTING
                companycode = i_bukrs
                vendor      = lv_lifnr2
                date_from   = i_kdat1
                date_to     = i_kdat2
                noteditems  = ' '
              IMPORTING
                return      = ls_return
              TABLES
                lineitems   = llt_blitems.

          ENDIF.


          CLEAR: <fs_source> ,  <fs_target> .

          LOOP AT llt_blitems INTO lls_blitems.  "#EC CI_NESTED
            CLEAR ls_blitems.

            " Dinamik olarak tüm alanları kopyala
            DO.
              ASSIGN COMPONENT sy-index OF STRUCTURE lls_blitems TO <fs_source>.
              ASSIGN COMPONENT sy-index OF STRUCTURE ls_blitems TO <fs_target>.
              IF sy-subrc <> 0.
                EXIT.
              ENDIF.
              <fs_target> = <fs_source>.
            ENDDO.

            " Ek alanı manuel ekle
            ls_blitems-customer = ls_ty_temp_kan1-kunnr.

            APPEND ls_blitems TO lt_blitems.
          ENDLOOP.

          IF i_gsber IS NOT INITIAL . DELETE lt_blitems WHERE bus_area NE i_gsber . ENDIF . "#EC CI_STDSEQ

          " Tüm Carileri ve Açık Kalemleri Seçtiyse 0'lı bakiyeler gelsin
          DESCRIBE TABLE lt_blitems LINES lv_tcount.
          LOOP AT lt_blitems INTO ls_blitems WHERE sp_gl_ind IS NOT INITIAL. ADD 1 TO lv_ocount. ENDLOOP. "#EC CI_STDSEQ
          CLEAR ls_blitems.

          IF lv_addzero = 't' AND  lt_blitems[] IS INITIAL.
            sifirbakiyekontrol i_bukrs '01' ls_ty_temp_kan1-kunnr lv_addzero_proc.
          ELSE.
            lv_addzero_proc = 'X'.
          ENDIF.


          IF ( lt_blitems[] IS INITIAL OR ( lv_tcount EQ lv_ocount ) ) AND i_itmcs EQ 'X' AND  lv_addzero_proc = 'X'.. " and i_mstatus eq '01'.
            ls_blitems-comp_code    = i_bukrs.
            ls_blitems-customer     = ls_ty_temp_kan1-kunnr.
            ls_blitems-currency     = lv_upb_typ.
            ls_blitems-loc_currcy   = lv_upb_typ.
            ls_blitems-db_cr_ind    = 'S'.
            ls_blitems-lc_amount    = CONV #( 0 ).
            ls_blitems-amt_doccur   = CONV #( 0 ).
            APPEND ls_blitems TO lt_blitems. CLEAR ls_blitems.
          ENDIF.

          APPEND: ls_return TO lt_return.
          LOOP AT lt_blitems INTO ls_blitems.  "#EC CI_NESTED
            ls_blitems-customer = gt_knb1-kunnr.MODIFY lt_blitems FROM ls_blitems.
          ENDLOOP.
          APPEND LINES OF lt_blitems TO lt_items.
          CLEAR : lt_blitems, ls_return, lv_accno.
          CLEAR: lv_ocount, lv_tcount.

        ENDLOOP.
      ENDLOOP.

    ELSE.

      SELECT * INTO CORRESPONDING FIELDS OF TABLE lt_kunnr FROM kna1 AS a1 "#EC CI_ALL_FIELDS_NEEDED
                                                        INNER JOIN zem_t017 AS b1
                                                                ON a1~kunnr EQ b1~accno
                                                             WHERE b1~cares EQ sy-uname
                                                               AND b1~btype EQ 'D'
                                                               AND a1~brsch IN lr_brsch
                                                               AND b1~bukrs EQ i_bukrs.  "#EC CI_NOORDER

      SORT lt_accno BY kunnr.
      LOOP AT lty_kunnr.  "#EC CI_NESTED


        IF lv_clvkn = 'X'.

          READ TABLE lt_accno INTO ls_accno WITH KEY kunnr = lty_kunnr-accno BINARY SEARCH.

          IF sy-subrc NE 0.

            CLEAR:lv_stcd2.
            SELECT SINGLE taxnumber2 FROM i_customer INTO @lv_stcd2 WHERE customer = @lty_kunnr-accno.

            IF sy-subrc EQ 0 AND lv_stcd2 IS NOT INITIAL.
              SELECT a1~kunnr
                     a1~stcd2
                     a1~stcd3
                     a1~sperr AS a1_sperr
                     a1~loevm AS a1_loevm
                     b1~sperr AS b1_sperr
                     b1~loevm AS b1_loevm   INTO CORRESPONDING FIELDS OF TABLE lt_ty_temp_kan1  FROM kna1  AS a1
                                                                                          INNER JOIN knb1 AS b1 ON b1~kunnr = a1~kunnr
                                                                                                             WHERE a1~stcd2 = lv_stcd2
                                                                                                                  AND brsch IN lr_brsch AND b1~bukrs EQ i_bukrs.  "#EC CI_NOORDER

            ENDIF.
          ENDIF.


        ELSE.

          SELECT a1~customer           AS kunnr,
         a1~taxnumber2        AS stcd2,
         a1~taxnumber3        AS stcd3,
         a1~postingisblocked  AS a1_sperr,
         a1~deletionindicator AS a1_loevm,
         "b1~postingisblocked  as b1_sperr,
         b1~deletionindicator AS b1_loevm
    FROM i_customer AS a1
    INNER JOIN i_customercompany AS b1
      ON b1~customer = a1~customer
    WHERE a1~customer = @lty_kunnr-accno
      AND a1~industry IN @lr_brsch
      AND b1~companycode EQ @i_bukrs
    INTO CORRESPONDING FIELDS OF TABLE @lt_ty_temp_kan1.  "#EC CI_NOORDER

        ENDIF.

        IF lv_loevm NE 'X'.
          DELETE lt_ty_temp_kan1 WHERE b1_loevm = 'X' OR a1_loevm = 'X'. "#EC CI_STDSEQ
        ENDIF.
        IF lt_ty_temp_kan1 IS INITIAL.
          e_warning = '4'.
        ENDIF.
        IF lv_sperr NE 'X'.
          DELETE lt_ty_temp_kan1 WHERE b1_sperr = 'X' OR a1_sperr = 'X'. "#EC CI_STDSEQ
        ENDIF.
        IF lt_ty_temp_kan1 IS INITIAL.
          e_warning = '3'.
        ENDIF.
*        if sy-subrc = 0.
        LOOP AT lt_ty_temp_kan1 INTO ls_ty_temp_kan1.  "#EC CI_NESTED

          ls_accno-kunnr = ls_ty_temp_kan1-kunnr.
          APPEND ls_accno TO lt_accno.




          IF i_itmcs EQ 'X'.

            CALL FUNCTION 'BAPI_AR_ACC_GETOPENITEMS'
              EXPORTING
                companycode = i_bukrs
                customer    = ls_ty_temp_kan1-kunnr
                keydate     = i_kdate
                noteditems  = ' '
              IMPORTING
                return      = ls_return
              TABLES
                lineitems   = lt_blitems.

            LOOP AT lt_t058 .  "#EC CI_NESTED
              CLEAR lt_blitems2[] .
              IF lt_t058-rfcdest IS INITIAL .
*                  call function 'BAPI_AR_ACC_GETOPENITEMS'
*                    exporting
*                      companycode = lt_t058-obukr
*                      customer    = ls_ty_temp_kan1-kunnr
*                      keydate     = i_kdate
*                      noteditems  = ' '
*                    importing
*                      return      = ls_return
*                    tables
*                      lineitems   = lt_blitems2.
              ELSE .
*                  call function 'ZBAPI_AR_ACC_GETOPENITEMS' destination lt_t058-rfcdest
*                    exporting
*                      companycode = lt_t058-obukr
*                      stcd2       = ls_ty_temp_kan1-stcd2
*                      keydate     = i_kdate
*                      noteditems  = ' '
*                    importing
*                      return      = ls_return
*                    tables
*                      lineitems   = lt_blitems2.
              ENDIF .

              APPEND LINES OF lt_blitems2 TO lt_blitems .
            ENDLOOP .

          ELSE.

            CALL FUNCTION 'BAPI_AR_ACC_GETSTATEMENT'
              EXPORTING
                companycode = i_bukrs
                customer    = ls_ty_temp_kan1-kunnr
                date_from   = i_kdat1
                date_to     = i_kdat2
                noteditems  = ' '
              IMPORTING
                return      = ls_return
              TABLES
                lineitems   = lt_blitems.


          ENDIF.


          IF i_alldoc EQ 'X' AND i_satitems  EQ 'X' AND i_detail EQ 'X'.

            SELECT lifnr UP TO 1 ROWS INTO lv_lifnr2 FROM kna1 WHERE kunnr = lv_accno .ENDSELECT.  "#EC CI_NOORDER
            CALL FUNCTION 'BAPI_AP_ACC_GETSTATEMENT'
              EXPORTING
                companycode = i_bukrs
                vendor      = lv_lifnr2
                date_from   = i_kdat1
                date_to     = i_kdat2
                noteditems  = ' '
              IMPORTING
                return      = ls_return
              TABLES
                lineitems   = llt_blitems.
          ENDIF.



          CLEAR: <fs_source> , <fs_target> .

          LOOP AT llt_blitems INTO lls_blitems.  "#EC CI_NESTED
            CLEAR ls_blitems.

            " Dinamik olarak tüm alanları kopyala
            DO.
              ASSIGN COMPONENT sy-index OF STRUCTURE lls_blitems TO <fs_source>.
              ASSIGN COMPONENT sy-index OF STRUCTURE ls_blitems TO <fs_target>.
              IF sy-subrc <> 0.
                EXIT.
              ENDIF.
              <fs_target> = <fs_source>.
            ENDDO.

            " Ek alanı manuel ekle
            ls_blitems-customer = ls_ty_temp_kan1-kunnr.

            APPEND ls_blitems TO lt_blitems.
          ENDLOOP.

          IF i_gsber IS NOT INITIAL .
            DELETE lt_blitems WHERE bus_area NE i_gsber  . "#EC CI_STDSEQ
          ENDIF .

          " Tüm Carileri ve Açık Kalemleri Seçtiyse 0'lı bakiyeler gelsin
          DESCRIBE TABLE lt_blitems LINES lv_tcount.
          LOOP AT lt_blitems INTO ls_blitems WHERE sp_gl_ind IS NOT INITIAL. ADD 1 TO lv_ocount. ENDLOOP. "#EC CI_STDSEQ
          CLEAR ls_blitems.


          IF lv_addzero = 't' AND  lt_blitems[] IS INITIAL.
            sifirbakiyekontrol i_bukrs '01' lv_lifnr2 lv_addzero_proc.
          ELSE.
            lv_addzero_proc = 'X'.
          ENDIF.




          IF ( lt_blitems[] IS INITIAL OR ( lv_tcount EQ lv_ocount ) ) AND i_itmcs EQ 'X' AND lv_addzero_proc = 'X'.. " and i_mstatus eq '01'.
            ls_blitems-comp_code    = i_bukrs.
            ls_blitems-customer     = ls_ty_temp_kan1-kunnr.
            ls_blitems-currency     = lv_upb_typ.
            ls_blitems-loc_currcy   = lv_upb_typ..
            ls_blitems-db_cr_ind    = 'S'.
            ls_blitems-lc_amount    = CONV #( 0 ).
            ls_blitems-amt_doccur   = CONV #( 0 ).
            APPEND ls_blitems TO lt_blitems. CLEAR ls_blitems.
          ENDIF.

          APPEND: ls_return TO lt_return.
          LOOP AT lt_blitems INTO ls_blitems.  "#EC CI_NESTED
            ls_blitems-customer = lty_kunnr-accno.MODIFY lt_blitems FROM ls_blitems.
          ENDLOOP.
          APPEND LINES OF lt_blitems TO lt_items.
          CLEAR: lt_blitems, ls_return, lv_accno ,lv_ocount, lv_tcount.

        ENDLOOP.
      ENDLOOP.

    ENDIF.

  ENDIF.



*  if lt_items[] is not initial .
*    perform user_exit_change_cust_items(zem_p000) tables lt_items    "#EC PF_NUM_ARG
*                                                  using  i_oitms i_detail.
*  endif .



  IF lv_addmove = 't' OR ( lv_addmounth IS NOT INITIAL AND lv_addmounth GT 0 AND lv_addmounth LE 12 ) OR lv_subitem = 'X' OR  lv_addyear = 't' ..

    IF lt_kunnr IS INITIAL.

      TYPES : BEGIN OF ty_tab ,
                accno TYPE zem_t003-accno,
              END OF ty_tab.

      DATA: lt_all_kunnr TYPE STANDARD TABLE OF ty_tab,
            ls_all_kunnr TYPE ty_tab.
      lt_items2 = lt_items.
      SORT lt_items2 BY customer.
      DELETE ADJACENT DUPLICATES FROM lt_items2 COMPARING customer.


      LOOP AT lt_items2 INTO ls_items.  "#EC CI_NESTED

        ls_all_kunnr-accno = ls_items-customer.
        APPEND ls_all_kunnr TO lt_all_kunnr.

      ENDLOOP.


    ELSE.

      LOOP AT lt_kunnr  INTO ls_kunnr.  "#EC CI_NESTED

        IF ls_kunnr-high IS INITIAL.

          ls_all_kunnr-accno = ls_kunnr-low.
          APPEND ls_all_kunnr TO lt_all_kunnr.

        ELSE.

          DATA : lv_max TYPE i,
                 lv_min TYPE i.

          lv_min = ls_kunnr-low.
          lv_max = ls_kunnr-high.


          DO.

            DATA lv_cust_num TYPE kna1-kunnr.
            lv_cust_num = lv_min.

            CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
              EXPORTING
                input  = lv_cust_num
              IMPORTING
                output = lv_cust_num.

            ls_all_kunnr-accno = lv_cust_num.
            APPEND ls_all_kunnr TO lt_all_kunnr.

            IF lv_min = lv_max.
              EXIT.
            ELSE.
              lv_min = lv_min + 1.
            ENDIF.
          ENDDO.

        ENDIF.


        ls_all_kunnr-accno = ls_kunnr-low.
        APPEND ls_all_kunnr TO lt_all_kunnr.

      ENDLOOP.

    ENDIF.
  ENDIF.



  IF lv_addparam = 'X'.

*lv_addmove cari işlem t = true
    DATA : lv_date0 TYPE dats,
           lv_date1 TYPE bapi3007-from_date,
           lv_date2 TYPE bapi3007-to_date.

    lv_date0 = i_kdate.
    IF i_kdat2 IS NOT INITIAL.
      lv_date0 = i_kdat2.
    ENDIF.


    IF lv_addmove = 't'  OR lv_addyear ='t'.

      CONCATENATE lv_date0+0(4) lv_date0+4(2) '01' INTO lv_date1.
      CONCATENATE lv_date0+0(4) lv_date0+4(2) '31' INTO lv_date2.

      LOOP AT lt_all_kunnr INTO ls_all_kunnr  .  "#EC CI_NESTED
        CLEAR: ls_items.
        IF lv_addyear IS NOT INITIAL.

          CONCATENATE lv_date0+0(4) lv_date0+4(2) lv_date0+6(2) INTO lv_date2.
          CONCATENATE lv_date0+0(4) '01'          '01'          INTO lv_date1.
          LOOP AT lt_items INTO ls_items WHERE  pstng_date  GE lv_date1 "#EC CI_STDSEQ
                                          AND   pstng_date  LE lv_date2
                                          AND   pstng_date  NE  '00000000'
                                          AND   customer    EQ ls_all_kunnr-accno .
            EXIT.
          ENDLOOP .
          CONCATENATE lv_date0+0(4) '01' '01' INTO lv_date1.
          CONCATENATE lv_date0+0(4) '12' '31' INTO lv_date2.
        ELSE.
          CONCATENATE lv_date0+0(4) lv_date0+4(2) '01' INTO lv_date1.
          CONCATENATE lv_date0+0(4) lv_date0+4(2) '31' INTO lv_date2.

          LOOP AT lt_items INTO ls_items  WHERE pstng_date  GE  lv_date1 "#EC CI_STDSEQ
                                          AND   pstng_date  LE  lv_date2
                                          AND   pstng_date  NE  '00000000'
                                          AND   customer    EQ  ls_all_kunnr-accno .
            EXIT.
          ENDLOOP .

        ENDIF.
        IF ls_items IS INITIAL.


          IF i_itmcs EQ 'X'.
            "açık kalemse bunu tüm kalemden arıyoruz.
            CALL FUNCTION 'BAPI_AR_ACC_GETSTATEMENT'
              EXPORTING
                companycode = i_bukrs
                customer    = ls_all_kunnr-accno
                date_from   = lv_date1
                date_to     = lv_date2
                noteditems  = ' '
              IMPORTING
                return      = ls_return
              TABLES
                lineitems   = lt_blitems.

            IF lt_blitems IS INITIAL.

              IF i_alldoc EQ 'X' AND i_satitems  EQ 'X' AND i_detail EQ 'X'.


                CLEAR:lv_lifnr2.
                SELECT lifnr  UP TO 1 ROWS INTO lv_lifnr2   FROM kna1 WHERE kunnr = ls_ty_temp_kan1-kunnr.ENDSELECT.  "#EC CI_NOORDER
                IF  lv_lifnr2 IS INITIAL.
                  DELETE lt_items WHERE customer EQ ls_all_kunnr-accno . "#EC CI_STDSEQ
                ELSE.

                  CALL FUNCTION 'BAPI_AP_ACC_GETSTATEMENT'
                    EXPORTING
                      companycode = i_bukrs
                      vendor      = lv_lifnr2
                      date_from   = lv_date1
                      date_to     = lv_date2
                      noteditems  = ' '
                    IMPORTING
                      return      = ls_return
                    TABLES
                      lineitems   = llt_blitems.
                  IF lt_blitems IS INITIAL.
                    DELETE lt_items WHERE customer EQ ls_all_kunnr-accno . "#EC CI_STDSEQ
                  ENDIF.
                ENDIF.
              ELSE.
                DELETE lt_items WHERE customer EQ ls_all_kunnr-accno . "#EC CI_STDSEQ
              ENDIF.

            ENDIF.
          ELSE.
            DELETE lt_items WHERE customer EQ ls_all_kunnr-accno . "#EC CI_STDSEQ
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





    IF lv_addmounth IS NOT INITIAL AND lv_addmounth LT 0 AND lv_addmounth LE 12 .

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


      RANGES: lv_rangeacust FOR   bapi3007_2-customer.
      RANGES: lr_budat      FOR   zem_t003-budat.
      DATA : lv_budat2 TYPE  zem_t003-budat,
             lv_status TYPE  c.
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

      CHECK lt_all_kunnr IS NOT INITIAL.
      SELECT accno FROM zem_t003  INTO TABLE lt_t003_accno "#EC CI_FAE_NO_LINES_OK
                      FOR ALL ENTRIES IN lt_all_kunnr
                                            WHERE  budat  IN  lr_budat
                                               AND mtype  EQ  lv_mtype
                                               AND accno  EQ  lt_all_kunnr-accno." group by accno.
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

      DELETE lt_items WHERE customer NOT IN lv_rangeacust. "#EC CI_STDSEQ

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

      "Ödk aralığı girilmiş ve ödk seçeneği seçilmiş
      IF lv_umscn LT 0.

        LOOP AT i_umskz INTO ls_umskz.  "#EC CI_NESTED

          MOVE-CORRESPONDING ls_umskz TO lr_umskz.
          TRANSLATE lr_umskz-option TO UPPER CASE.
          TRANSLATE lr_umskz-sign   TO UPPER CASE.
          APPEND lr_umskz.

        ENDLOOP.

        "Ödk Aralığı Dahil ve ödk seçeneği seçilmişse

        IF i_umscs EQ 'X'.

          LOOP AT lt_items INTO ls_items WHERE sp_gl_ind IN lr_umskz OR sp_gl_ind IS INITIAL. "#EC CI_STDSEQ

            MOVE : ls_items-customer    TO ls_acc-accno,
                   ls_items-amt_doccur  TO ls_acc-netwr,
                   ls_items-lc_amount   TO ls_acc-nettr,
                   ls_items-currency    TO ls_acc-waers,
                   1                    TO ls_acc-invcn.

            IF  i_netbk IS NOT INITIAL.

              MOVE : ls_items-sp_gl_ind  TO  ls_acc-odk ,
                     '1'                 TO ls_acc-ctype.
            ENDIF.

            IF ls_items-db_cr_ind EQ 'H'.
              ls_acc-netwr = ls_acc-netwr * -1.
              ls_acc-nettr = ls_acc-nettr * -1.
            ENDIF.

            COLLECT ls_acc INTO t_kdacc.

          ENDLOOP.

          "Ödk Aralığı Dahil değil ve Ödk seçeneği seçilmişse
        ELSEIF i_umscs NE 'X'.

          LOOP AT lt_items INTO ls_items WHERE sp_gl_ind NOT IN lr_umskz OR sp_gl_ind IS INITIAL. "#EC CI_STDSEQ

            MOVE : ls_items-customer    TO ls_acc-accno,
                   ls_items-amt_doccur  TO ls_acc-netwr,
                   ls_items-lc_amount   TO ls_acc-nettr,
                   ls_items-currency    TO ls_acc-waers,
                   1                    TO ls_acc-invcn.

            IF  i_netbk IS NOT INITIAL.
              MOVE : ls_items-sp_gl_ind   TO ls_acc-odk ,
                     '1'                  TO ls_acc-ctype.
            ENDIF.

            IF ls_items-db_cr_ind EQ 'H'.
              ls_acc-netwr = ls_acc-netwr * -1.
              ls_acc-nettr = ls_acc-nettr * -1.
            ENDIF.

            COLLECT ls_acc INTO t_kdacc.

          ENDLOOP.

        ENDIF.

        "Ödk Aralığı Girilmemiş ve Ödk seçeneği seçilmişse
      ELSEIF lv_umscn EQ 0.

        "Ödk Aralığı Dahil ve Ödk seçeneği seçilmişse
        IF i_umscs EQ 'X'.

          LOOP AT lt_items INTO ls_items.  "#EC CI_NESTED

            MOVE : ls_items-customer   TO ls_acc-accno,
                   ls_items-amt_doccur TO ls_acc-netwr,
                   ls_items-lc_amount  TO ls_acc-nettr,
                   ls_items-currency   TO ls_acc-waers,
                   1                    TO ls_acc-invcn.
            IF  i_netbk IS NOT INITIAL.

              MOVE :    ls_items-sp_gl_ind   TO  ls_acc-odk ,
                       '1'                   TO ls_acc-ctype.
            ENDIF.


            IF ls_items-db_cr_ind EQ 'H'.
              ls_acc-netwr = ls_acc-netwr * -1.
              ls_acc-nettr = ls_acc-nettr * -1.
            ENDIF.

            COLLECT ls_acc INTO t_kdacc.

          ENDLOOP.

          "Ödk Aralığı Dahil Değil ve Ödk seçeneği seçilmişse
        ELSEIF i_umscs NE 'X'.

          LOOP AT lt_items INTO ls_items WHERE sp_gl_ind IS INITIAL. "#EC CI_STDSEQ

            MOVE : ls_items-customer   TO ls_acc-accno,
                   ls_items-amt_doccur TO ls_acc-netwr,
                   ls_items-lc_amount  TO ls_acc-nettr,
                   ls_items-currency   TO ls_acc-waers,
                   1                    TO ls_acc-invcn.

            IF  i_netbk IS NOT INITIAL.

              MOVE :    ls_items-sp_gl_ind   TO  ls_acc-odk ,
                       '1'                   TO ls_acc-ctype.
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

        MOVE : ls_items-customer    TO ls_acc-accno,
               ls_items-amt_doccur  TO ls_acc-netwr,
               ls_items-lc_amount   TO ls_acc-nettr,
               ls_items-currency    TO ls_acc-waers,
               1                    TO ls_acc-invcn..

        IF  i_netbk IS NOT INITIAL.

          MOVE :    ls_items-sp_gl_ind   TO  ls_acc-odk ,
                   '1'                   TO ls_acc-ctype.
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

    " Eğer Şirket kodları ty_tablosunda çek alanı
    DATA lv_mandt TYPE mandt.
    SELECT SINGLE mandt FROM zem_t005 INTO lv_mandt WHERE bukrs EQ i_bukrs AND chemn EQ 'X'. "#EC WRITE_OK

    IF sy-subrc EQ 0.

      DATA: lv_begda TYPE begda,
            lv_endda TYPE endda,
            lv_kunnr TYPE kunnr.

      IF i_kdate IS INITIAL.

        MOVE: i_kdat1 TO lv_begda,
              i_kdat2 TO lv_endda.

      ELSEIF i_kdate IS NOT INITIAL.

        MOVE: i_kdate TO lv_begda.

      ENDIF.

      LOOP AT t_kdacc INTO ls_acc.  "#EC CI_NESTED

        MOVE ls_acc-accno TO lv_kunnr.

        IF lv_endda IS NOT INITIAL.

          CALL FUNCTION 'ZEM_F001_38'
            EXPORTING
              i_bukrs  = i_bukrs
              i_kunnr  = lv_kunnr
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
              i_kunnr  = lv_kunnr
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

    SELECT SINGLE valtt FROM zem_t005 INTO zem_t005 WHERE bukrs EQ i_bukrs .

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

    DATA lv_formn TYPE zem_t003-formn .

    IF lv_carialacak = 'X'.
      LOOP AT t_kdacc INTO ls_acc WHERE  netwr LT 0 .    "#EC CI_STDSEQ
        DELETE t_kdacc WHERE accno = ls_acc-accno.       "#EC CI_STDSEQ
      ENDLOOP.
    ENDIF.



    IF i_bpidvkn IS NOT INITIAL.

*      select kunnr stcd2 from kna1 into corresponding fields of table lt_kunnrbuf where stcd2 in i_bpidvkn.

      SELECT t015~accno  t015~email FROM zem_t015 AS t015
             INNER JOIN i_customer AS a1 ON t015~accno EQ a1~customer  INTO TABLE lt_t015_bpid
              WHERE t015~bukrs EQ i_bukrs
                AND t015~btype IN ('B','D','K')
                AND a1~taxnumber2   IN i_bpidvkn
                AND t015~pafkt IN lr_pafkt.  "#EC CI_NOORDER

    ENDIF.


    TYPES : BEGIN OF ty_kna1_acc,
              kunnr TYPE kna1-kunnr,
              name1 TYPE kna1-name1,
              land1 TYPE kna1-land1,
              stcd2 TYPE kna1-stcd2,
              stcd1 TYPE kna1-stcd1,
              telf1 TYPE kna1-telf1,
              telfx TYPE kna1-telfx,
            END OF ty_kna1_acc.

    DATA ls_kna1_acc TYPE ty_kna1_acc.

    LOOP AT t_kdacc INTO ls_acc.  "#EC CI_NESTED

      CLEAR:lv_formn,lv_seqno,zem_t003,ls_kna1_acc.
      SELECT SINGLE * FROM kna1 INTO CORRESPONDING FIELDS OF ls_kna1_acc WHERE kunnr EQ ls_acc-accno "#EC CI_ALL_FIELDS_NEEDED
                                                                           AND brsch IN lr_brsch.


      MOVE ls_kna1_acc-land1 TO ls_acc-land1.
      MOVE ls_kna1_acc-name1 TO ls_acc-accnm.
      MOVE ls_kna1_acc-stcd2 TO ls_acc-stcd2.
      MOVE ls_kna1_acc-stcd1 TO ls_acc-stcd1.
      MOVE ls_kna1_acc-telf1 TO ls_acc-telno.
      MOVE ls_kna1_acc-telfx TO ls_acc-faxno.

*      select single * from kna1 into corresponding fields of ltys_kunnr where kunnr eq ls_acc-accno
*                                                                        and brsch in lr_brsch.

      PERFORM user_exit_account_name(zem_p000) USING 'D' ls_acc-accno CHANGING ls_acc-accnm . "#EC PF_NUM_ARG


*
*      select single stcd1 telf1 telfx into (ls_acc-stcd1,ls_acc-telno,ls_acc-faxno) from kna1 where kunnr eq ls_acc-accno and brsch in lr_brsch.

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
                                                   AND bpidv EQ 'X'
                                                   AND mtype EQ lv_mtype
                                                   AND budat EQ lv_budat ORDER BY PRIMARY KEY.
            ENDSELECT.
          ENDIF.
        ENDIF.
      ELSE.

        SELECT  MAX( formn ) FROM zem_t003 INTO lv_formn WHERE  accno EQ ls_acc-accno
                                                                AND   bukrs EQ i_bukrs
                                                                AND   mtype EQ lv_mtype
                                                                AND   budat EQ lv_budat.

        IF lv_formn IS NOT INITIAL.
          ls_acc-formn = lv_formn.
          SELECT  MAX( seqno ) FROM zem_t003 INTO lv_seqno  WHERE accno EQ ls_acc-accno
                                                                  AND   formn EQ lv_formn
                                                                  AND   bukrs EQ i_bukrs
                                                                  AND   mtype EQ lv_mtype
                                                                  AND   budat EQ lv_budat.
          IF lv_seqno IS NOT INITIAL.
            ls_acc-seqno = lv_seqno.
            SELECT mstat FROM zem_t003 INTO CORRESPONDING FIELDS OF zem_t003 UP TO 1 ROWS  WHERE accno EQ ls_acc-accno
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
            LOOP AT lt_kunnrbuf WHERE stcd2 = ls_acc-stcd2. "#EC CI_STDSEQ
              CLEAR ls_t015_bpid.
              READ TABLE lt_t015_bpid INTO ls_t015_bpid WITH KEY accno = lt_kunnrbuf-kunnr BINARY SEARCH.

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
            DATA lv_parnr4 TYPE zem_t015.
            DATA lv_parnr2 TYPE zem_t015.
            SELECT parnr FROM zem_t015 INTO lv_parnr2 UP TO 1 ROWS WHERE accno EQ ls_acc-accno "#EC CI_ALL_FIELDS_NEEDED
                                      AND btype IN ('B','D','K')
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
          CLEAR lv_parnr2.
          SELECT parnr FROM zem_t015 INTO lv_parnr2 UP TO 1 ROWS WHERE accno EQ ls_acc-accno
                                    AND ( btype EQ 'D'  OR  btype EQ 'A' )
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


      MODIFY t_kdacc FROM ls_acc.
      CLEAR: ls_acc,  zem_t003.

    ENDLOOP.

* No display ..
    SELECT mandt
bukrs
stcd2
accno
mtype FROM zem_t018 INTO TABLE lt_t018 WHERE bukrs EQ i_bukrs AND   mtype EQ lv_mtype .  "#EC CI_NOORDER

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

    "perform user_exit_update_cust_data(zem_p000) tables t_items t_kdacc t_toplam using 'D' i_bukrs i_kdate .  "#EC PF_NUM_ARG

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


    SORT t_kdacc BY accno odk  .
    CHECK i_mstat IS NOT INITIAL .

    CASE i_mstat .
      WHEN '9'.
        DELETE t_kdacc WHERE statu NE i_mstat AND   statu NE '4' . "#EC CI_STDSEQ
      WHEN '1'.
        DELETE t_kdacc WHERE statu NE i_mstat AND   statu NE '7' . "#EC CI_STDSEQ
      WHEN OTHERS.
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
      APPEND LINES OF lt_items TO t_items.

    ENDIF.

  ENDIF.

  lv_parnr4 = lv_parn