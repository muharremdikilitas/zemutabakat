FUNCTION zem_f001_30.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(I_KUNNR) TYPE  LIFNR OPTIONAL
*"     VALUE(I_UMSKZ) TYPE  ZEM_TT016 OPTIONAL
*"     VALUE(I_DATEFROM) LIKE  BAPI3007-FROM_DATE OPTIONAL
*"     VALUE(I_DATETO) LIKE  BAPI3007-TO_DATE OPTIONAL
*"     VALUE(I_WAERS) TYPE  WAERS OPTIONAL
*"     VALUE(I_UMSCS) TYPE  XFELD OPTIONAL
*"     VALUE(I_EXTRX) TYPE  XFELD OPTIONAL
*"     VALUE(I_SITMS) TYPE  ZEM_DE_040 OPTIONAL
*"     VALUE(I_OITMS) TYPE  ZEM_DE_041 OPTIONAL
*"     VALUE(I_SATITEMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_GSBER) TYPE  GSBER OPTIONAL
*"     VALUE(I_ASSIN) TYPE  DZUONR OPTIONAL
*"     VALUE(I_FORMN) TYPE  ZEM_DE_001 OPTIONAL
*"     VALUE(I_SEQNO) TYPE  SEQNO OPTIONAL
*"     VALUE(T_FIELDS) TYPE  TIHTTPNVP OPTIONAL
*"     VALUE(I_LANG) TYPE  CHAR1 OPTIONAL
*"     VALUE(I_TOPLAM) TYPE  CHAR1 OPTIONAL
*"  EXPORTING
*"     VALUE(T_ITEMS) TYPE  ZEM_TT025
*"     VALUE(E_DETAIL) TYPE  ZEM_S027
*"     VALUE(E_KEYBL_CUS) TYPE  ZEM_TT047
*"----------------------------------------------------------------------

  DATA : lls_bitems          TYPE bapi3007_2,
         lls_bitems2         TYPE bapi3007_2,
         lt_bitems           TYPE TABLE OF bapi3007_2,
         lt_bitems_tmp_main  TYPE TABLE OF bapi3007_2,
         lt_satitms_main     TYPE TABLE OF bapi3008_2,
         ls_satitms          TYPE bapi3008_2,
         ls_keyblnc          TYPE bapi3007_3,
         lt_keyblnc          TYPE TABLE OF bapi3007_3,
         lt_keyblnc_tmp_main TYPE TABLE OF bapi3007_3,
         " ls_keyblnc_tmp      type bapi3007_3,
         lt_satkbln_main     TYPE TABLE OF bapi3008_3,
         "         ls_satkbln          type bapi3008_3,
         ls_rtitems          TYPE zem_s026,
         ls_umskz            TYPE zem_s016,
         lv_umscn            TYPE i,
         ls_titems           TYPE zem_s026,
         lv_tabix            TYPE sy-tabix,
         lv_kunnr            TYPE kunnr,
         lv_lpix             TYPE sy-tabix,
         "         lv_lifnr            type lifnr,
         lv_tcode            TYPE bkpf-tcode,
         ls_fields           TYPE ihttpnvp,
         lv_subitem          TYPE c,
         lv_vkncol           TYPE c,
         lv_cancellation     TYPE c,
         lv_tcknvkn          TYPE char11,
         lv_tplmx            TYPE zem_t005-tplmx,
         lt_kunnr            TYPE zem_tt001,
         ls_kunnr            TYPE zem_s001,
         lv_datefrom         TYPE bapi3007-from_date,
         lv_now              TYPE d,
         lt_t023             TYPE TABLE OF zem_t023,
         ls_t023             TYPE zem_t023,
         lt_umskz            TYPE STANDARD TABLE OF zem_t024,
         lt_t074t            TYPE STANDARD TABLE OF t074t,
         lv_belnr            TYPE belnr_d,


         BEGIN OF lt_paytab OCCURS 0 ,
           bukrs TYPE bukrs,
           belnr TYPE belnr_d,
           gjahr TYPE gjahr,
           buzei TYPE buzei,
           vadat TYPE datum,
         END OF lt_paytab,

         BEGIN OF lt_kna1 OCCURS 0 ,
           kunnr TYPE kna1-kunnr,
         END OF lt_kna1 ,

         BEGIN OF lt_lfa1 OCCURS 0 ,
           lifnr TYPE lfa1-lifnr,
         END OF lt_lfa1 ,

         " ls_t005  type zem_t005,

         lt_t049  TYPE STANDARD TABLE OF zem_t049,
         ls_t049  TYPE zem_t049,
         lt_t003  TYPE t003t OCCURS 0 WITH HEADER LINE,
         lt_t003k TYPE tfk003t OCCURS 0 WITH HEADER LINE.


  " select single * into ls_t005 from zem_t005 where bukrs eq i_bukrs. "#EC CI_ALL_FIELDS_NEEDED
  SELECT mandt
bukrs
btype
blart  INTO TABLE  lt_t049 FROM zem_t049 WHERE bukrs EQ i_bukrs AND btype = 'D'. "#EC CI_ALL_FIELDS_NEEDED


  RANGES: lr_umskz FOR bseg-umskz     ,
          lr_waers FOR bkpf-waers     ,
          lr_t023  FOR zem_t023-blart .  "#EC CI_NOORDER



  FIELD-SYMBOLS: <ls_umskz1> LIKE LINE OF lt_umskz,
                 <ls_t074t1> LIKE LINE OF lt_t074t,
                 <ls_umskz2> LIKE LINE OF lt_umskz,
                 <ls_t074t2> LIKE LINE OF lt_t074t,
                 <ls_umskz3> LIKE LINE OF lt_umskz,
                 <ls_t074t3> LIKE LINE OF lt_t074t,
                 <ls_umskz4> LIKE LINE OF lt_umskz,
                 <ls_t074t4> LIKE LINE OF lt_t074t,
                 <ls_umskz5> LIKE LINE OF lt_umskz,
                 <ls_t074t5> LIKE LINE OF lt_t074t.


  DATA: ls_temp TYPE string,
        ls_leng TYPE i.

  IF lv_subitem = abap_true.
  ENDIF.

  "data lv_mandt type mandt.
  CLEAR: ls_fields.

  SORT t_fields BY name.
  READ TABLE t_fields INTO ls_fields WITH KEY  name = 'subitem' BINARY SEARCH.
  IF  ls_fields-value IS NOT INITIAL.
    lv_subitem = 'X'.
  ELSEIF i_formn IS NOT INITIAL AND i_seqno IS NOT INITIAL .

*    select  mandt from zem_t003 UP TO 1 ROWS into lv_mandt   "#EC WRITE_OK
*      where formn eq i_formn
*      and   seqno eq i_seqno
*      and   ctype eq '3'
*      ORDER BY PRIMARY KEY.
*      ENDSELECT.

    IF sy-subrc EQ 0 . lv_subitem = 'X'. ENDIF .
  ENDIF.

*ters kayıt tiki
  CLEAR: ls_fields.
  READ TABLE t_fields INTO ls_fields WITH KEY  name = 'ters' BINARY SEARCH.
  IF  ls_fields-value IS NOT INITIAL.
    lv_cancellation = 'X'.
  ENDIF.

*tckn vkn
  CLEAR: ls_fields.
  READ TABLE t_fields INTO ls_fields WITH KEY  name = 'tcknvkn' BINARY SEARCH.
  IF  ls_fields-value IS NOT INITIAL.
    lv_tcknvkn = ls_fields-value.
  ENDIF.

*ortak vkn tiki
  CLEAR: ls_fields.
  READ TABLE t_fields INTO ls_fields WITH KEY  name = 'vkncol' BINARY SEARCH.
  IF  ls_fields-value IS NOT INITIAL.
    lv_vkncol = 'X'.
  ENDIF.

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = i_kunnr
    IMPORTING
      output = lv_kunnr.

  SELECT  * FROM kna1                         "#EC CI_ALL_FIELDS_NEEDED
                  INTO CORRESPONDING FIELDS OF e_detail  UP TO 1 ROWS
                  WHERE kunnr EQ lv_kunnr..  "#EC CI_NOORDER
  ENDSELECT.


  IF lv_kunnr IS NOT INITIAL.

SELECT SINGLE Customer   AS kunnr,
              CustomerName AS name1,
              Country      AS land1
  FROM I_Customer
  WHERE Customer = @lv_kunnr
  INTO @e_detail.

  ELSE.


