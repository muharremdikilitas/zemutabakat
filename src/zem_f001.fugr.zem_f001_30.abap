function zem_f001_30.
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

  data : lls_bitems           type bapi3007_2,
         lls_bitems2          type bapi3007_2,
         lt_bitems           type table of bapi3007_2,
         lt_bitems_tmp_main  type table of bapi3007_2,
         lt_satitms_main     type table of bapi3008_2,
         ls_satitms          type bapi3008_2,
         ls_keyblnc          type bapi3007_3,
         lt_keyblnc          type table of bapi3007_3,
         lt_keyblnc_tmp_main type table of bapi3007_3,
        " ls_keyblnc_tmp      type bapi3007_3,
         lt_satkbln_main     type table of bapi3008_3,
"         ls_satkbln          type bapi3008_3,
         ls_rtitems          type zem_s026,
         ls_umskz            type zem_s016,
         lv_umscn            type i,
         ls_titems           type zem_s026,
         lv_tabix            type sy-tabix,
         lv_kunnr             type kunnr,
         lv_lpix             type sy-tabix,
"         lv_lifnr            type lifnr,
         lv_tcode            type sytcode,
         ls_fields           type ihttpnvp,
         lv_subitem          type c,
         lv_vkncol           type c,
         lv_cancellation     type c,
         lv_tcknvkn          type char11,
         lv_tplmx            type zem_t005-tplmx,
         lt_kunnr            type zem_tt001 ,
         ls_kunnr            type zem_s001,
         lv_datefrom         type bapi3007-from_date,
         lv_now              type d,
         lt_t023             type table of zem_t023 ,
         ls_t023             type zem_t023 ,
         lt_umskz            type standard table of zem_t024,
         lv_belnr type belnr_d,


         begin of lt_paytab occurs 0 ,
           bukrs type bukrs,
           belnr type belnr_d,
           gjahr type gjahr,
           buzei type buzei,
           vadat type datum,
         end of lt_paytab,

         begin of lt_kna1 occurs 0 ,
           kunnr type kunnr,
         end of lt_kna1 ,

         begin of lt_lfa1 occurs 0 ,
           lifnr type lifnr,
         end of lt_lfa1 ,

        " ls_t005  type zem_t005,

         lt_t049  type standard table of zem_t049,
         ls_t049  type zem_t049,
         begin of lt_t003 occurs 0,
           blart type blart,
           ltext type c length 50,
         end of lt_t003,
         lt_t003k type tfk003t occurs 0 with header line.

  data: begin of lt_t074t occurs 0,
          shbkz type umskz,
          ltext type c length 50,
        end of lt_t074t.


 " select single * into ls_t005 from zem_t005 where bukrs eq i_bukrs. "#EC CI_ALL_FIELDS_NEEDED
  select MANDT
BUKRS
BTYPE
BLART  into table  lt_t049 from zem_t049 where bukrs eq i_bukrs and btype = 'D'. "#EC CI_ALL_FIELDS_NEEDED


  ranges: lr_umskz for umskz     ,
          lr_waers for waers     ,
          lr_t023  for zem_t023-blart .



  field-symbols: <ls_umskz1> like line of lt_umskz,
                 <ls_t074t1> like line of lt_t074t,
                 <ls_umskz2> like line of lt_umskz,
                 <ls_t074t2> like line of lt_t074t,
                 <ls_umskz3> like line of lt_umskz,
                 <ls_t074t3> like line of lt_t074t,
                 <ls_umskz4> like line of lt_umskz,
                 <ls_t074t4> like line of lt_t074t,
                 <ls_umskz5> like line of lt_umskz,
                 <ls_t074t5> like line of lt_t074t.


  data: ls_temp type string,
        ls_leng type i.

if lv_subitem = abap_true.
  endif.

"data lv_mandt type mandt.
  clear: ls_fields.

  sort t_fields by name.
  read table t_fields into ls_fields with key  name = 'subitem' binary search.
  if  ls_fields-value is not initial.
    lv_subitem = 'X'.
  elseif i_formn is not initial and i_seqno is not initial .

*    select  mandt from zem_t003 UP TO 1 ROWS into lv_mandt   "#EC WRITE_OK
*      where formn eq i_formn
*      and   seqno eq i_seqno
*      and   ctype eq '3'
*      ORDER BY PRIMARY KEY.
*      ENDSELECT.

    if sy-subrc eq 0 . lv_subitem = 'X'. endif .
  endif.

*ters kayıt tiki
  clear: ls_fields.
  read table t_fields into ls_fields with key  name = 'ters' binary search.
  if  ls_fields-value is not initial.
    lv_cancellation = 'X'.
  endif.

*tckn vkn
  clear: ls_fields.
  read table t_fields into ls_fields with key  name = 'tcknvkn' binary search.
  if  ls_fields-value is not initial.
    lv_tcknvkn = ls_fields-value.
  endif.

*ortak vkn tiki
  clear: ls_fields.
  read table t_fields into ls_fields with key  name = 'vkncol' binary search.
  if  ls_fields-value is not initial.
    lv_vkncol = 'X'.
  endif.

  call function 'CONVERSION_EXIT_ALPHA_INPUT'
    exporting
      input  = i_kunnr
    importing
      output = lv_kunnr.


  if lv_kunnr is not initial .
    select single customer as kunnr,
                  customername as name1,
                  taxnumber1 as stcd1,
                  taxnumber2 as stcd2,
                  country as land1,
                  language as spras
      from i_customer
      where customer eq @lv_kunnr
      into corresponding fields of @e_detail.
  else .
    select single customer as kunnr,
                  customername as name1,
                  taxnumber1 as stcd1,
                  taxnumber2 as stcd2,
                  country as land1,
                  language as spras
      from i_customer
      where taxnumber2 eq @lv_tcknvkn
      into corresponding fields of @e_detail.

  endif .

  select customer as kunnr
    from i_customer
    where customer eq @lv_kunnr
    into corresponding fields of table @lt_kna1.

  if lv_tcknvkn is not initial . " VKN girilmişse ..
    select customer as kunnr
      from i_customer
      where taxnumber2 eq @lv_tcknvkn
      into corresponding fields of table @lt_kna1.
    if i_satitems eq 'X'. " VKN de satıcı kalemleride istenmişse ..
      select supplier as lifnr
        from i_supplier
        where taxnumber2 eq @lv_tcknvkn
        into corresponding fields of table @lt_lfa1.
    endif .
  endif .

  if lv_vkncol eq 'X' . " Ortak VKN girilmişse ..
    select single taxnumber2
      from i_customer
      where customer eq @lv_kunnr
      into @lv_tcknvkn.

    select customer as kunnr
      from i_customer
      where taxnumber2 eq @lv_tcknvkn
      into corresponding fields of table @lt_kna1.
    if i_satitems eq 'X'. " VKN de satıcı kalemleride istenmişse ..
      select supplier as lifnr
        from i_supplier
        where taxnumber2 eq @lv_tcknvkn
        into corresponding fields of table @lt_lfa1.
    endif .
  endif .

  if lt_kunnr is not INITIAL.
    endif.



  if lv_tcknvkn is initial and lv_vkncol ne 'X' . " VKN'siz süreç ..
    lt_kna1-kunnr = lv_kunnr .

    ls_kunnr-low = lv_kunnr.
    ls_kunnr-sign = 'I'.
    ls_kunnr-OPTION = 'EQ'.

    append ls_kunnr to lt_kunnr.


    if i_satitems eq 'X'.
      select supplier as lifnr
        from i_customer
        where customer eq @lv_kunnr
        into corresponding fields of table @lt_lfa1.
    endif .
  endif .


  select MANDT
