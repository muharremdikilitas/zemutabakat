FUNCTION zem_f001_41.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_ACCNO) TYPE  ZEM_DE_020 OPTIONAL
*"     VALUE(I_DORK) TYPE  CHAR1 OPTIONAL
*"     VALUE(I_TYPE) TYPE  CHAR2 OPTIONAL
*"     VALUE(I_VKN) TYPE  STCD2 OPTIONAL
*"     VALUE(I_BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(I_GJAHR) TYPE  GJAHR OPTIONAL
*"     VALUE(I_PERIO) TYPE  CHAR2 OPTIONAL
*"     VALUE(I_SATITEMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_OITMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_MUSITEMS) TYPE  XFELD OPTIONAL
*"  EXPORTING
*"     VALUE(RESPONSE) TYPE  STRING
*"     VALUE(E_MAILLIST) TYPE  ZEM_TT049
*"----------------------------------------------------------------------
*-
  TYPES: BEGIN OF ty_satir,
           email TYPE ad_smtpadr,
         END OF ty_satir.

  TYPES : BEGIN OF ty_receipt ,
            kunnr TYPE zem_t015-accno,
            btype TYPE zem_t015-btype,
          END OF ty_receipt .

  TYPES : BEGIN OF ty_cari ,
            kunnr TYPE kna1-kunnr,
            lifnr TYPE lfa1-lifnr,
          END OF ty_cari .

  TYPES: BEGIN OF ty_t050_sel,
           accno TYPE zem_t051-accno,
           btype TYPE zem_t051-btype,
           stcd2 TYPE   zem_t051-stcd2,
         END OF ty_t050_sel.
  DATA lt_t050_sel TYPE STANDARD TABLE OF ty_t050_sel.


  DATA : lcl_serializer TYPE REF TO zcl_cl_json_serializer,
         " lt_t050        type table of zem_t050 with header line,
         lt_satir       TYPE TABLE OF ty_satir,



         lt_receipt     TYPE STANDARD TABLE OF ty_receipt,
         ls_receipt     TYPE ty_receipt,
         lt_ty_cari     TYPE STANDARD TABLE OF ty_cari,
         ls_ty_cari     TYPE ty_cari,
         lv_kunnr       TYPE kunnr,
         lv_lifnr       TYPE lifnr,
         lv_type2       TYPE char2,
         ls_zem_s053    TYPE zem_s053,
         "         ls_t015        type zem_t015,
         lv_accn        TYPE zem_de_020.

  lv_accn = i_accno.

  IF  i_type = 98. " B formu


    CLEAR: lv_accn.
    CASE  i_dork.
      WHEN 'K'. " BA ..
        lv_type2 = '95'.
        SELECT accno btype stcd2 FROM zem_t051 INTO TABLE lt_t050_sel WHERE bukrs EQ i_bukrs
                                                                                         AND   gjahr EQ i_gjahr
                                                                                         AND   perio EQ i_perio
                                                                                         AND   stcd2 EQ i_vkn .  "#EC CI_NOORDER

      WHEN 'D'. " BS ..
        lv_type2 = '96'.
        SELECT accno btype stcd2 FROM zem_t050 INTO  TABLE lt_t050_sel WHERE bukrs EQ i_bukrs
                                                                                         AND   gjahr EQ i_gjahr
                                                                                         AND   perio EQ i_perio
                                                                                         AND   stcd2 EQ i_vkn .  "#EC CI_NOORDER
    ENDCASE.

    SORT lt_t050_sel BY stcd2 .
    DELETE ADJACENT DUPLICATES FROM lt_t050_sel COMPARING stcd2 .

    LOOP AT lt_t050_sel INTO DATA(ls_t050) .
      SELECT email FROM zem_t015 APPENDING CORRESPONDING FIELDS OF TABLE lt_satir
        WHERE accno = ls_t050-accno AND btype = ls_t050-btype  AND ( pafkt = lv_type2 OR pafkt = 99 OR pafkt = i_type )  AND bukrs = i_bukrs.
    ENDLOOP .


  ELSE . " ty_cari mutabakat ..



    IF lv_accn IS NOT INITIAL AND i_dork IS NOT INITIAL.

      IF i_dork = 'D' . lv_kunnr = lv_accn.ENDIF."satıcı musteri numaralarını eşledim
      IF i_dork = 'K' . lv_lifnr = lv_accn.ENDIF.


      CLEAR:lt_receipt , ls_receipt.
      IF i_dork = 'B' .

        CLEAR:lv_kunnr, lv_lifnr,ls_receipt,lt_receipt.

        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
          EXPORTING
            input  = lv_accn
          IMPORTING
            output = ls_ty_cari-kunnr.


        SELECT * FROM zem_t015 INTO CORRESPONDING FIELDS OF TABLE lt_satir WHERE ( btype = 'B' OR  btype = 'D' OR  btype = 'K' ) "#EC CI_ALL_FIELDS_NEEDED
                                                      AND bukrs EQ i_bukrs
                                                      AND accno EQ ls_ty_cari-kunnr.  "#EC CI_NOORDER

        SORT lt_satir ASCENDING BY email.
        DELETE ADJACENT DUPLICATES FROM lt_satir COMPARING email.