SELECT SINGLE Customer   AS kunnr,
              CustomerName AS name1,
              Country      AS land1
      FROM I_Customer
      WHERE TaxNumber2 = @lv_tcknvkn
      INTO CORRESPONDING FIELDS OF @e_detail.

  ENDIF.

  SELECT * FROM kna1 INTO CORRESPONDING FIELDS OF TABLE lt_kna1 WHERE kunnr EQ lv_kunnr . "#EC CI_ALL_FIELDS_NEEDED

  IF lv_tcknvkn IS NOT INITIAL . " VKN girilmişse ..
    SELECT * FROM kna1 INTO CORRESPONDING FIELDS OF TABLE lt_kna1 WHERE stcd2 EQ lv_tcknvkn . "#EC CI_ALL_FIELDS_NEEDED
    IF i_satitems EQ 'X'. " VKN de satıcı kalemleride istenmişse ..
      SELECT * FROM lfa1 INTO CORRESPONDING FIELDS OF TABLE lt_lfa1 WHERE stcd2 EQ lv_tcknvkn . "#EC CI_ALL_FIELDS_NEEDED
    ENDIF .  "#EC CI_NOORDER
  ENDIF .

  IF lv_vkncol EQ 'X' . " Ortak VKN girilmişse ..
    SELECT  stcd2 FROM kna1 INTO lv_tcknvkn  UP TO 1 ROWS  WHERE kunnr EQ lv_kunnr .ENDSELECT.  "#EC CI_NOORDER

    SELECT * FROM kna1 INTO CORRESPONDING FIELDS OF TABLE lt_kna1 WHERE stcd2 EQ lv_tcknvkn . "#EC CI_ALL_FIELDS_NEEDED
    IF i_satitems EQ 'X'. " VKN de satıcı kalemleride istenmişse ..
      SELECT * FROM lfa1 INTO CORRESPONDING FIELDS OF TABLE lt_lfa1 WHERE stcd2 EQ lv_tcknvkn . "#EC CI_ALL_FIELDS_NEEDED
    ENDIF .  "#EC CI_NOORDER
  ENDIF .

  IF lt_kunnr IS NOT INITIAL.
  ENDIF.



  IF lv_tcknvkn IS INITIAL AND lv_vkncol NE 'X' . " VKN'siz süreç ..
    lt_kna1-kunnr = lv_kunnr .

    ls_kunnr-low = lv_kunnr.
    ls_kunnr-sign = 'I'.
    ls_kunnr-option = 'EQ'.

    APPEND ls_kunnr TO lt_kunnr.


    IF i_satitems EQ 'X'.
      SELECT lifnr FROM kna1 INTO CORRESPONDING FIELDS OF TABLE lt_lfa1 WHERE kunnr EQ lv_kunnr .  "#EC CI_NOORDER
    ENDIF .
  ENDIF .


  SELECT mandt
btype
umskz
spras
umtxt
 FROM zem_t024 INTO TABLE lt_umskz.  "#EC CI_NOORDER
  SELECT * FROM t074t    INTO TABLE lt_t074t WHERE koart EQ 'D' AND spras EQ 'T' ORDER BY PRIMARY KEY. "#EC CI_ALL_FIELDS_NEEDED


  IF i_waers IS NOT INITIAL.
    MOVE 'I'  TO lr_waers-sign.
    MOVE 'EQ' TO lr_waers-option.
    MOVE i_waers TO lr_waers-low.
    APPEND lr_waers.
  ENDIF.


  MOVE i_datefrom TO lv_now.
  lv_now = lv_now - 1.
  MOVE lv_now TO lv_datefrom.

  SELECT * FROM t003t INTO TABLE lt_t003 WHERE spras EQ e_detail-spras    ORDER BY PRIMARY KEY. "#EC CI_ALL_FIELDS_NEEDED
  SELECT * FROM tfk003t INTO TABLE lt_t003k WHERE spras EQ e_detail-spras ORDER BY PRIMARY KEY . "#EC CI_ALL_FIELDS_NEEDED


  IF i_extrx EQ 'X'. " Devir bakiyesi ..

    LOOP AT lt_kna1 .  "#EC CI_NESTED




      CALL FUNCTION 'BAPI_AR_ACC_GETKEYDATEBALANCE' "#EC CI_USAGE_OK[2628704]
        EXPORTING
          companycode  = i_bukrs
          customer     = lt_kna1-kunnr
          keydate      = lv_datefrom
          balancespgli = 'X'
        TABLES
          keybalance   = lt_keyblnc_tmp_main.



      APPEND LINES OF lt_keyblnc_tmp_main TO lt_keyblnc .
      CLEAR lt_keyblnc_tmp_main[] .

    ENDLOOP .

    "Eğer Satıcı Kalemleri Seçildiye ve Devir bakiyesi hesaplanıyorsa satıcıdan da devreden bakiye üstüne eklenir.
    IF i_satitems EQ 'X'.

      LOOP AT lt_lfa1 .  "#EC CI_NESTED


        CALL FUNCTION 'BAPI_AP_ACC_GETKEYDATEBALANCE' "#EC CI_USAGE_OK[2628704]
          EXPORTING
            companycode  = i_bukrs
            vendor       = lt_lfa1-lifnr
            keydate      = lv_datefrom
            balancespgli = 'X'
          TABLES
            keybalance   = lt_satkbln_main.

        APPEND LINES OF lt_satkbln_main TO lt_keyblnc. CLEAR lt_satkbln_main[].

      ENDLOOP .

    ENDIF.

*    data lv_subitem type char1.

    "perform user_exit_transfer_balance(zem_p000)
    .

  ENDIF.

  LOOP AT lt_kna1.  "#EC CI_NESTED


    CALL FUNCTION 'BAPI_AR_ACC_GETSTATEMENT'  "#EC CI_USAGE_OK[2628704]
      EXPORTING
        companycode = i_bukrs
        customer    = lt_kna1-kunnr
        date_from   = i_datefrom
        date_to     = i_dateto
      TABLES
        lineitems   = lt_bitems_tmp_main.



    APPEND LINES OF lt_bitems_tmp_main TO lt_bitems .
    CLEAR lt_bitems_tmp_main[] .

  ENDLOOP .

  IF i_satitems EQ 'X'.

    LOOP AT lt_lfa1 .  "#EC CI_NESTED


      CALL FUNCTION 'BAPI_AP_ACC_GETSTATEMENT' "#EC CI_USAGE_OK[2628704]
        EXPORTING
          companycode = i_bukrs
          vendor      = lt_lfa1-lifnr
          date_from   = i_datefrom
          date_to     = i_dateto
        TABLES
          lineitems   = lt_satitms_main.


      FIELD-SYMBOLS:
        <fs_source> TYPE any,
        <fs_target> TYPE any.

      LOOP AT lt_satitms_main INTO ls_satitms.  "#EC CI_NESTED
        CLEAR lls_bitems.

        " Dinamik olarak tüm alanları kopyala
        DO.
          ASSIGN COMPONENT sy-index OF STRUCTURE ls_satitms TO <fs_source>.
          ASSIGN COMPONENT sy-index OF STRUCTURE lls_bitems TO <fs_target>.
          IF sy-subrc <> 0.
            EXIT.
          ENDIF.
          <fs_target> = <fs_source>.
        ENDDO.

        " Kopyalanan satırı tabloya ekle
        APPEND lls_bitems TO lt_bitems.
      ENDLOOP.

      CLEAR lt_satitms_main[].

    ENDLOOP .

  ENDIF.







  "----------------------------------------------------------------------------"
  "-------------------listeyi çıkarma     -------------------------------------"
  "----------------------------------------------------------------------------"


*- iş alanılı belgeleri siliyorum başlangıc..
  IF i_gsber IS NOT INITIAL .
    DELETE lt_bitems WHERE bus_area NE i_gsber .         "#EC CI_STDSEQ
  ENDIF .
*- iş alanlı belgeleri siliyorum bitis..

*harİç belgelerİ siliyorum baslangıc
  LOOP AT lt_t049 INTO ls_t049.  "#EC CI_NESTED
    DELETE lt_bitems WHERE doc_type = ls_t049-blart.     "#EC CI_STDSEQ
  ENDLOOP.