BTYPE
UMSKZ
SPRAS
UMTXT
 from zem_t024 into table lt_umskz.
  select umskz as shbkz,
         umtxt as ltext
    from zem_t024
    into corresponding fields of table lt_t074t
    where btype = 'D'
      and spras = 'T'
    order by primary key.


  if i_waers is not initial.
    move 'I'  to lr_waers-sign.
    move 'EQ' to lr_waers-option.
    move i_waers to lr_waers-low.
    append lr_waers.
  endif.


  move i_datefrom to lv_now.
  lv_now = lv_now - 1.
  move lv_now to lv_datefrom.

  select accountingdocumenttype     as blart,
         AccountingDocumentTypeName as ltext
    from i_accountingdocumenttypetext
    where language eq @e_detail-spras
    order by primary key
    into corresponding fields of table @lt_t003.
  select * from tfk003t into table lt_t003k where spras eq e_detail-spras order by primary key . "#EC CI_ALL_FIELDS_NEEDED


  if i_extrx eq 'X'. " Devir bakiyesi ..

    loop at lt_kna1 .




      call function 'BAPI_AR_ACC_GETKEYDATEBALANCE' "#EC CI_USAGE_OK[2628704]
        exporting
          companycode  = i_bukrs
          customer     = lt_kna1-kunnr
          keydate      = lv_datefrom
          balancespgli = 'X'
        tables
          keybalance   = lt_keyblnc_tmp_main.



      append lines of lt_keyblnc_tmp_main to lt_keyblnc .
      clear lt_keyblnc_tmp_main[] .

    endloop .

    "Eğer Satıcı Kalemleri Seçildiye ve Devir bakiyesi hesaplanıyorsa satıcıdan da devreden bakiye üstüne eklenir.
    if i_satitems eq 'X'.

      loop at lt_lfa1 .


        call function 'BAPI_AP_ACC_GETKEYDATEBALANCE' "#EC CI_USAGE_OK[2628704]
          exporting
            companycode  = i_bukrs
            vendor       = lt_lfa1-lifnr
            keydate      = lv_datefrom
            balancespgli = 'X'
          tables
            keybalance   = lt_satkbln_main.

        append lines of lt_satkbln_main to lt_keyblnc. clear lt_satkbln_main[].

      endloop .

    endif.

*    data lv_subitem type char1.

    "perform user_exit_transfer_balance(zem_p000)
                                                 .

  endif.

  loop at lt_kna1.


    call function 'BAPI_AR_ACC_GETSTATEMENT'  "#EC CI_USAGE_OK[2628704]
      exporting
        companycode = i_bukrs
        customer    = lt_kna1-kunnr
        date_from   = i_datefrom
        date_to     = i_dateto
      tables
        lineitems   = lt_bitems_tmp_main.



    append lines of lt_bitems_tmp_main to lt_bitems .
    clear lt_bitems_tmp_main[] .

  endloop .

  if i_satitems eq 'X'.

    loop at lt_lfa1 .


      call function 'BAPI_AP_ACC_GETSTATEMENT' "#EC CI_USAGE_OK[2628704]
        exporting
          companycode = i_bukrs
          vendor      = lt_lfa1-lifnr
          date_from   = i_datefrom
          date_to     = i_dateto
        tables
          lineitems   = lt_satitms_main.


FIELD-SYMBOLS:
  <fs_source> TYPE any,
  <fs_target> TYPE any.

LOOP AT lt_satitms_main INTO ls_satitms.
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

    endloop .

  endif.







  "----------------------------------------------------------------------------"
  "-------------------listeyi çıkarma     -------------------------------------"
  "----------------------------------------------------------------------------"


*- iş alanılı belgeleri siliyorum başlangıc..
  if i_gsber is not initial .
    delete lt_bitems where bus_area ne i_gsber .  "#EC CI_STDSEQ
  endif .
*- iş alanlı belgeleri siliyorum bitis..

*harİç belgelerİ siliyorum baslangıc
  loop at lt_t049 into ls_t049.
    delete lt_bitems where doc_type = ls_t049-blart.  "#EC CI_STDSEQ
  endloop.