*        if ls_t015 is not  initial .
*
*          ls_receipt-kunnr = ls_ty_cari-kunnr.
*          ls_receipt-btype = ls_t015-btype.
*          append ls_receipt to lt_receipt.
*          i_type = '93'.
*
*        else.
*
*          types : begin of cust,
*                    kunnr type kunnr,
*                  end of cust.
*
*          types : begin of vend,
*                    lifnr type lifnr,
*                  end of vend.
*
*          data : lt_cust  type standard table of cust,
*                 ls_cust  type cust,
*                 lt_accno type standard table of cust,
*                 ls_accno type cust,
*                 lt_vend  type standard table of vend,
*                 ls_vend  type vend.
*
*          select kunnr from kna1 into table lt_cust where stcd2 = i_vkn.
*
*          loop at lt_cust into ls_cust.
*            ls_accno-kunnr = ls_cust-kunnr.
*            append  ls_accno to lt_accno.
*          endloop.
*
*
*          select lifnr from lfa1 into table lt_vend where stcd2 = i_vkn.
*          loop at lt_vend into ls_vend.
*            ls_accno-kunnr = ls_vend-lifnr.
*            append  ls_accno to lt_accno.
*          endloop.
*
*          sort lt_accno ascending by kunnr.
*          delete adjacent duplicates from lt_accno comparing kunnr .
*
*
*
*          loop at lt_accno into ls_accno.
*
*            clear:ls_receipt.
*            call function 'CONVERSION_EXIT_ALPHA_INPUT'
*              exporting
*                input  = ls_accno-kunnr
*              importing
*                output = ls_accno-kunnr.
*
*            ls_receipt-kunnr = ls_accno-kunnr.
*            ls_receipt-btype = 'B'.
*            append ls_receipt to lt_receipt.
*
*          endloop.
*        endif.

      ENDIF.


      IF  i_dork = 'D' AND i_satitems = 'X'. "ty_cari tipini diğeri seçildiyse eşledim ve hem satıcı hem musteri numarlaını aldım

        CLEAR:lv_lifnr.

        SELECT SINGLE Supplier
   FROM I_Customer
   WHERE Customer = @lv_kunnr
   INTO @lv_lifnr.

      ELSEIF  i_dork = 'K' AND i_musitems = 'X'.

        CLEAR:lv_kunnr.
        SELECT kunnr FROM lfa1 UP TO 1 ROWS INTO lv_kunnr WHERE lifnr =  lv_lifnr.ENDSELECT.  "#EC CI_NOORDER

      ENDIF.



      "hangi nurma dolu ise gittim onun ortak vkn veya ayrı vkn bilgisini çektim
      IF  lv_kunnr IS NOT INITIAL.

        IF i_oitms = 'X' .
          SELECT kunnr lifnr FROM kna1 INTO TABLE lt_ty_cari WHERE stcd2 = ( SELECT stcd2 FROM kna1 WHERE kunnr = lv_kunnr ).  "#EC CI_NOORDER
        ELSE.
          SELECT kunnr lifnr FROM kna1 INTO TABLE lt_ty_cari WHERE kunnr = lv_kunnr.  "#EC CI_NOORDER
        ENDIF.


        LOOP AT lt_ty_cari INTO ls_ty_cari.  "#EC CI_NESTED

          CLEAR:ls_receipt.
          CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
            EXPORTING
              input  = ls_ty_cari-kunnr
            IMPORTING
              output = ls_ty_cari-kunnr.


          ls_receipt-kunnr = ls_ty_cari-kunnr.
          ls_receipt-btype = 'D'.
          APPEND ls_receipt TO lt_receipt.

        ENDLOOP.

      ELSEIF lv_lifnr IS NOT INITIAL.

        IF i_oitms = 'X' .
          SELECT kunnr lifnr FROM lfa1 INTO TABLE lt_ty_cari WHERE stcd2 = ( SELECT stcd2 FROM lfa1 WHERE lifnr = lv_lifnr ).  "#EC CI_NOORDER
        ELSE.
          SELECT kunnr lifnr FROM lfa1 INTO TABLE lt_ty_cari WHERE lifnr = lv_lifnr.  "#EC CI_NOORDER
        ENDIF.

        LOOP AT lt_ty_cari INTO ls_ty_cari.  "#EC CI_NESTED

          CLEAR:ls_receipt.
          CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
            EXPORTING
              input  = ls_ty_cari-lifnr
            IMPORTING
              output = ls_ty_cari-lifnr.

          ls_receipt-kunnr = ls_ty_cari-lifnr.
          ls_receipt-btype = 'K'.
          APPEND ls_receipt TO lt_receipt.

        ENDLOOP.


      ENDIF.



      IF lt_receipt IS NOT INITIAL.

        SELECT * FROM zem_t015 INTO CORRESPONDING FIELDS OF TABLE lt_satir FOR ALL ENTRIES IN  lt_receipt "#EC CI_ALL_FIELDS_NEEDED
                                                                                WHERE accno = lt_receipt-kunnr  AND
                                                                                      btype = lt_receipt-btype  AND
                                                                      ( pafkt = 99 OR pafkt = i_type )          AND
                                                                                      bukrs = i_bukrs.  "#EC CI_NOORDER
        SORT lt_satir ASCENDING BY email.
        DELETE ADJACENT DUPLICATES FROM lt_satir COMPARING email.


      ENDIF.

    ENDIF.

  ENDIF.

*-
  SORT lt_satir BY email .
  DELETE ADJACENT DUPLICATES FROM lt_satir COMPARING email .




*    move-corresponding ls_satir to ls_zem_s053.
  APPEND ls_zem_s053 TO e_maillist.




  CREATE OBJECT lcl_serializer
    EXPORTING
      i_data = lt_satir[].

  lcl_serializer->serialize( ).
  response  = lcl_serializer->get_data( ) .

ENDFUNCTION.