*harİç belgelerİ siliyorum bitis


  "ters kayıtlı belgeleri siliyorum
  IF lv_cancellation NE 'X' .
    DATA lls_bitems_rev LIKE lls_bitems .
    IF lls_bitems_rev IS NOT INITIAL.
    ENDIF.
    LOOP AT lt_bitems INTO lls_bitems WHERE reversal_doc IS NOT INITIAL . "#EC CI_STDSEQ
      LOOP AT lt_bitems INTO lls_bitems_rev WHERE doc_no EQ lls_bitems-reversal_doc AND fisc_year = lls_bitems-fisc_year. "#EC CI_STDSEQ
        DELETE lt_bitems . EXIT .
      ENDLOOP .
      IF sy-subrc EQ 0 . DELETE lt_bitems . ENDIF .
    ENDLOOP .
  ENDIF .
  "ters kayıtlı belgeleri siliyorum

  "----------------------------------------------------------------------------"
  "-------------------listeyi çıkarma     -------------------------------------"
  "----------------------------------------------------------------------------"






  "perform user_exit_customer_extre_data(zem_p000) .







  SELECT * FROM zem_t004                      "#EC CI_ALL_FIELDS_NEEDED
     INTO gs_t004 UP TO 1 ROWS.                         "#EC CI_NOORDER
  ENDSELECT.
  TYPES : BEGIN OF ty_tzbseg,
            kunnr TYPE kunnr,
            belnr TYPE belnr_d,
            gjahr TYPE gjahr,
            umskz TYPE umskz,
            hkont TYPE hkont,
            zterm TYPE dzterm,
            koart TYPE koart,
            dmbe2 TYPE dmbe2,
          END OF ty_tzbseg.

  DATA : lt_tzbseg TYPE STANDARD TABLE OF ty_tzbseg,
         ls_tzbseg TYPE ty_tzbseg,
         lv_del    TYPE char1.

  DATA : BEGIN OF lt_c OCCURS 0 ,
           waers TYPE waers,
           wrbtr TYPE wrbtr,
           lwaer TYPE waers,
           dmbtr TYPE dmbtr,
         END OF lt_c .

  DESCRIBE TABLE i_umskz LINES lv_umscn.

  SORT lt_bitems BY pstng_date ASCENDING.
  TYPES : BEGIN OF ty_beleg,
            bukrs TYPE bukrs,
            belnr TYPE belnr_d,
            gjahr TYPE gjahr,
            tcode TYPE tcode,
            bktxt TYPE bktxt,
            kursf TYPE kursf,
          END OF ty_beleg.

  DATA : lt_beleg TYPE SORTED TABLE OF ty_beleg WITH UNIQUE KEY bukrs belnr gjahr bktxt .

  FIELD-SYMBOLS : <ls_bseg> TYPE ty_beleg.







  "----------------------------------------------------------------------------"
  "-------------------listeyi denkleştirme-------------------------------------"
  "----------------------------------------------------------------------------"


  LOOP AT lt_bitems INTO lls_bitems .  "#EC CI_NESTED

    IF gs_t004-clear NE 'X' AND lls_bitems-comp_code NE 'TR10' .

      READ TABLE lt_beleg ASSIGNING <ls_bseg> WITH KEY bukrs = lls_bitems-comp_code
                                                       belnr = lls_bitems-doc_no
                                                       gjahr = lls_bitems-fisc_year.

      IF sy-subrc = 0.
        lv_tcode = <ls_bseg>-tcode.
      ELSE.
        CONTINUE.
      ENDIF.

      CASE lv_tcode .
        WHEN 'FB1D' OR 'FB1S'.
          IF lls_bitems-clr_doc_no IS NOT INITIAL .
            IF lls_bitems-currency NE 'TRY' .

              IF lls_bitems-db_cr_ind EQ 'H' .
                lls_bitems-lc_amount  = lls_bitems-lc_amount  * -1 .
                lls_bitems-amt_doccur = lls_bitems-amt_doccur * -1 .
              ENDIF .

              MOVE : lls_bitems-currency   TO lt_c-waers ,
                     lls_bitems-loc_currcy TO lt_c-lwaer ,
                     lls_bitems-lc_amount  TO lt_c-dmbtr , "#EC CI_FLDEXT_OK[2610650]
                     lls_bitems-amt_doccur TO lt_c-wrbtr . "#EC CI_FLDEXT_OK[2610650]
              COLLECT lt_c .
              CLEAR lt_c .

              DELETE lt_bitems .
              IF sy-subrc = '0'.
                lv_del = 'X'.
              ENDIF.

            ELSE .
              DELETE lt_bitems .
              IF sy-subrc = '0'.
                lv_del = 'X'.
              ENDIF.
            ENDIF .
          ENDIF .
      ENDCASE .

    ENDIF .

    IF  lv_del NE 'X'.
      MOVE : lls_bitems-comp_code TO lt_paytab-bukrs ,
             lls_bitems-doc_no    TO lt_paytab-belnr ,
             lls_bitems-fisc_year TO lt_paytab-gjahr .

      lt_paytab-vadat = lls_bitems-bline_date + lls_bitems-dsct_days1 .

      APPEND lt_paytab .

    ENDIF.


  ENDLOOP.


  DATA lt_items_belnr TYPE RANGE OF zem_s026-belnr.

  DATA ls_items_belnr  LIKE LINE OF lt_items_belnr.

  DATA: lt_items_belnr_buffer TYPE RANGE OF zem_s026-belnr,
        ls_items              TYPE zem_s026,
        lt_items_fisc_year    TYPE RANGE OF zem_s026-fisc_year,
        ls_items_fisc_year    LIKE LINE OF lt_items_fisc_year,
        lt_items_umskz        TYPE RANGE OF zem_s026-umskz,
        ls_items_umskz        LIKE LINE OF lt_items_umskz,
        lt_items_kunnr        TYPE RANGE OF zem_s026-kunnr,
        ls_items_kunnr        LIKE LINE OF lt_items_kunnr.


  LOOP AT t_items INTO ls_items.  "#EC CI_NESTED
    ls_items_belnr-low    = ls_items-belnr.
    ls_items_belnr-sign   = 'I'.
    ls_items_belnr-option = 'EQ'.
    ls_items_fisc_year-low    = ls_items-fisc_year.
    ls_items_fisc_year-sign   = 'I'.
    ls_items_fisc_year-option = 'EQ'.
    ls_items_umskz-low    = ls_items-umskz.
    ls_items_umskz-sign   = 'I'.
    ls_items_umskz-option = 'EQ'.

    ls_items_kunnr-low    = ls_items-kunnr.
    ls_items_kunnr-sign   = 'I'.
    ls_items_kunnr-option = 'EQ'.

    APPEND ls_items_belnr TO lt_items_belnr.
    APPEND ls_items_fisc_year TO lt_items_fisc_year.
    APPEND ls_items_umskz TO lt_items_umskz.
    APPEND ls_items_kunnr TO lt_items_kunnr.
  ENDLOOP.

  SORT lt_items_belnr DESCENDING BY low.
  DELETE ADJACENT DUPLICATES FROM lt_items_belnr.
  SORT lt_items_fisc_year DESCENDING BY low.
  DELETE ADJACENT DUPLICATES FROM lt_items_fisc_year.
  SORT lt_items_umskz DESCENDING BY low.
  DELETE ADJACENT DUPLICATES FROM lt_items_umskz.
  SORT lt_items_kunnr DESCENDING BY low.
  DELETE ADJACENT DUPLICATES FROM lt_items_kunnr.

  DATA: lt_belnr_buffer    TYPE RANGE OF bapi3007_2-doc_no,
        ls_bitems          TYPE bapi3007_2,
        lt_bitems_belnr    TYPE RANGE OF bapi3007_2-doc_no,
        lt_bitems_belnr_bs TYPE RANGE OF bapi3007_2-doc_no,
        ls_bitems_belnr    LIKE LINE OF lt_bitems_belnr,
        lt_bitems_bukrs    TYPE RANGE OF bapi3007_2-comp_code,
        ls_bitems_bukrs    LIKE LINE OF lt_bitems_bukrs,
        lt_bitems_gjahr    TYPE RANGE OF bapi3007_2-fisc_year,
        ls_bitems_gjahr    LIKE LINE OF lt_bitems_gjahr.

  LOOP AT lt_bitems INTO ls_bitems.  "#EC CI_NESTED
    ls_bitems_belnr-low    = ls_bitems-doc_no.
    ls_bitems_belnr-sign   = 'I'.
    ls_bitems_belnr-option = 'EQ'.
    ls_bitems_bukrs-low    = ls_bitems-comp_code.
    ls_bitems_bukrs-sign   = 'I'.
    ls_bitems_bukrs-option = 'EQ'.
    ls_bitems_gjahr-low    = ls_bitems-fisc_year.
    ls_bitems_gjahr-sign   = 'I'.
    ls_bitems_gjahr-option = 'EQ'.

    APPEND ls_bitems_belnr TO lt_bitems_belnr.
    APPEND ls_bitems_gjahr TO lt_bitems_gjahr.
    APPEND ls_bitems_bukrs TO lt_bitems_bukrs.


  ENDLOOP.
  SORT lt_bitems_belnr DESCENDING BY low.
  DELETE ADJACENT DUPLICATES FROM lt_bitems_belnr.
  SORT lt_bitems_gjahr DESCENDING BY low.
  DELETE ADJACENT DUPLICATES FROM lt_bitems_gjahr.
  SORT lt_bitems_bukrs DESCENDING BY low.
  DELETE ADJACENT DUPLICATES FROM lt_bitems_bukrs.


  "----------------------------------------------------------------------------"
  "-------------------listeyi select     -------------------------------------"
  "----------------------------------------------------------------------------"

  IF lt_bitems IS NOT INITIAL.
    lt_bitems_belnr_bs[] = lt_bitems_belnr[] .
    DO.
      CLEAR lt_belnr_buffer.
      APPEND LINES OF lt_bitems_belnr[] FROM 1 TO 3000 TO lt_belnr_buffer[].
      IF lt_belnr_buffer[] IS INITIAL.
        EXIT.
      ENDIF.
      SELECT bukrs belnr gjahr tcode bktxt kursf FROM bkpf APPENDING TABLE lt_beleg "#EC CI_FAE_LINES_ENSURED
          WHERE bukrs IN lt_bitems_bukrs
            AND belnr IN lt_bitems_belnr
            AND gjahr IN lt_bitems_gjahr.
      DELETE lt_bitems_belnr FROM 1 TO 3000.
    ENDDO.
    DO.
      CLEAR lt_items_belnr_buffer.
      APPEND LINES OF lt_bitems_belnr_bs[] FROM 1 TO 3000 TO lt_items_belnr_buffer[].
      IF lt_items_belnr_buffer[] IS INITIAL.
        EXIT.
      ENDIF.
      SELECT kunnr belnr gjahr umskz hkont zterm koart dmbe2 FROM bseg "#EC CI_NOORDER
        APPENDING CORRESPONDING FIELDS OF TABLE lt_tzbseg "#EC CI_DB_OPERATION_OK[2431747]
         WHERE  bukrs EQ i_bukrs
            AND belnr IN lt_items_belnr_buffer
            AND gjahr IN lt_items_fisc_year
            AND umskz IN lt_items_umskz
            AND ( kunnr IN lt_items_kunnr OR koart EQ 'D' OR koart EQ 'K' )."order by PRIMARY KEY . "#EC CI_DB_OPERATION_OK[2431747]
      DELETE lt_bitems_belnr_bs FROM 1 TO 3000.
    ENDDO.
  ENDIF.

  SELECT mandt,
        blart
   FROM zem_t023
   WHERE blart IS NOT INITIAL
   ORDER BY PRIMARY KEY
   INTO CORRESPONDING FIELDS OF TABLE @lt_t023.

  LOOP AT lt_t023 INTO ls_t023.  "#EC CI_NESTED
    lr_t023-sign = 'I' .
    lr_t023-option = 'EQ' .
    lr_t023-low = ls_t023-blart .
    APPEND lr_t023 .
  ENDLOOP .

  "----------------------------------------------------------------------------"
  "-------------------listeyi select      -------------------------------------"
  "----------------------------------------------------------------------------"

  SORT lt_umskz  BY umskz.
  SORT lt_t074t  BY shbkz.
  SORT lt_t003   BY blart.
  SORT lt_t003k  BY blart.
  SORT lt_tzbseg  BY belnr gjahr umskz.