*harİç belgelerİ siliyorum bitis


  "ters kayıtlı belgeleri siliyorum
  if lv_cancellation ne 'X' .
    data lls_bitems_rev like lls_bitems .
    if lls_bitems_rev is not INITIAL.
      endif.
    loop at lt_bitems into lls_bitems where reversal_doc is not initial .  "#EC CI_STDSEQ
      loop at lt_bitems into lls_bitems_rev where doc_no eq lls_bitems-reversal_doc and fisc_year = lls_bitems-fisc_year.  "#EC CI_STDSEQ
        delete lt_bitems . exit .
      endloop .
      if sy-subrc eq 0 . delete lt_bitems . endif .
    endloop .
  endif .
  "ters kayıtlı belgeleri siliyorum

  "----------------------------------------------------------------------------"
  "-------------------listeyi çıkarma     -------------------------------------"
  "----------------------------------------------------------------------------"






  "perform user_exit_customer_extre_data(zem_p000) .







  select * from zem_t004                      "#EC CI_ALL_FIELDS_NEEDED
     into gs_t004 up to 1 rows.                         "#EC CI_NOORDER
  endselect.
  types : begin of ty_tzbseg,
            kunnr type kunnr,
            belnr type belnr_d,
            gjahr type gjahr,
            umskz type umskz,
            hkont type saknr,
            zterm type dzterm,
            koart type c length 1,
            dmbe2 type p length 12 decimals 2,
          end of ty_tzbseg.

  data : lt_tzbseg type standard table of ty_tzbseg,
         ls_tzbseg type ty_tzbseg,
         lv_del   type char1.

  data : begin of lt_c occurs 0 ,
           waers type waers,
           wrbtr type p length 12 decimals 2,
           lwaer type waers,
           dmbtr type p length 12 decimals 2,
         end of lt_c .

  describe table i_umskz lines lv_umscn.

  sort lt_bitems by pstng_date ascending.
  types : begin of ty_beleg,
            bukrs type bukrs,
            belnr type belnr_d,
            gjahr type gjahr,
            tcode type sytcode,
            bktxt type c length 25,
            kursf type p length 9 decimals 5,
          end of ty_beleg.

  data : lt_beleg type sorted table of ty_beleg with unique key bukrs belnr gjahr bktxt .

  field-symbols : <ls_bseg> type ty_beleg.







  "----------------------------------------------------------------------------"
  "-------------------listeyi denkleştirme-------------------------------------"
  "----------------------------------------------------------------------------"


  loop at lt_bitems into lls_bitems .

    if gs_t004-clear ne 'X' and lls_bitems-comp_code ne 'TR10' .

      read table lt_beleg assigning <ls_bseg> with key bukrs = lls_bitems-comp_code
                                                       belnr = lls_bitems-doc_no
                                                       gjahr = lls_bitems-fisc_year.

      if sy-subrc = 0.
        lv_tcode = <ls_bseg>-tcode.
      else.
        continue.
      endif.

      case lv_tcode .
        when 'FB1D' or 'FB1S'.
          if lls_bitems-clr_doc_no is not initial .
            if lls_bitems-currency ne 'TRY' .

              if lls_bitems-db_cr_ind eq 'H' .
                lls_bitems-lc_amount  = lls_bitems-lc_amount  * -1 .
                lls_bitems-amt_doccur = lls_bitems-amt_doccur * -1 .
              endif .

              move : lls_bitems-currency   to lt_c-waers ,
                     lls_bitems-loc_currcy to lt_c-lwaer ,
                     lls_bitems-lc_amount  to lt_c-dmbtr , "#EC CI_FLDEXT_OK[2610650]
                     lls_bitems-amt_doccur to lt_c-wrbtr . "#EC CI_FLDEXT_OK[2610650]
              collect lt_c .
              clear lt_c .

              delete lt_bitems .
              if sy-subrc = '0'.
                lv_del = 'X'.
              endif.

            else .
              delete lt_bitems .
              if sy-subrc = '0'.
                lv_del = 'X'.
              endif.
            endif .
          endif .
      endcase .

    endif .

    if  lv_del ne 'X'.
      move : lls_bitems-comp_code to lt_paytab-bukrs ,
             lls_bitems-doc_no    to lt_paytab-belnr ,
             lls_bitems-fisc_year to lt_paytab-gjahr .

      lt_paytab-vadat = lls_bitems-bline_date + lls_bitems-dsct_days1 .

      append lt_paytab .

    endif.


  endloop.


  data lt_items_belnr type range of zem_s026-belnr.

  data ls_items_belnr  like line of lt_items_belnr.

  data: lt_items_belnr_buffer type range of zem_s026-belnr,
        ls_items              type zem_s026,
        lt_items_fisc_year    type range of zem_s026-fisc_year,
        ls_items_fisc_year    like line of lt_items_fisc_year,
        lt_items_umskz        type range of zem_s026-umskz,
        ls_items_umskz        like line of lt_items_umskz,
        lt_items_kunnr        type range of zem_s026-kunnr,
        ls_items_kunnr        like line of lt_items_kunnr.


  loop at t_items into ls_items.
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

    append ls_items_belnr to lt_items_belnr.
    append ls_items_fisc_year to lt_items_fisc_year.
    append ls_items_umskz to lt_items_umskz.
    append ls_items_kunnr to lt_items_kunnr.
  endloop.

  sort lt_items_belnr descending by low.
  delete adjacent duplicates from lt_items_belnr.
  sort lt_items_fisc_year descending by low.
  delete adjacent duplicates from lt_items_fisc_year.
  sort lt_items_umskz descending by low.
  delete adjacent duplicates from lt_items_umskz.
  sort lt_items_kunnr descending by low.
  delete adjacent duplicates from lt_items_kunnr.

  data: lt_belnr_buffer type range of bapi3007_2-doc_no,
          ls_bitems            type bapi3007_2,
          lt_bitems_belnr      type range of bapi3007_2-doc_no,
          lt_bitems_belnr_bs   type range of bapi3007_2-doc_no,
          ls_bitems_belnr      like line of lt_bitems_belnr,
          lt_bitems_bukrs      type range of bapi3007_2-comp_code,
          ls_bitems_bukrs      like line of lt_bitems_bukrs,
          lt_bitems_gjahr      type range of bapi3007_2-fisc_year,
          ls_bitems_gjahr      like line of lt_bitems_gjahr.

  loop at lt_bitems into ls_bitems.
    ls_bitems_belnr-low    = ls_bitems-doc_no.
    ls_bitems_belnr-sign   = 'I'.
    ls_bitems_belnr-option = 'EQ'.
    ls_bitems_bukrs-low    = ls_bitems-comp_code.
    ls_bitems_bukrs-sign   = 'I'.
    ls_bitems_bukrs-option = 'EQ'.
    ls_bitems_gjahr-low    = ls_bitems-fisc_year.
    ls_bitems_gjahr-sign   = 'I'.
    ls_bitems_gjahr-option = 'EQ'.

    append ls_bitems_belnr to lt_bitems_belnr.
    append ls_bitems_gjahr to lt_bitems_gjahr.
    append ls_bitems_bukrs to lt_bitems_bukrs.


  endloop.
  sort lt_bitems_belnr descending by low.
  delete adjacent duplicates from lt_bitems_belnr.
  sort lt_bitems_gjahr descending by low.
  delete adjacent duplicates from lt_bitems_gjahr.
  sort lt_bitems_bukrs descending by low.
  delete adjacent duplicates from lt_bitems_bukrs.


  "----------------------------------------------------------------------------"
  "-------------------listeyi select     -------------------------------------"
  "----------------------------------------------------------------------------"

  if lt_bitems is not initial.
    lt_bitems_belnr_bs[] = lt_bitems_belnr[] .
    do.
      clear lt_belnr_buffer.
      append lines of lt_bitems_belnr[] from 1 to 3000 to lt_belnr_buffer[].
      if lt_belnr_buffer[] is initial.
        exit.
      endif.
      select companycode                  as bukrs,
             accountingdocument           as belnr,
             fiscalyear                   as gjahr,
             transactioncode              as tcode,
             accountingdocumentheadertext as bktxt,
             exchangerate                 as kursf
        from i_journalentry
        appending table @lt_beleg
        where companycode        in @lt_bitems_bukrs
          and accountingdocument in @lt_bitems_belnr
          and fiscalyear         in @lt_bitems_gjahr.
      delete lt_bitems_belnr from 1 to 3000.
    enddo.
    do.
      clear lt_items_belnr_buffer.
      append lines of lt_bitems_belnr_bs[] from 1 to 3000 to lt_items_belnr_buffer[].
      if lt_items_belnr_buffer[] is initial.
        exit.
      endif.
      select customer                    as kunnr,
             accountingdocument          as belnr,
             fiscalyear                  as gjahr,
             specialglcode               as umskz,
             glaccount                   as hkont,
             paymentterms                as zterm,
             financialaccounttype        as koart,
             amountinsecondlocalcurrency as dmbe2
        from i_operationalacctgdocitem
        appending corresponding fields of table @lt_tzbseg
        where companycode        eq @i_bukrs
          and accountingdocument in @lt_items_belnr_buffer
          and fiscalyear         in @lt_items_fisc_year
          and specialglcode      in @lt_items_umskz
          and ( customer in @lt_items_kunnr or financialaccounttype eq 'D' or financialaccounttype eq 'K' ).
      delete lt_bitems_belnr_bs from 1 to 3000.
    enddo.
  endif.

  select mandt blart from zem_t023 into CORRESPONDING FIELDS OF table lt_t023
    where blart is not initial
    order by primary key.

  loop at lt_t023 into ls_t023.
    lr_t023-sign = 'I' .
    lr_t023-option = 'EQ' .
    lr_t023-low = ls_t023-blart .
    append lr_t023 .
  endloop .

  "----------------------------------------------------------------------------"
  "-------------------listeyi select      -------------------------------------"
  "----------------------------------------------------------------------------"

  sort lt_umskz  by umskz.
  sort lt_t074t  by shbkz.
  sort lt_t003   by blart.
  sort lt_t003k  by blart.
  sort lt_tzbseg  by belnr gjahr umskz.