******ab kayıtlarını atıyoruz baskangıc
  READ TABLE lt_bitems INTO lls_bitems2 INDEX 1 .
  LOOP AT lt_c .  "#EC CI_NESTED

    MOVE : lls_bitems2-comp_code TO lls_bitems-comp_code    ,
           lls_bitems2-customer  TO lls_bitems-customer     ,
           i_dateto             TO lls_bitems-pstng_date   ,
           i_dateto             TO lls_bitems-doc_date     ,
           'AB'                 TO lls_bitems-doc_type     ,
           lt_c-waers           TO lls_bitems-currency     ,
           lt_c-lwaer           TO lls_bitems-loc_currcy   ,
           lt_c-dmbtr           TO lls_bitems-lc_amount    , "#EC CI_FLDEXT_OK[2610650]
           lt_c-wrbtr           TO lls_bitems-amt_doccur   . "#EC CI_FLDEXT_OK[2610650]

    IF lt_c-dmbtr LT 0 .
      lls_bitems-db_cr_ind = 'H' .
      lls_bitems-lc_amount  = lls_bitems-lc_amount  * -1 .
      lls_bitems-amt_doccur = lls_bitems-amt_doccur * -1 .
    ELSE .
      lls_bitems-db_cr_ind = 'S' .
    ENDIF .

    APPEND lls_bitems TO lt_bitems .

  ENDLOOP .
  CLEAR:lls_bitems2.
******ab kayıtlarını atıyoruz bitis



  SORT lt_paytab BY bukrs belnr gjahr.

  lv_tabix = 0.
  lv_lpix  = 0.



  "----------------------------------------------------------------------------"
  "-------------------listeyi düzenleme   -------------------------------------"
  "----------------------------------------------------------------------------"




  IF lv_umscn GT 0 OR i_oitms EQ 'X'.

    LOOP AT i_umskz INTO ls_umskz.  "#EC CI_NESTED

      MOVE-CORRESPONDING ls_umskz TO lr_umskz.
      TRANSLATE lr_umskz-option TO UPPER CASE.
      TRANSLATE lr_umskz-sign   TO UPPER CASE.
      APPEND lr_umskz.

    ENDLOOP.

    IF sy-subrc EQ 0 .
      lr_umskz-sign = 'I' .
      lr_umskz-option = 'EQ' .
      lr_umskz-low = '' .
      APPEND lr_umskz .
    ENDIF .

    DELETE lt_keyblnc WHERE sp_gl_ind NOT IN lr_umskz    "#EC CI_STDSEQ
                      AND   sp_gl_ind NE space .

    IF i_umscs EQ 'X'.
      "Ekstre raporlamasında bakiyeden geri düşüldüğü için bakiye çekiliyor.
      LOOP AT lt_keyblnc INTO ls_keyblnc WHERE sp_gl_ind IN lr_umskz AND currency IN lr_waers. "#EC CI_STDSEQ

        e_detail-dntwr = e_detail-dntwr + ls_keyblnc-t_curr_bal. "#EC CI_FLDEXT_OK[2610650]
        e_detail-dntnc = e_detail-dntnc + ls_keyblnc-lc_bal. "#EC CI_FLDEXT_OK[2610650]

      ENDLOOP.

      e_detail-waers = i_waers.
      IF e_detail-dntwr LT 0.
        e_detail-shkzg = 'H'.
      ELSEIF e_detail-dntwr GT 0.
        e_detail-shkzg = 'S'.
      ENDIF.
      "Standart Kalemler Seçilmediyse
      IF i_sitms NE 'X'.

        LOOP AT lt_bitems INTO lls_bitems WHERE sp_gl_ind IN lr_umskz AND currency IN lr_waers . "#EC CI_STDSEQ " and  reversal_doc is initial.

          ADD 1 TO lv_lpix.

          IF lv_lpix EQ 1 AND i_extrx EQ 'X'.

            ls_rtitems-netwr = e_detail-dntwr. "#EC CI_FLDEXT_OK[2610650]
            ls_rtitems-netnc = e_detail-dntnc. "#EC CI_FLDEXT_OK[2610650]

          ENDIF.

          MOVE: lls_bitems-doc_no       TO  ls_titems-belnr,
                lls_bitems-doc_date     TO  ls_titems-bldat,
                lls_bitems-item_num     TO  ls_titems-buzei,
                lls_bitems-sp_gl_ind    TO  ls_titems-umskz,
                lls_bitems-pstng_date   TO  ls_titems-budat,
                lls_bitems-doc_type     TO  ls_titems-blart,
                lls_bitems-currency     TO  ls_titems-waers,
                lls_bitems-ref_doc_no   TO  ls_titems-xblnr,
                lls_bitems-comp_code    TO  ls_titems-comp_code,
                lls_bitems-doc_no       TO  ls_titems-belnr,
                lls_bitems-fisc_year    TO  ls_titems-fisc_year,
                lls_bitems-customer     TO  ls_titems-kunnr,
                lls_bitems-db_cr_ind    TO ls_titems-db_cr_ind,
                lls_bitems-item_text    TO  ls_titems-text.

          READ TABLE lt_t003 WITH KEY blart = ls_titems-blart BINARY SEARCH.
          MOVE lt_t003-ltext TO ls_titems-ltext .

          IF lls_bitems-bus_area  EQ 'ISU' .

            ls_titems-hkont = lls_bitems-branch .
            ls_titems-belnr = lls_bitems-ref_key_1 .

            READ TABLE lt_t003k WITH KEY blart = ls_titems-blart BINARY SEARCH.
            MOVE lt_t003k-ltext TO ls_titems-ltext .

          ENDIF.

          TRANSLATE ls_titems-xblnr TO UPPER CASE.
          SHIFT ls_titems-xblnr LEFT DELETING LEADING space.

          "odk acıklama dolduruyom
          READ TABLE lt_umskz ASSIGNING <ls_umskz1> WITH KEY umskz = lls_bitems-sp_gl_ind BINARY SEARCH.
          IF sy-subrc = 0 .
            ls_titems-odktx = <ls_umskz1>-umtxt.
          ELSE.
            READ TABLE lt_t074t ASSIGNING <ls_t074t1>  WITH KEY shbkz = lls_bitems-sp_gl_ind BINARY SEARCH.
            IF sy-subrc = 0 .
              ls_titems-odktx = <ls_t074t1>-ltext.
            ELSE.
              ls_titems-odktx =''.
            ENDIF.
          ENDIF.

          IF lls_bitems-db_cr_ind EQ 'H'.

            READ TABLE t_items INTO ls_rtitems INDEX lv_tabix.

            MOVE lls_bitems-amt_doccur TO ls_titems-credt. "#EC CI_FLDEXT_OK[2610650]
            MOVE lls_bitems-lc_amount  TO ls_titems-crenc. "#EC CI_FLDEXT_OK[2610650]

            ls_titems-netwr = ls_rtitems-netwr + ( ls_titems-credt * ( -1 ) ).
            ls_titems-netnc = ls_rtitems-netnc + ( ls_titems-crenc * ( -1 ) ).

          ELSEIF lls_bitems-db_cr_ind EQ 'S'.

            READ TABLE t_items INTO ls_rtitems INDEX lv_tabix.

            MOVE lls_bitems-amt_doccur TO ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
            MOVE lls_bitems-lc_amount  TO ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]

            ls_titems-netwr = ls_rtitems-netwr + ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
            ls_titems-netnc = ls_rtitems-netnc + ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]

          ENDIF.

          IF ls_titems-netwr LT 0.
            MOVE 'H' TO ls_titems-shkzg.
          ELSEIF ls_titems-netwr GT 0.
            MOVE 'S' TO ls_titems-shkzg.
          ENDIF.
*------------------ekstara alanları burda yapıyorum baslangic

          "belge başlık metni
          CLEAR lv_belnr.
          lv_belnr = ls_titems-belnr.
          READ TABLE lt_beleg ASSIGNING <ls_bseg> WITH KEY bukrs = ls_titems-comp_code
                                                           belnr = lv_belnr
                                                          gjahr = ls_titems-fisc_year.

          IF sy-subrc = 0 .
            ls_titems-bktxt = <ls_bseg>-bktxt.
            ls_titems-kursf = <ls_bseg>-kursf.
          ENDIF.

          READ TABLE lt_t003 WITH KEY blart = ls_titems-blart BINARY SEARCH.
          MOVE lt_t003-ltext TO ls_titems-ltext .


          "vade anahesap numarası

          CLEAR:ls_tzbseg.
          CLEAR lv_belnr.
          lv_belnr = ls_titems-belnr.
          READ TABLE lt_tzbseg INTO ls_tzbseg WITH KEY belnr = lv_belnr gjahr = ls_titems-fisc_year umskz = ls_titems-umskz BINARY SEARCH.
          IF ls_tzbseg IS NOT INITIAL .
            ls_titems-hkont = ls_tzbseg-hkont.
            ls_titems-zterm = ls_tzbseg-zterm.
            ls_titems-dmbe2 = ls_tzbseg-dmbe2.
          ENDIF.


          CLEAR lv_belnr.
          lv_belnr = ls_titems-belnr.

          IF ls_titems-blart IN lr_t023.

            READ TABLE lt_paytab WITH KEY bukrs = i_bukrs
                                    belnr = lv_belnr
                                    gjahr = ls_titems-budat+0(4) BINARY SEARCH.
            IF sy-subrc EQ 0 .
              WRITE lt_paytab-vadat TO ls_titems-pmdat DD/MM/YYYY .
****              modify t_items from ls_titems .
            ENDIF .
          ENDIF.

*------------------ekstara alanları burda yapıyorum bitis



          APPEND ls_titems TO t_items.

          ADD 1 TO lv_tabix. CLEAR: lls_bitems, ls_titems.

        ENDLOOP.
        "Standart Kalemler Seçildiyse
      ELSEIF i_sitms EQ 'X'.

        LOOP AT lt_bitems INTO lls_bitems WHERE  ( sp_gl_ind IN lr_umskz OR sp_gl_ind IS INITIAL )  AND currency IN lr_waers . "#EC CI_STDSEQ "  and reversal_doc is initial.
          ADD 1 TO lv_lpix.

          IF lv_lpix EQ 1 AND i_extrx EQ 'X'.

            ls_rtitems-netwr = e_detail-dntwr.
            ls_rtitems-netnc = e_detail-dntnc.

          ENDIF.

          MOVE: lls_bitems-doc_no       TO   ls_titems-belnr,
                lls_bitems-doc_date     TO   ls_titems-bldat,
                lls_bitems-item_num     TO   ls_titems-buzei,
                lls_bitems-sp_gl_ind    TO   ls_titems-umskz,
                lls_bitems-pstng_date   TO   ls_titems-budat,
                lls_bitems-doc_type     TO   ls_titems-blart,
                lls_bitems-currency     TO   ls_titems-waers,
                lls_bitems-ref_doc_no   TO   ls_titems-xblnr,
                lls_bitems-comp_code    TO   ls_titems-comp_code,
                lls_bitems-fisc_year    TO   ls_titems-fisc_year,
                lls_bitems-customer     TO   ls_titems-kunnr,
                lls_bitems-db_cr_ind    TO   ls_titems-db_cr_ind,
                lls_bitems-item_text    TO   ls_titems-text.

          READ TABLE lt_t003 WITH KEY blart = ls_titems-blart BINARY SEARCH.
          MOVE lt_t003-ltext TO ls_titems-ltext .

          IF lls_bitems-bus_area  EQ 'ISU' .

            ls_titems-hkont = lls_bitems-branch .
            ls_titems-belnr = lls_bitems-ref_key_1 .

            READ TABLE lt_t003k WITH KEY blart = ls_titems-blart BINARY SEARCH.
            MOVE lt_t003k-ltext TO ls_titems-ltext .

          ENDIF.

          TRANSLATE ls_titems-xblnr TO UPPER CASE.
          SHIFT ls_titems-xblnr LEFT DELETING LEADING space.
*                ls_titems-TEXT = 'Metin'.
          "odk acıklama dolduruyom
          READ TABLE lt_umskz ASSIGNING <ls_umskz2> WITH KEY umskz = lls_bitems-sp_gl_ind BINARY SEARCH.
          IF sy-subrc = 0 .
            ls_titems-odktx = <ls_umskz2>-umtxt.
          ELSE.
            READ TABLE lt_t074t ASSIGNING <ls_t074t2>  WITH KEY shbkz = lls_bitems-sp_gl_ind BINARY SEARCH.
            IF sy-subrc = 0 .
              ls_titems-odktx = <ls_t074t2>-ltext.
            ELSE.
              ls_titems-odktx =''.
            ENDIF.
          ENDIF.

          IF lls_bitems-db_cr_ind EQ 'H'.

            READ TABLE t_items INTO ls_rtitems INDEX lv_tabix.

*            move lls_bitems-amt_doccur to ls_titems-credt. "#EC CI_FLDEXT_OK[2610650]
*            move lls_bitems-lc_amount  to ls_titems-crenc. "#EC CI_FLDEXT_OK[2610650]

            ls_temp = lls_bitems-amt_doccur.
            ls_leng = strlen( ls_temp ).
            ls_leng = ls_leng - 3.
            ls_titems-credt = ls_temp+0(ls_leng).

            ls_temp = lls_bitems-lc_amount.
            ls_leng = strlen( ls_temp ).
            ls_leng = ls_leng - 3.
            ls_titems-crenc = ls_temp+0(ls_leng).




            ls_titems-netwr = ls_rtitems-netwr + ( ls_titems-credt * ( -1 ) ).
            ls_titems-netnc = ls_rtitems-netnc + ( ls_titems-crenc * ( -1 ) ).

          ELSEIF lls_bitems-db_cr_ind EQ 'S'.

            READ TABLE t_items INTO ls_rtitems INDEX lv_tabix.

*            move lls_bitems-amt_doccur to ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
            ls_temp = lls_bitems-amt_doccur.
            ls_leng = strlen( ls_temp ).
            ls_leng = ls_leng - 3.
            ls_titems-debit = ls_temp+0(ls_leng).



            MOVE lls_bitems-lc_amount TO ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]
            ls_temp = lls_bitems-lc_amount.
            ls_leng = strlen( ls_temp ).
            ls_leng = ls_leng - 3.
            ls_titems-debnc = ls_temp+0(ls_leng).

            ls_titems-netwr = ls_rtitems-netwr + ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
            ls_titems-netnc = ls_rtitems-netnc + ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]

          ENDIF.

          IF ls_titems-netwr LT 0.
            MOVE 'H' TO ls_titems-shkzg.
          ELSEIF ls_titems-netwr GT 0.
            MOVE 'S' TO ls_titems-shkzg.
          ENDIF.