******ab kayıtlarını atıyoruz baskangıc
  read table lt_bitems into lls_bitems2 index 1 .
  loop at lt_c .

    move : lls_bitems2-comp_code to lls_bitems-comp_code    ,
           lls_bitems2-customer  to lls_bitems-customer     ,
           i_dateto             to lls_bitems-pstng_date   ,
           i_dateto             to lls_bitems-doc_date     ,
           'AB'                 to lls_bitems-doc_type     ,
           lt_c-waers           to lls_bitems-currency     ,
           lt_c-lwaer           to lls_bitems-loc_currcy   ,
           lt_c-dmbtr           to lls_bitems-lc_amount    , "#EC CI_FLDEXT_OK[2610650]
           lt_c-wrbtr           to lls_bitems-amt_doccur   . "#EC CI_FLDEXT_OK[2610650]

    if lt_c-dmbtr lt 0 .
      lls_bitems-db_cr_ind = 'H' .
      lls_bitems-lc_amount  = lls_bitems-lc_amount  * -1 .
      lls_bitems-amt_doccur = lls_bitems-amt_doccur * -1 .
    else .
      lls_bitems-db_cr_ind = 'S' .
    endif .

    append lls_bitems to lt_bitems .

  endloop .
  clear:lls_bitems2.
******ab kayıtlarını atıyoruz bitis



  sort lt_paytab by bukrs belnr gjahr.

  lv_tabix = 0.
  lv_lpix  = 0.



  "----------------------------------------------------------------------------"
  "-------------------listeyi düzenleme   -------------------------------------"
  "----------------------------------------------------------------------------"




  if lv_umscn gt 0 or i_oitms eq 'X'.

    loop at i_umskz into ls_umskz.

      move-corresponding ls_umskz to lr_umskz.
      translate lr_umskz-option to upper case.
      translate lr_umskz-sign   to upper case.
      append lr_umskz.

    endloop.

    if sy-subrc eq 0 .
      lr_umskz-sign = 'I' .
      lr_umskz-option = 'EQ' .
      lr_umskz-low = '' .
      append lr_umskz .
    endif .

    delete lt_keyblnc where sp_gl_ind not in lr_umskz "#EC CI_STDSEQ
                      and   sp_gl_ind ne space .

    if i_umscs eq 'X'.
      "Ekstre raporlamasında bakiyeden geri düşüldüğü için bakiye çekiliyor.
      loop at lt_keyblnc into ls_keyblnc where sp_gl_ind in lr_umskz and currency in lr_waers.  "#EC CI_STDSEQ

        e_detail-dntwr = e_detail-dntwr + ls_keyblnc-t_curr_bal. "#EC CI_FLDEXT_OK[2610650]
        e_detail-dntnc = e_detail-dntnc + ls_keyblnc-lc_bal. "#EC CI_FLDEXT_OK[2610650]

      endloop.

      e_detail-waers = i_waers.
      if e_detail-dntwr lt 0.
        e_detail-shkzg = 'H'.
      elseif e_detail-dntwr gt 0.
        e_detail-shkzg = 'S'.
      endif.
      "Standart Kalemler Seçilmediyse
      if i_sitms ne 'X'.

        loop at lt_bitems into lls_bitems where sp_gl_ind in lr_umskz and currency in lr_waers . "#EC CI_STDSEQ " and  reversal_doc is initial.

          add 1 to lv_lpix.

          if lv_lpix eq 1 and i_extrx eq 'X'.

            ls_rtitems-netwr = e_detail-dntwr. "#EC CI_FLDEXT_OK[2610650]
            ls_rtitems-netnc = e_detail-dntnc. "#EC CI_FLDEXT_OK[2610650]

          endif.

          move: lls_bitems-doc_no       to  ls_titems-belnr,
                lls_bitems-doc_date     to  ls_titems-bldat,
                lls_bitems-item_num     to  ls_titems-buzei,
                lls_bitems-sp_gl_ind    to  ls_titems-umskz,
                lls_bitems-pstng_date   to  ls_titems-budat,
                lls_bitems-doc_type     to  ls_titems-blart,
                lls_bitems-currency     to  ls_titems-waers,
                lls_bitems-ref_doc_no   to  ls_titems-xblnr,
                lls_bitems-comp_code    to  ls_titems-comp_code,
                lls_bitems-doc_no       to  ls_titems-belnr,
                lls_bitems-fisc_year    to  ls_titems-fisc_year,
                lls_bitems-customer     to  ls_titems-kunnr,
                lls_bitems-db_cr_ind    to ls_titems-db_cr_ind,
                lls_bitems-item_text    to  ls_titems-text.

          read table lt_t003 with key blart = ls_titems-blart binary search.
          move lt_t003-ltext to ls_titems-ltext .

          if lls_bitems-bus_area  eq 'ISU' .

            ls_titems-hkont = lls_bitems-branch .
            ls_titems-belnr = lls_bitems-ref_key_1 .

            read table lt_t003k with key blart = ls_titems-blart binary search.
            move lt_t003k-ltext to ls_titems-ltext .

          endif.

          translate ls_titems-xblnr to upper case.
          shift ls_titems-xblnr left deleting leading space.

          "odk acıklama dolduruyom
          read table lt_umskz assigning <ls_umskz1> with key umskz = lls_bitems-sp_gl_ind binary search.
          if sy-subrc = 0 .
            ls_titems-odktx = <ls_umskz1>-umtxt.
          else.
            read table lt_t074t assigning <ls_t074t1>  with key shbkz = lls_bitems-sp_gl_ind binary search.
            if sy-subrc = 0 .
              ls_titems-odktx = <ls_t074t1>-ltext.
            else.
              ls_titems-odktx =''.
            endif.
          endif.

          if lls_bitems-db_cr_ind eq 'H'.

            read table t_items into ls_rtitems index lv_tabix.

            move lls_bitems-amt_doccur to ls_titems-credt. "#EC CI_FLDEXT_OK[2610650]
            move lls_bitems-lc_amount  to ls_titems-crenc. "#EC CI_FLDEXT_OK[2610650]

            ls_titems-netwr = ls_rtitems-netwr + ( ls_titems-credt * ( -1 ) ).
            ls_titems-netnc = ls_rtitems-netnc + ( ls_titems-crenc * ( -1 ) ).

          elseif lls_bitems-db_cr_ind eq 'S'.

            read table t_items into ls_rtitems index lv_tabix.

            move lls_bitems-amt_doccur to ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
            move lls_bitems-lc_amount  to ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]

            ls_titems-netwr = ls_rtitems-netwr + ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
            ls_titems-netnc = ls_rtitems-netnc + ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]

          endif.

          if ls_titems-netwr lt 0.
            move 'H' to ls_titems-shkzg.
          elseif ls_titems-netwr gt 0.
            move 'S' to ls_titems-shkzg.
          endif.