*------------------ekstara alanları burda yapıyorum baslangic

          "belge başlık metni
          CLEAR lv_belnr.
          lv_belnr = ls_titems-belnr.
          READ TABLE lt_beleg ASSIGNING <ls_bseg> WITH KEY bukrs = ls_titems-comp_code
                                                           belnr = lv_belnr
                                                          gjahr = ls_titems-fisc_year.

          IF sy-subrc = 0 .
            ls_titems-bktxt = <ls_bseg>-bktxt.
            ls_titems-kursf = <ls_bseg>-kursf.
          ENDIF.

          READ TABLE lt_t003 WITH KEY blart = ls_titems-blart BINARY SEARCH.
          MOVE lt_t003-ltext TO ls_titems-ltext .


          "vade anahesap numarası

          CLEAR:ls_tzbseg.
          CLEAR lv_belnr.
          lv_belnr = ls_titems-belnr.
          READ TABLE lt_tzbseg INTO ls_tzbseg WITH KEY belnr = lv_belnr gjahr = ls_titems-fisc_year umskz = ls_titems-umskz BINARY SEARCH.
          IF ls_tzbseg IS NOT INITIAL .
            ls_titems-hkont = ls_tzbseg-hkont.
            ls_titems-zterm = ls_tzbseg-zterm.
            ls_titems-dmbe2 = ls_tzbseg-dmbe2.
          ENDIF.

          CLEAR lv_belnr.


          IF ls_titems-blart IN lr_t023.
            lv_belnr = ls_titems-belnr.
            READ TABLE lt_paytab WITH KEY bukrs = i_bukrs
                                    belnr = lv_belnr
                                    gjahr = ls_titems-budat+0(4) BINARY SEARCH.
            IF sy-subrc EQ 0 .
              WRITE lt_paytab-vadat TO ls_titems-pmdat DD/MM/YYYY .
****              modify t_items from ls_titems .
            ENDIF .
          ENDIF.

*------------------ekstara alanları burda yapıyorum bitis

          APPEND ls_titems TO t_items.

          ADD 1 TO lv_tabix. CLEAR: lls_bitems, ls_titems.

        ENDLOOP.

      ENDIF.

      CLEAR: lv_tabix, lv_lpix.


    ELSEIF i_umscs NE 'X'.

      LOOP AT lt_keyblnc INTO ls_keyblnc WHERE sp_gl_ind NOT IN lr_umskz AND currency IN lr_waers . "#EC CI_STDSEQ

        e_detail-dntwr = e_detail-dntwr + ls_keyblnc-t_curr_bal. "#EC CI_FLDEXT_OK[2610650]
        e_detail-dntnc = e_detail-dntnc + ls_keyblnc-lc_bal. "#EC CI_FLDEXT_OK[2610650]

      ENDLOOP.

      e_detail-waers = i_waers.
      IF e_detail-dntwr LT 0.
        e_detail-shkzg = 'H'.
      ELSEIF e_detail-dntwr GT 0.
        e_detail-shkzg = 'S'.
      ENDIF.

      LOOP AT lt_bitems INTO lls_bitems WHERE sp_gl_ind NOT IN lr_umskz AND currency IN lr_waers . "#EC CI_STDSEQ "  and reversal_doc is initial.

        ADD 1 TO lv_lpix.

        IF lv_lpix EQ 1 AND i_extrx EQ 'X'.

          ls_rtitems-netwr = e_detail-dntwr.
          ls_rtitems-netnc = e_detail-dntnc.

        ENDIF.

        MOVE: lls_bitems-doc_no       TO  ls_titems-belnr,
              lls_bitems-doc_date     TO  ls_titems-bldat,
              lls_bitems-item_num     TO  ls_titems-buzei,
              lls_bitems-sp_gl_ind    TO  ls_titems-umskz,
              lls_bitems-pstng_date   TO  ls_titems-budat,
              lls_bitems-doc_type     TO  ls_titems-blart,
              lls_bitems-currency     TO  ls_titems-waers,
              lls_bitems-ref_doc_no   TO  ls_titems-xblnr,
              lls_bitems-item_text    TO  ls_titems-text,
              lls_bitems-comp_code    TO  ls_titems-comp_code,
              lls_bitems-fisc_year    TO  ls_titems-fisc_year,
              lls_bitems-customer     TO  ls_titems-kunnr,
              lls_bitems-db_cr_ind    TO ls_titems-db_cr_ind,
              lls_bitems-db_cr_ind    TO  ls_titems-shkzg.

        READ TABLE lt_t003 WITH KEY blart = ls_titems-blart BINARY SEARCH.
        MOVE lt_t003-ltext TO ls_titems-ltext .

        IF lls_bitems-bus_area  EQ 'ISU' .

          ls_titems-hkont = lls_bitems-branch .
          ls_titems-belnr = lls_bitems-ref_key_1 .

          READ TABLE lt_t003k WITH KEY blart = ls_titems-blart BINARY SEARCH.
          MOVE lt_t003k-ltext TO ls_titems-ltext .

        ENDIF.

        TRANSLATE ls_titems-xblnr TO UPPER CASE.
        SHIFT ls_titems-xblnr LEFT DELETING LEADING space.
*              ls_titems-TEXT = 'Metin'.
        "odk acıklama dolduruyom
        READ TABLE lt_umskz ASSIGNING <ls_umskz3> WITH KEY umskz = lls_bitems-sp_gl_ind BINARY SEARCH.
        IF sy-subrc = 0 .
          ls_titems-odktx = <ls_umskz3>-umtxt.
        ELSE.
          READ TABLE lt_t074t ASSIGNING <ls_t074t3>  WITH KEY shbkz = lls_bitems-sp_gl_ind BINARY SEARCH.
          IF sy-subrc = 0.
            ls_titems-odktx = <ls_t074t3>-ltext.
          ENDIF.
        ENDIF.

        IF lls_bitems-db_cr_ind EQ 'H'.

          READ TABLE t_items INTO ls_rtitems INDEX lv_tabix.
**
**          move lls_bitems-amt_doccur to ls_titems-credt. "#EC CI_FLDEXT_OK[2610650]
**          move lls_bitems-lc_amount  to ls_titems-crenc. "#EC CI_FLDEXT_OK[2610650]

          ls_temp = lls_bitems-amt_doccur.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-credt = ls_temp+0(ls_leng).

          ls_temp = lls_bitems-lc_amount.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-crenc = ls_temp+0(ls_leng).

          ls_titems-netwr = ls_rtitems-netwr + ( ls_titems-credt * ( -1 ) ).
          ls_titems-netnc = ls_rtitems-netnc + ( ls_titems-crenc * ( -1 ) ).

        ELSEIF lls_bitems-db_cr_ind EQ 'S'.

          READ TABLE t_items INTO ls_rtitems INDEX lv_tabix.

**          move lls_bitems-amt_doccur to ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
**          move lls_bitems-lc_amount  to ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]


          ls_temp = lls_bitems-amt_doccur.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-debit = ls_temp+0(ls_leng).

          ls_temp = lls_bitems-lc_amount.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-debnc = ls_temp+0(ls_leng).

          ls_titems-netwr = ls_rtitems-netwr + ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
          ls_titems-netnc = ls_rtitems-netnc + ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]

        ENDIF.

        IF ls_titems-netwr LT 0.
          MOVE 'H' TO ls_titems-shkzg.
        ELSEIF ls_titems-netwr GT 0.
          MOVE 'S' TO ls_titems-shkzg.
        ENDIF.


*------------------ekstara alanları burda yapıyorum baslangic

        "belge başlık metni
        CLEAR lv_belnr.
        lv_belnr = ls_titems-belnr.
        READ TABLE lt_beleg ASSIGNING <ls_bseg> WITH KEY bukrs = ls_titems-comp_code
                                                         belnr = lv_belnr
                                                        gjahr = ls_titems-fisc_year.

        IF sy-subrc = 0 .
          ls_titems-bktxt = <ls_bseg>-bktxt.
          ls_titems-kursf = <ls_bseg>-kursf.
        ENDIF.

        READ TABLE lt_t003 WITH KEY blart = ls_titems-blart BINARY SEARCH.
        MOVE lt_t003-ltext TO ls_titems-ltext .


        "vade anahesap numarası

        CLEAR:ls_tzbseg.
        CLEAR lv_belnr.
        lv_belnr = ls_titems-belnr.
        READ TABLE lt_tzbseg INTO ls_tzbseg WITH KEY belnr = lv_belnr gjahr = ls_titems-fisc_year umskz = ls_titems-umskz BINARY SEARCH.
        IF ls_tzbseg IS NOT INITIAL .
          ls_titems-hkont = ls_tzbseg-hkont.
          ls_titems-zterm = ls_tzbseg-zterm.
          ls_titems-dmbe2 = ls_tzbseg-dmbe2.
        ENDIF.


        CLEAR lv_belnr.
        lv_belnr = ls_titems-belnr.
        IF ls_titems-blart IN lr_t023.
          READ TABLE lt_paytab WITH KEY bukrs = i_bukrs
                                  belnr = lv_belnr
                                  gjahr = ls_titems-budat+0(4) BINARY SEARCH.
          IF sy-subrc EQ 0 .
            WRITE lt_paytab-vadat TO ls_titems-pmdat DD/MM/YYYY .