*------------------ekstara alanları burda yapıyorum baslangic

          "belge başlık metni
          clear lv_belnr.
          lv_belnr = ls_titems-belnr.
          read table lt_beleg assigning <ls_bseg> with key bukrs = ls_titems-comp_code
                                                           belnr = lv_belnr
                                                          gjahr = ls_titems-fisc_year.

          if sy-subrc = 0 .
            ls_titems-bktxt = <ls_bseg>-bktxt.
            ls_titems-kursf = <ls_bseg>-kursf.
          endif.

          read table lt_t003 with key blart = ls_titems-blart binary search.
          move lt_t003-ltext to ls_titems-ltext .


          "vade anahesap numarası

          clear:ls_tzbseg.
          clear lv_belnr.
          lv_belnr = ls_titems-belnr.
          read table lt_tzbseg into ls_tzbseg with key belnr = lv_belnr gjahr = ls_titems-fisc_year umskz = ls_titems-umskz binary search.
          if ls_tzbseg is not initial .
            ls_titems-hkont = ls_tzbseg-hkont.
            ls_titems-zterm = ls_tzbseg-zterm.
            ls_titems-dmbe2 = ls_tzbseg-dmbe2.
          endif.


          clear lv_belnr.
          lv_belnr = ls_titems-belnr.

          if ls_titems-blart in lr_t023.

            read table lt_paytab with key bukrs = i_bukrs
                                    belnr = lv_belnr
                                    gjahr = ls_titems-budat+0(4) binary search.
            if sy-subrc eq 0 .
              write lt_paytab-vadat to ls_titems-pmdat dd/mm/yyyy .
****              modify t_items from ls_titems .
            endif .
          endif.

*------------------ekstara alanları burda yapıyorum bitis



          append ls_titems to t_items.

          add 1 to lv_tabix. clear: lls_bitems, ls_titems.

        endloop.
        "Standart Kalemler Seçildiyse
      elseif i_sitms eq 'X'.

        loop at lt_bitems into lls_bitems where  ( sp_gl_ind in lr_umskz or sp_gl_ind is initial )  and currency in lr_waers . "#EC CI_STDSEQ "  and reversal_doc is initial.
          add 1 to lv_lpix.

          if lv_lpix eq 1 and i_extrx eq 'X'.

            ls_rtitems-netwr = e_detail-dntwr.
            ls_rtitems-netnc = e_detail-dntnc.

          endif.

          move: lls_bitems-doc_no       to   ls_titems-belnr,
                lls_bitems-doc_date     to   ls_titems-bldat,
                lls_bitems-item_num     to   ls_titems-buzei,
                lls_bitems-sp_gl_ind    to   ls_titems-umskz,
                lls_bitems-pstng_date   to   ls_titems-budat,
                lls_bitems-doc_type     to   ls_titems-blart,
                lls_bitems-currency     to   ls_titems-waers,
                lls_bitems-ref_doc_no   to   ls_titems-xblnr,
                lls_bitems-comp_code    to   ls_titems-comp_code,
                lls_bitems-fisc_year    to   ls_titems-fisc_year,
                lls_bitems-customer     to   ls_titems-kunnr,
                lls_bitems-db_cr_ind    to   ls_titems-db_cr_ind,
                lls_bitems-item_text    to   ls_titems-text.

          read table lt_t003 with key blart = ls_titems-blart binary search.
          move lt_t003-ltext to ls_titems-ltext .

          if lls_bitems-bus_area  eq 'ISU' .

            ls_titems-hkont = lls_bitems-branch .
            ls_titems-belnr = lls_bitems-ref_key_1 .

            read table lt_t003k with key blart = ls_titems-blart binary search.
            move lt_t003k-ltext to ls_titems-ltext .

          endif.

          translate ls_titems-xblnr to upper case.
          shift ls_titems-xblnr left deleting leading space.
*                ls_titems-TEXT = 'Metin'.
          "odk acıklama dolduruyom
          read table lt_umskz assigning <ls_umskz2> with key umskz = lls_bitems-sp_gl_ind binary search.
          if sy-subrc = 0 .
            ls_titems-odktx = <ls_umskz2>-umtxt.
          else.
            read table lt_t074t assigning <ls_t074t2>  with key shbkz = lls_bitems-sp_gl_ind binary search.
            if sy-subrc = 0 .
              ls_titems-odktx = <ls_t074t2>-ltext.
            else.
              ls_titems-odktx =''.
            endif.
          endif.

          if lls_bitems-db_cr_ind eq 'H'.

            read table t_items into ls_rtitems index lv_tabix.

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

          elseif lls_bitems-db_cr_ind eq 'S'.

            read table t_items into ls_rtitems index lv_tabix.

*            move lls_bitems-amt_doccur to ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
            ls_temp = lls_bitems-amt_doccur.
            ls_leng = strlen( ls_temp ).
            ls_leng = ls_leng - 3.
            ls_titems-debit = ls_temp+0(ls_leng).



            move lls_bitems-lc_amount to ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]
            ls_temp = lls_bitems-lc_amount.
            ls_leng = strlen( ls_temp ).
            ls_leng = ls_leng - 3.
            ls_titems-debnc = ls_temp+0(ls_leng).

            ls_titems-netwr = ls_rtitems-netwr + ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
            ls_titems-netnc = ls_rtitems-netnc + ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]

          endif.

          if ls_titems-netwr lt 0.
            move 'H' to ls_titems-shkzg.
          elseif ls_titems-netwr gt 0.
            move 'S' to ls_titems-shkzg.
          endif.
*------------------ekstara alanları burda yapıyorum baslangic

          "belge başlık metni
          clear lv_belnr.
          lv_belnr = ls_titems-belnr.
          read table lt_beleg assigning <ls_bseg> with key bukrs = ls_titems-comp_code
                                                           belnr = lv_belnr
                                                          gjahr = ls_titems-fisc_year.

          if sy-subrc = 0 .
            ls_titems-bktxt = <ls_bseg>-bktxt.
            ls_titems-kursf = <ls_bseg>-kursf.
          endif.

          read table lt_t003 with key blart = ls_titems-blart binary search.
          move lt_t003-ltext to ls_titems-ltext .


          "vade anahesap numarası

          clear:ls_tzbseg.
          clear lv_belnr.
         lv_belnr = ls_titems-belnr.
          read table lt_tzbseg into ls_tzbseg with key belnr = lv_belnr gjahr = ls_titems-fisc_year umskz = ls_titems-umskz binary search.
          if ls_tzbseg is not initial .
            ls_titems-hkont = ls_tzbseg-hkont.
            ls_titems-zterm = ls_tzbseg-zterm.
            ls_titems-dmbe2 = ls_tzbseg-dmbe2.
          endif.

          clear lv_belnr.


          if ls_titems-blart in lr_t023.
            lv_belnr = ls_titems-belnr.
            read table lt_paytab with key bukrs = i_bukrs
                                    belnr = lv_belnr
                                    gjahr = ls_titems-budat+0(4) binary search.
            if sy-subrc eq 0 .
              write lt_paytab-vadat to ls_titems-pmdat dd/mm/yyyy .
****              modify t_items from ls_titems .
            endif .
          endif.

*------------------ekstara alanları burda yapıyorum bitis

          append ls_titems to t_items.

          add 1 to lv_tabix. clear: lls_bitems, ls_titems.

        endloop.

      endif.

      clear: lv_tabix, lv_lpix.


    elseif i_umscs ne 'X'.

      loop at lt_keyblnc into ls_keyblnc where sp_gl_ind not in lr_umskz and currency in lr_waers . "#EC CI_STDSEQ

        e_detail-dntwr = e_detail-dntwr + ls_keyblnc-t_curr_bal. "#EC CI_FLDEXT_OK[2610650]
        e_detail-dntnc = e_detail-dntnc + ls_keyblnc-lc_bal. "#EC CI_FLDEXT_OK[2610650]

      endloop.

      e_detail-waers = i_waers.
      if e_detail-dntwr lt 0.
        e_detail-shkzg = 'H'.
      elseif e_detail-dntwr gt 0.
        e_detail-shkzg = 'S'.
      endif.

      loop at lt_bitems into lls_bitems where sp_gl_ind not in lr_umskz and currency in lr_waers . "#EC CI_STDSEQ "  and reversal_doc is initial.

        add 1 to lv_lpix.

        if lv_lpix eq 1 and i_extrx eq 'X'.

          ls_rtitems-netwr = e_detail-dntwr.
          ls_rtitems-netnc = e_detail-dntnc.

        endif.

        move: lls_bitems-doc_no       to  ls_titems-belnr,
              lls_bitems-doc_date     to  ls_titems-bldat,
              lls_bitems-item_num     to  ls_titems-buzei,
              lls_bitems-sp_gl_ind    to  ls_titems-umskz,
              lls_bitems-pstng_date   to  ls_titems-budat,
              lls_bitems-doc_type     to  ls_titems-blart,
              lls_bitems-currency     to  ls_titems-waers,
              lls_bitems-ref_doc_no   to  ls_titems-xblnr,
              lls_bitems-item_text    to  ls_titems-text,
              lls_bitems-comp_code    to  ls_titems-comp_code,
              lls_bitems-fisc_year    to  ls_titems-fisc_year,
              lls_bitems-customer     to  ls_titems-kunnr,
              lls_bitems-db_cr_ind    to ls_titems-db_cr_ind,
              lls_bitems-db_cr_ind    to  ls_titems-shkzg.

        read table lt_t003 with key blart = ls_titems-blart binary search.
        move lt_t003-ltext to ls_titems-ltext .

        if lls_bitems-bus_area  eq 'ISU' .

          ls_titems-hkont = lls_bitems-branch .
          ls_titems-belnr = lls_bitems-ref_key_1 .

          read table lt_t003k with key blart = ls_titems-blart binary search.
          move lt_t003k-ltext to ls_titems-ltext .

        endif.

        translate ls_titems-xblnr to upper case.
        shift ls_titems-xblnr left deleting leading space.
*              ls_titems-TEXT = 'Metin'.
        "odk acıklama dolduruyom
        read table lt_umskz assigning <ls_umskz3> with key umskz = lls_bitems-sp_gl_ind binary search.
        if sy-subrc = 0 .
          ls_titems-odktx = <ls_umskz3>-umtxt.
        else.
          read table lt_t074t assigning <ls_t074t3>  with key shbkz = lls_bitems-sp_gl_ind binary search.
          if sy-subrc = 0.
            ls_titems-odktx = <ls_t074t3>-ltext.
          endif.
        endif.

        if lls_bitems-db_cr_ind eq 'H'.

          read table t_items into ls_rtitems index lv_tabix.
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

        elseif lls_bitems-db_cr_ind eq 'S'.

          read table t_items into ls_rtitems index lv_tabix.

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

        endif.

        if ls_titems-netwr lt 0.
          move 'H' to ls_titems-shkzg.
        elseif ls_titems-netwr gt 0.
          move 'S' to ls_titems-shkzg.
        endif.