****            modify t_items from ls_titems .
          ENDIF .
        ENDIF.

*------------------ekstara alanları burda yapıyorum bitis


        APPEND ls_titems TO t_items.

        ADD 1 TO lv_tabix. CLEAR: lls_bitems, ls_titems.

      ENDLOOP.

      CLEAR: lv_tabix, lv_lpix.

    ENDIF.

  ELSEIF lv_umscn EQ 0 OR i_oitms NE 'X'.

    IF i_umscs EQ 'X'.

      LOOP AT lt_keyblnc INTO ls_keyblnc WHERE currency IN lr_waers. "#EC CI_STDSEQ

        e_detail-dntwr = e_detail-dntwr + ls_keyblnc-t_curr_bal. "#EC CI_FLDEXT_OK[2610650]
        e_detail-dntnc = e_detail-dntnc + ls_keyblnc-lc_bal. "#EC CI_FLDEXT_OK[2610650]

      ENDLOOP.

      e_detail-waers = i_waers.
      IF e_detail-dntwr LT 0.
        e_detail-shkzg = 'H'.
      ELSEIF e_detail-dntwr GT 0.
        e_detail-shkzg = 'S'.
      ENDIF.

      LOOP AT lt_bitems INTO lls_bitems WHERE currency IN lr_waers AND sp_gl_ind IS INITIAL . "#EC CI_STDSEQ " and reversal_doc is initial .

        ADD 1 TO lv_lpix.

        IF lv_lpix EQ 1 AND i_extrx EQ 'X'.

          ls_rtitems-netwr = e_detail-dntwr. "#EC CI_FLDEXT_OK[2610650]
          ls_rtitems-netnc = e_detail-dntnc. "#EC CI_FLDEXT_OK[2610650]

        ENDIF.

        MOVE: lls_bitems-doc_no      TO   ls_titems-belnr,
              lls_bitems-doc_date    TO   ls_titems-bldat,
              lls_bitems-item_num     TO  ls_titems-buzei,
              lls_bitems-sp_gl_ind   TO   ls_titems-umskz,
              lls_bitems-pstng_date  TO   ls_titems-budat,
              lls_bitems-doc_type    TO   ls_titems-blart,
              lls_bitems-currency    TO   ls_titems-waers,
              lls_bitems-ref_doc_no  TO   ls_titems-xblnr,
              lls_bitems-item_text   TO   ls_titems-text,
              lls_bitems-comp_code   TO   ls_titems-comp_code,
              lls_bitems-fisc_year   TO   ls_titems-fisc_year,
              lls_bitems-customer    TO   ls_titems-kunnr,
              lls_bitems-db_cr_ind    TO ls_titems-db_cr_ind,
              lls_bitems-db_cr_ind   TO   ls_titems-shkzg.

        READ TABLE lt_t003 WITH KEY blart = ls_titems-blart BINARY SEARCH.
        MOVE lt_t003-ltext TO ls_titems-ltext .

        IF lls_bitems-bus_area  EQ 'ISU' .

          ls_titems-hkont = lls_bitems-branch .
          ls_titems-belnr = lls_bitems-ref_key_1 .

          READ TABLE lt_t003k WITH KEY blart = ls_titems-blart BINARY SEARCH.
          MOVE lt_t003k-ltext TO ls_titems-ltext .

        ENDIF.

        TRANSLATE ls_titems-xblnr TO UPPER CASE.
        SHIFT ls_titems-xblnr LEFT DELETING LEADING space.
*              ls_titems-TEXT = 'Metin'.
        "odk alanını doldurdum
        READ TABLE lt_umskz ASSIGNING <ls_umskz4> WITH KEY umskz = lls_bitems-sp_gl_ind BINARY SEARCH.
        IF sy-subrc = 0 .
          ls_titems-odktx = <ls_umskz4>-umtxt.
        ELSE.
          READ TABLE lt_t074t ASSIGNING <ls_t074t4>  WITH KEY shbkz = lls_bitems-sp_gl_ind BINARY SEARCH.
          IF sy-subrc = 0 .
            ls_titems-odktx = <ls_t074t4>-ltext.
          ELSE.
            ls_titems-odktx =''.
          ENDIF.
        ENDIF.

        IF lls_bitems-db_cr_ind EQ 'H'.

          READ TABLE t_items INTO ls_rtitems INDEX lv_tabix.

****          move lls_bitems-amt_doccur to ls_titems-credt. "#EC CI_FLDEXT_OK[2610650]
****          move lls_bitems-lc_amount  to ls_titems-crenc. "#EC CI_FLDEXT_OK[2610650]

          ls_temp = lls_bitems-amt_doccur.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-credt = ls_temp+0(ls_leng).

          ls_temp = lls_bitems-lc_amount.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-crenc = ls_temp+0(ls_leng).

          ls_titems-netwr = ls_rtitems-netwr + ( ls_titems-credt * ( -1 ) ).
          ls_titems-netnc = ls_rtitems-netnc + ( ls_titems-crenc * ( -1 ) ).

        ELSEIF lls_bitems-db_cr_ind EQ 'S'.

          READ TABLE t_items INTO ls_rtitems INDEX lv_tabix.

***          move lls_bitems-amt_doccur to ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
***          move lls_bitems-lc_amount  to ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]


          ls_temp = lls_bitems-amt_doccur.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-debit = ls_temp+0(ls_leng).

          ls_temp = lls_bitems-lc_amount.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-debnc = ls_temp+0(ls_leng).

          ls_titems-netwr = ls_rtitems-netwr + ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
          ls_titems-netnc = ls_rtitems-netnc + ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]

        ENDIF.

        IF ls_titems-netwr LT 0.
          MOVE 'H' TO ls_titems-shkzg.
        ELSEIF ls_titems-netwr GT 0.
          MOVE 'S' TO ls_titems-shkzg.
        ENDIF.


*------------------ekstara alanları burda yapıyorum baslangic

        "belge başlık metni

        CLEAR lv_belnr.
        lv_belnr = ls_titems-belnr.
        READ TABLE lt_beleg ASSIGNING <ls_bseg> WITH KEY bukrs = ls_titems-comp_code
                                                         belnr = lv_belnr
                                                        gjahr = ls_titems-fisc_year.

        IF sy-subrc = 0 .
          ls_titems-bktxt = <ls_bseg>-bktxt.
          ls_titems-kursf = <ls_bseg>-kursf.
        ENDIF.

        READ TABLE lt_t003 WITH KEY blart = ls_titems-blart BINARY SEARCH.
        MOVE lt_t003-ltext TO ls_titems-ltext .


        "vade anahesap numarası

        CLEAR:ls_tzbseg.
        CLEAR lv_belnr.
        lv_belnr =  ls_titems-belnr.
        READ TABLE lt_tzbseg INTO ls_tzbseg WITH KEY belnr = lv_belnr gjahr = ls_titems-fisc_year umskz = ls_titems-umskz BINARY SEARCH.
        IF ls_tzbseg IS NOT INITIAL .
          ls_titems-hkont = ls_tzbseg-hkont.
          ls_titems-zterm = ls_tzbseg-zterm.
        ENDIF.

        CLEAR lv_belnr.
        IF ls_titems-blart IN lr_t023.
          lv_belnr = ls_titems-belnr.
          READ TABLE lt_paytab WITH KEY bukrs = i_bukrs
                                  belnr = lv_belnr
                                  gjahr = ls_titems-budat+0(4) BINARY SEARCH.
          IF sy-subrc EQ 0 .
            WRITE lt_paytab-vadat TO ls_titems-pmdat DD/MM/YYYY .
***            modify t_items from ls_titems .
          ENDIF .
        ENDIF.