*------------------ekstara alanları burda yapıyorum baslangic

        "belge başlık metni
        clear lv_belnr.
        lv_belnr = ls_titems-belnr.
        read table lt_beleg assigning <ls_bseg> with key bukrs = ls_titems-comp_code
                                                         belnr = lv_belnr
                                                        gjahr = ls_titems-fisc_year.

        if sy-subrc = 0 .
          ls_titems-bktxt = <ls_bseg>-bktxt.
          ls_titems-kursf = <ls_bseg>-kursf.
        endif.

        read table lt_t003 with key blart = ls_titems-blart binary search.
        move lt_t003-ltext to ls_titems-ltext .


        "vade anahesap numarası

        clear:ls_tzbseg.
        clear lv_belnr.
        lv_belnr = ls_titems-belnr.
        read table lt_tzbseg into ls_tzbseg with key belnr = lv_belnr gjahr = ls_titems-fisc_year umskz = ls_titems-umskz binary search.
        if ls_tzbseg is not initial .
          ls_titems-hkont = ls_tzbseg-hkont.
          ls_titems-zterm = ls_tzbseg-zterm.
          ls_titems-dmbe2 = ls_tzbseg-dmbe2.
        endif.


          clear lv_belnr.
          lv_belnr = ls_titems-belnr.
        if ls_titems-blart in lr_t023.
          read table lt_paytab with key bukrs = i_bukrs
                                  belnr = lv_belnr
                                  gjahr = ls_titems-budat+0(4) binary search.
          if sy-subrc eq 0 .
            write lt_paytab-vadat to ls_titems-pmdat dd/mm/yyyy .
****            modify t_items from ls_titems .
          endif .
        endif.

*------------------ekstara alanları burda yapıyorum bitis


        append ls_titems to t_items.

        add 1 to lv_tabix. clear: lls_bitems, ls_titems.

      endloop.

      clear: lv_tabix, lv_lpix.

    endif.

  elseif lv_umscn eq 0 or i_oitms ne 'X'.

    if i_umscs eq 'X'.

      loop at lt_keyblnc into ls_keyblnc where currency in lr_waers.  "#EC CI_STDSEQ

        e_detail-dntwr = e_detail-dntwr + ls_keyblnc-t_curr_bal. "#EC CI_FLDEXT_OK[2610650]
        e_detail-dntnc = e_detail-dntnc + ls_keyblnc-lc_bal. "#EC CI_FLDEXT_OK[2610650]

      endloop.

      e_detail-waers = i_waers.
      if e_detail-dntwr lt 0.
        e_detail-shkzg = 'H'.
      elseif e_detail-dntwr gt 0.
        e_detail-shkzg = 'S'.
      endif.

      loop at lt_bitems into lls_bitems where currency in lr_waers and sp_gl_ind is initial .  "#EC CI_STDSEQ " and reversal_doc is initial .

        add 1 to lv_lpix.

        if lv_lpix eq 1 and i_extrx eq 'X'.

          ls_rtitems-netwr = e_detail-dntwr. "#EC CI_FLDEXT_OK[2610650]
          ls_rtitems-netnc = e_detail-dntnc. "#EC CI_FLDEXT_OK[2610650]

        endif.

        move: lls_bitems-doc_no      to   ls_titems-belnr,
              lls_bitems-doc_date    to   ls_titems-bldat,
              lls_bitems-item_num     to  ls_titems-buzei,
              lls_bitems-sp_gl_ind   to   ls_titems-umskz,
              lls_bitems-pstng_date  to   ls_titems-budat,
              lls_bitems-doc_type    to   ls_titems-blart,
              lls_bitems-currency    to   ls_titems-waers,
              lls_bitems-ref_doc_no  to   ls_titems-xblnr,
              lls_bitems-item_text   to   ls_titems-text,
              lls_bitems-comp_code   to   ls_titems-comp_code,
              lls_bitems-fisc_year   to   ls_titems-fisc_year,
              lls_bitems-customer    to   ls_titems-kunnr,
              lls_bitems-db_cr_ind    to ls_titems-db_cr_ind,
              lls_bitems-db_cr_ind   to   ls_titems-shkzg.

        read table lt_t003 with key blart = ls_titems-blart binary search.
        move lt_t003-ltext to ls_titems-ltext .

        if lls_bitems-bus_area  eq 'ISU' .

          ls_titems-hkont = lls_bitems-branch .
          ls_titems-belnr = lls_bitems-ref_key_1 .

          read table lt_t003k with key blart = ls_titems-blart binary search.
          move lt_t003k-ltext to ls_titems-ltext .

        endif.

        translate ls_titems-xblnr to upper case.
        shift ls_titems-xblnr left deleting leading space.
*              ls_titems-TEXT = 'Metin'.
        "odk alanını doldurdum
        read table lt_umskz assigning <ls_umskz4> with key umskz = lls_bitems-sp_gl_ind binary search.
        if sy-subrc = 0 .
          ls_titems-odktx = <ls_umskz4>-umtxt.
        else.
          read table lt_t074t assigning <ls_t074t4>  with key shbkz = lls_bitems-sp_gl_ind binary search.
          if sy-subrc = 0 .
            ls_titems-odktx = <ls_t074t4>-ltext.
          else.
            ls_titems-odktx =''.
          endif.
        endif.

        if lls_bitems-db_cr_ind eq 'H'.

          read table t_items into ls_rtitems index lv_tabix.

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

        elseif lls_bitems-db_cr_ind eq 'S'.

          read table t_items into ls_rtitems index lv_tabix.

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

        endif.

        if ls_titems-netwr lt 0.
          move 'H' to ls_titems-shkzg.
        elseif ls_titems-netwr gt 0.
          move 'S' to ls_titems-shkzg.
        endif.


*------------------ekstara alanları burda yapıyorum baslangic

        "belge başlık metni

        clear lv_belnr.
        lv_belnr = ls_titems-belnr.
        read table lt_beleg assigning <ls_bseg> with key bukrs = ls_titems-comp_code
                                                         belnr = lv_belnr
                                                        gjahr = ls_titems-fisc_year.

        if sy-subrc = 0 .
          ls_titems-bktxt = <ls_bseg>-bktxt.
          ls_titems-kursf = <ls_bseg>-kursf.
        endif.

        read table lt_t003 with key blart = ls_titems-blart binary search.
        move lt_t003-ltext to ls_titems-ltext .


        "vade anahesap numarası

        clear:ls_tzbseg.
        clear lv_belnr.
        lv_belnr =  ls_titems-belnr.
        read table lt_tzbseg into ls_tzbseg with key belnr = lv_belnr gjahr = ls_titems-fisc_year umskz = ls_titems-umskz binary search.
        if ls_tzbseg is not initial .
          ls_titems-hkont = ls_tzbseg-hkont.
          ls_titems-zterm = ls_tzbseg-zterm.
        endif.

          clear lv_belnr.
        if ls_titems-blart in lr_t023.
          lv_belnr = ls_titems-belnr.
          read table lt_paytab with key bukrs = i_bukrs
                                  belnr = lv_belnr
                                  gjahr = ls_titems-budat+0(4) binary search.
          if sy-subrc eq 0 .
            write lt_paytab-vadat to ls_titems-pmdat dd/mm/yyyy .