*------------------ekstara alanları burda yapıyorum bitis

        APPEND ls_titems TO t_items.

        ADD 1 TO lv_tabix. CLEAR: lls_bitems, ls_titems.

      ENDLOOP.

      CLEAR: lv_tabix, lv_lpix.

    ELSEIF i_umscs NE 'X'.

      LOOP AT lt_keyblnc INTO ls_keyblnc WHERE sp_gl_ind IS INITIAL AND currency IN lr_waers. "#EC CI_STDSEQ

        e_detail-dntwr = e_detail-dntwr + ls_keyblnc-t_curr_bal. "#EC CI_FLDEXT_OK[2610650]
        e_detail-dntnc = e_detail-dntnc + ls_keyblnc-lc_bal. "#EC CI_FLDEXT_OK[2610650]

      ENDLOOP.

      e_detail-waers = i_waers.
      IF e_detail-dntwr LT 0.
        e_detail-shkzg = 'H'.
      ELSEIF e_detail-dntwr GT 0.
        e_detail-shkzg = 'S'.
      ENDIF.

      LOOP AT lt_bitems INTO lls_bitems WHERE sp_gl_ind IS INITIAL AND currency IN lr_waers . "#EC CI_STDSEQ " and reversal_doc is initial .

        ADD 1 TO lv_lpix.

        IF lv_lpix EQ 1 AND i_extrx EQ 'X'.

          ls_rtitems-netwr = e_detail-dntwr. "#EC CI_FLDEXT_OK[2610650]
          ls_rtitems-netnc = e_detail-dntnc. "#EC CI_FLDEXT_OK[2610650]

        ENDIF.

        MOVE: lls_bitems-doc_no       TO   ls_titems-belnr,
              lls_bitems-doc_date     TO   ls_titems-bldat,
              lls_bitems-item_num     TO  ls_titems-buzei,
              lls_bitems-sp_gl_ind    TO   ls_titems-umskz,
              lls_bitems-pstng_date   TO   ls_titems-budat,
              lls_bitems-doc_type     TO   ls_titems-blart,
              lls_bitems-currency     TO   ls_titems-waers,
              lls_bitems-ref_doc_no   TO   ls_titems-xblnr,
              lls_bitems-item_text    TO   ls_titems-text,
              lls_bitems-comp_code    TO   ls_titems-comp_code,
              lls_bitems-fisc_year    TO   ls_titems-fisc_year,
              lls_bitems-customer     TO   ls_titems-kunnr,
              lls_bitems-db_cr_ind    TO ls_titems-db_cr_ind,
              lls_bitems-db_cr_ind    TO   ls_titems-shkzg.


        READ TABLE lt_t003 WITH KEY blart = ls_titems-blart BINARY SEARCH.
        MOVE lt_t003-ltext TO ls_titems-ltext .

        IF lls_bitems-bus_area  EQ 'ISU' .

          ls_titems-hkont = lls_bitems-branch .
          ls_titems-belnr = lls_bitems-ref_key_1 .

          READ TABLE lt_t003k WITH KEY blart = ls_titems-blart BINARY SEARCH.
          MOVE lt_t003k-ltext TO ls_titems-ltext .

        ENDIF.

        TRANSLATE ls_titems-xblnr TO UPPER CASE.
        SHIFT ls_titems-xblnr LEFT DELETING LEADING space.

        READ TABLE lt_umskz ASSIGNING <ls_umskz5> WITH KEY umskz = lls_bitems-sp_gl_ind BINARY SEARCH.

        IF sy-subrc = 0 .
          ls_titems-odktx = <ls_umskz5>-umtxt.
        ELSE.
          READ TABLE lt_t074t ASSIGNING <ls_t074t5>  WITH KEY shbkz = lls_bitems-sp_gl_ind BINARY SEARCH.
          IF sy-subrc = 0.
            ls_titems-odktx = <ls_t074t5>-ltext.
          ELSE.
            ls_titems-odktx =''.
          ENDIF.
        ENDIF.

        IF lls_bitems-db_cr_ind EQ 'H'.

          READ TABLE t_items INTO ls_rtitems INDEX lv_tabix.

***          move lls_bitems-amt_doccur to ls_titems-credt. "#EC CI_FLDEXT_OK[2610650]
***          move lls_bitems-lc_amount  to ls_titems-crenc. "#EC CI_FLDEXT_OK[2610650]

          ls_temp = lls_bitems-amt_doccur.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-credt = ls_temp+0(ls_leng).

          ls_temp = lls_bitems-lc_amount.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-crenc = ls_temp+0(ls_leng).

          ls_titems-netwr = ls_rtitems-netwr + ( ls_titems-credt * ( -1 ) ).
          ls_titems-netnc = ls_rtitems-netnc + ( ls_titems-crenc * ( -1 ) ).

        ELSEIF lls_bitems-db_cr_ind EQ 'S'.

          READ TABLE t_items INTO ls_rtitems INDEX lv_tabix.

**          move lls_bitems-amt_doccur to ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
**          move lls_bitems-lc_amount  to ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]

          ls_temp = lls_bitems-amt_doccur.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-debit = ls_temp+0(ls_leng).

          ls_temp = lls_bitems-lc_amount.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-debnc = ls_temp+0(ls_leng).

          ls_titems-netwr = ls_rtitems-netwr + ls_titems-debit.
          ls_titems-netnc = ls_rtitems-netnc + ls_titems-debnc.

        ENDIF.

        IF ls_titems-netwr LT 0.
          MOVE 'H' TO ls_titems-shkzg.
        ELSEIF ls_titems-netwr GT 0.
          MOVE 'S' TO ls_titems-shkzg.
        ENDIF.


*------------------ekstara alanları burda yapıyorum baslangic

        CLEAR lv_belnr.
        lv_belnr = ls_items-belnr.
        "belge başlık metni
        READ TABLE lt_beleg ASSIGNING <ls_bseg> WITH KEY bukrs = ls_titems-comp_code
                                                         belnr = lv_belnr
                                                         gjahr = ls_titems-fisc_year.

        IF sy-subrc = 0 .
          ls_titems-bktxt = <ls_bseg>-bktxt.
          ls_titems-kursf = <ls_bseg>-kursf.
        ENDIF.

        READ TABLE lt_t003 WITH KEY blart = ls_titems-blart BINARY SEARCH.
        MOVE lt_t003-ltext TO ls_titems-ltext .


        "vade anahesap numarası

        CLEAR:ls_tzbseg.
        CLEAR lv_belnr.
        lv_belnr = ls_titems-belnr.
        READ TABLE lt_tzbseg INTO ls_tzbseg WITH KEY belnr = lv_belnr gjahr = ls_titems-fisc_year umskz = ls_titems-umskz BINARY SEARCH.
        IF ls_tzbseg IS NOT INITIAL .
          ls_titems-hkont = ls_tzbseg-hkont.
          ls_titems-zterm = ls_tzbseg-zterm.
          ls_titems-dmbe2 = ls_tzbseg-dmbe2.
        ENDIF.


        CLEAR lv_belnr.
        lv_belnr = ls_titems-belnr.
        IF ls_titems-blart IN lr_t023.
          READ TABLE lt_paytab WITH KEY bukrs = i_bukrs
                                  belnr = lv_belnr
                                  gjahr = ls_titems-budat+0(4) BINARY SEARCH.
          IF sy-subrc EQ 0 .
            WRITE lt_paytab-vadat TO ls_titems-pmdat DD/MM/YYYY .
****            modify t_items from ls_titems .
          ENDIF .
        ENDIF.

*------------------ekstara alanları burda yapıyorum bitis
        APPEND ls_titems TO t_items.

        ADD 1 TO lv_tabix. CLEAR: lls_bitems, ls_titems.

      ENDLOOP.

      CLEAR: lv_tabix, lv_lpix.

    ENDIF.

  ENDIF.

  "----------------------------------------------------------------------------"
  "-------------------listeyi düzenleme   -------------------------------------"
  "----------------------------------------------------------------------------"




  SELECT  tplmx INTO lv_tplmx FROM zem_t005  UP TO 1 ROWS WHERE bukrs EQ i_bukrs .ENDSELECT.  "#EC CI_NOORDER

  DATA lv_upb   TYPE t001-waers.
  IF lv_tplmx EQ 'X' AND i_toplam = 'X' .
    PERFORM subtotal TABLES t_items lt_keyblnc i_umskz
                     USING  i_oitms lv_upb .

  ENDIF .

*
*  loop at lt_keyblnc into ls_keyblnc.
*
*
*
*    ls_temp = ls_keyblnc-t_curr_bal.
*    ls_leng = strlen( ls_temp ).
*    ls_leng = ls_leng - 3.
*    ls_zem_s058-t_curr_bal = ls_temp+0(ls_leng).
*
*    ls_temp = ls_keyblnc-lc_bal.
*    ls_leng = strlen( ls_temp ).
*    ls_leng = ls_leng - 3.
*    ls_zem_s058-lc_bal = ls_temp+0(ls_leng).
*
*    append ls_zem_s058  to e_keybl_cus.
*
*  endloop.

  e_keybl_cus[] = lt_keyblnc[].
  PERFORM user_exit_account_name(zem_p000) USING   'D'  "#EC PF_NUM_ARG
                                                    e_detail-kunnr
                                           CHANGING e_detail-name1 .

ENDFUNCTION.