***            modify t_items from ls_titems .
          endif .
        endif.

*------------------ekstara alanları burda yapıyorum bitis

        append ls_titems to t_items.

        add 1 to lv_tabix. clear: lls_bitems, ls_titems.

      endloop.

      clear: lv_tabix, lv_lpix.

    elseif i_umscs ne 'X'.

      loop at lt_keyblnc into ls_keyblnc where sp_gl_ind is initial and currency in lr_waers. "#EC CI_STDSEQ

        e_detail-dntwr = e_detail-dntwr + ls_keyblnc-t_curr_bal. "#EC CI_FLDEXT_OK[2610650]
        e_detail-dntnc = e_detail-dntnc + ls_keyblnc-lc_bal. "#EC CI_FLDEXT_OK[2610650]

      endloop.

      e_detail-waers = i_waers.
      if e_detail-dntwr lt 0.
        e_detail-shkzg = 'H'.
      elseif e_detail-dntwr gt 0.
        e_detail-shkzg = 'S'.
      endif.

      loop at lt_bitems into lls_bitems where sp_gl_ind is initial and currency in lr_waers .  "#EC CI_STDSEQ " and reversal_doc is initial .

        add 1 to lv_lpix.

        if lv_lpix eq 1 and i_extrx eq 'X'.

          ls_rtitems-netwr = e_detail-dntwr. "#EC CI_FLDEXT_OK[2610650]
          ls_rtitems-netnc = e_detail-dntnc. "#EC CI_FLDEXT_OK[2610650]

        endif.

        move: lls_bitems-doc_no       to   ls_titems-belnr,
              lls_bitems-doc_date     to   ls_titems-bldat,
              lls_bitems-item_num     to  ls_titems-buzei,
              lls_bitems-sp_gl_ind    to   ls_titems-umskz,
              lls_bitems-pstng_date   to   ls_titems-budat,
              lls_bitems-doc_type     to   ls_titems-blart,
              lls_bitems-currency     to   ls_titems-waers,
              lls_bitems-ref_doc_no   to   ls_titems-xblnr,
              lls_bitems-item_text    to   ls_titems-text,
              lls_bitems-comp_code    to   ls_titems-comp_code,
              lls_bitems-fisc_year    to   ls_titems-fisc_year,
              lls_bitems-customer     to   ls_titems-kunnr,
              lls_bitems-db_cr_ind    to ls_titems-db_cr_ind,
              lls_bitems-db_cr_ind    to   ls_titems-shkzg.


        read table lt_t003 with key blart = ls_titems-blart binary search.
        move lt_t003-ltext to ls_titems-ltext .

        if lls_bitems-bus_area  eq 'ISU' .

          ls_titems-hkont = lls_bitems-branch .
          ls_titems-belnr = lls_bitems-ref_key_1 .

          read table lt_t003k with key blart = ls_titems-blart binary search.
          move lt_t003k-ltext to ls_titems-ltext .

        endif.

        translate ls_titems-xblnr to upper case.
        shift ls_titems-xblnr left deleting leading space.

        read table lt_umskz assigning <ls_umskz5> with key umskz = lls_bitems-sp_gl_ind binary search.

        if sy-subrc = 0 .
          ls_titems-odktx = <ls_umskz5>-umtxt.
        else.
          read table lt_t074t assigning <ls_t074t5>  with key shbkz = lls_bitems-sp_gl_ind binary search.
          if sy-subrc = 0.
            ls_titems-odktx = <ls_t074t5>-ltext.
          else.
            ls_titems-odktx =''.
          endif.
        endif.

        if lls_bitems-db_cr_ind eq 'H'.

          read table t_items into ls_rtitems index lv_tabix.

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

        elseif lls_bitems-db_cr_ind eq 'S'.

          read table t_items into ls_rtitems index lv_tabix.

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

        endif.

        if ls_titems-netwr lt 0.
          move 'H' to ls_titems-shkzg.
        elseif ls_titems-netwr gt 0.
          move 'S' to ls_titems-shkzg.
        endif.


*------------------ekstara alanları burda yapıyorum baslangic

      clear lv_belnr.
      lv_belnr = ls_items-BELNR.
        "belge başlık metni
        read table lt_beleg assigning <ls_bseg> with key bukrs = ls_titems-comp_code
                                                         belnr = lv_belnr
                                                         gjahr = ls_titems-fisc_year.

        if sy-subrc = 0 .
          ls_titems-bktxt = <ls_bseg>-bktxt.
          ls_titems-kursf = <ls_bseg>-kursf.
        endif.

        read table lt_t003 with key blart = ls_titems-blart binary search.
        move lt_t003-ltext to ls_titems-ltext .


        "vade anahesap numarası

        clear:ls_tzbseg.
        clear lv_belnr.
        lv_belnr = ls_titems-belnr.
        read table lt_tzbseg into ls_tzbseg with key belnr = lv_belnr gjahr = ls_titems-fisc_year umskz = ls_titems-umskz binary search.
        if ls_tzbseg is not initial .
          ls_titems-hkont = ls_tzbseg-hkont.
          ls_titems-zterm = ls_tzbseg-zterm.
          ls_titems-dmbe2 = ls_tzbseg-dmbe2.
        endif.


          clear lv_belnr.
          lv_belnr = ls_titems-belnr.
        if ls_titems-blart in lr_t023.
          read table lt_paytab with key bukrs = i_bukrs
                                  belnr = lv_belnr
                                  gjahr = ls_titems-budat+0(4) binary search.
          if sy-subrc eq 0 .
            write lt_paytab-vadat to ls_titems-pmdat dd/mm/yyyy .
****            modify t_items from ls_titems .
          endif .
        endif.

*------------------ekstara alanları burda yapıyorum bitis
        append ls_titems to t_items.

        add 1 to lv_tabix. clear: lls_bitems, ls_titems.

      endloop.

      clear: lv_tabix, lv_lpix.

    endif.

  endif.

  "----------------------------------------------------------------------------"
  "-------------------listeyi düzenleme   -------------------------------------"
  "----------------------------------------------------------------------------"




  select  tplmx into lv_tplmx from zem_t005  up to 1 rows where bukrs eq i_bukrs .endselect.

  data lv_upb   type waers.
  if lv_tplmx eq 'X' and i_toplam = 'X' .
    perform subtotal tables t_items lt_keyblnc i_umskz
                     using  i_oitms lv_upb .

  endif .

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
  perform user_exit_account_name(zem_p000) using   'D'    "#EC PF_NUM_ARG
                                                    e_detail-kunnr
                                           changing e_detail-name1 .

endfunction.

