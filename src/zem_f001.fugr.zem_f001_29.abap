function zem_f001_29.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(I_LIFNR) TYPE  LIFNR OPTIONAL
*"     VALUE(I_UMSKZ) TYPE  ZEM_TT016 OPTIONAL
*"     VALUE(I_DATEFROM) LIKE  BAPI3008-FROM_DATE OPTIONAL
*"     VALUE(I_DATETO) LIKE  BAPI3008-TO_DATE OPTIONAL
*"     VALUE(I_WAERS) TYPE  WAERS OPTIONAL
*"     VALUE(I_UMSCS) TYPE  XFELD OPTIONAL
*"     VALUE(I_EXTRX) TYPE  XFELD OPTIONAL
*"     VALUE(I_SITMS) TYPE  ZEM_DE_040 OPTIONAL
*"     VALUE(I_OITMS) TYPE  ZEM_DE_041 OPTIONAL
*"     VALUE(I_MUSITEMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_GSBER) TYPE  GSBER OPTIONAL
*"     VALUE(T_FIELDS) TYPE  TIHTTPNVP OPTIONAL
*"     VALUE(I_LANG) TYPE  CHAR1 OPTIONAL
*"     VALUE(I_TOPLAM) TYPE  CHAR1 OPTIONAL
*"  EXPORTING
*"     VALUE(T_ITEMS) TYPE  ZEM_TT025
*"     VALUE(E_DETAIL) TYPE  ZEM_S027
*"     VALUE(E_KEYBL_VEN) TYPE  ZEM_TT047
*"----------------------------------------------------------------------

  ranges: lr_umskz for umskz     ,
          lr_waers for waers     ,
          lr_t023  for zem_t023-blart .


  data : begin of lt_paytab occurs 0 ,
           bukrs type bukrs,
           belnr type belnr_d,
           gjahr type gjahr,
           vadat type datum,
         end of lt_paytab .

  data : begin of lt_kna1 occurs 0 ,
           kunnr type kunnr,
         end of lt_kna1 .

  data : begin of lt_lfa1 occurs 0 ,
           lifnr type lifnr,
         end of lt_lfa1 .

  data : ls_bitems           type bapi3008_2,
         ls_bitems2          type bapi3008_2,
         lt_bitems           type table of bapi3008_2,
"         lt_bitems_main      type table of bapi3008_2,
         lt_bitems_tmp       type table of bapi3008_2,
         lt_bitems_tmp_main  type table of bapi3008_2,
         lt_musitms_main     type table of bapi3007_2,
         ls_musitms          type bapi3007_2,
         ls_keyblnc          type bapi3008_3,
         lt_keyblnc          type table of bapi3008_3,
         lt_keyblnc_tmp_main type table of bapi3008_3,
"         ls_keyblnc_tmp      type bapi3008_3,
         lt_muskbln_main     type table of bapi3007_3,
         ls_rtitems          type zem_s026,
         ls_umskz            type zem_s016,
         lv_umscn            type i,
         lv_cancellation     type c,
         lv_vkncol           type c,
         lv_tcknvkn          type char11,
         ls_fields           type ihttpnvp,
         ls_titems           type zem_s026,
         lv_tabix            type sy-tabix,
         lh_lifnr             type lifnr,
         lv_lpix             type sy-tabix,
         lv_tplmx            type zem_t005-tplmx,
"         ls_t005             type zem_t005,
         lv_upb_typ          type waers,
         lv_datefrom         type bapi3008-from_date,
         lv_now              type d,
         lv_tcode            type sytcode,
         lt_lifnr            type  zem_tt001 ,
         ls_lifnr             type ZEM_S001,
         begin of lt_t003 occurs 0,
           blart type blart,
           ltext type c length 50,
         end of lt_t003,
         lt_t003k            type table of tfk003t ,
         lt_t023             type table of zem_t023 ,
         ls_t023             type  zem_t023 ,
         lt_t049             type standard table of zem_t049,
         ls_t049             type zem_t049,
         lt_umskz            type standard table of zem_t024.

  data: begin of lt_t074t occurs 0,
          shbkz type umskz,
          ltext type c length 50,
        end of lt_t074t.


  data: ls_temp type string,
        ls_leng type i,
         lv_belnr type belnr_d.



  field-symbols : <ls_umskz1> like line of lt_umskz,
                  <ls_t074t1> like line of lt_t074t,
                  <ls_umskz2> like line of lt_umskz,
                  <ls_t074t2> like line of lt_t074t,
                  <ls_umskz3> like line of lt_umskz,
                  <ls_t074t3> like line of lt_t074t,
                  <ls_umskz4> like line of lt_umskz,
                  <ls_t074t4> like line of lt_t074t,
                  <ls_umskz5> like line of lt_umskz,
                  <ls_t074t5> like line of lt_t074t.



  select
    mandt
    BTYPE
    UMSKZ
    SPRAS
    UMTXT
     from zem_t024 into  table lt_umskz.
  select umskz as shbkz,
         umtxt as ltext
    from zem_t024
    into corresponding fields of table lt_t074t
    where btype = 'K'
      and spras = 'T'
    order by primary key.
  select MANDT
BUKRS
BTYPE
BLART
     from zem_t049 into table lt_t049
     where bukrs = i_bukrs and btype = 'K'.
*  select single * into ls_t005 from zem_t005 where bukrs = i_bukrs.   "#EC CI_ALL_FIELDS_NEEDED
                                              "#EC CI_ALL_FIELDS_NEEDED
  sort t_fields by name.
*ters kayıt tiki
  clear: ls_fields.
  read table t_fields into ls_fields with key name = 'ters' binary search.
  if  ls_fields-value is not initial.
    lv_cancellation = 'X'.
  endif.

*tckn vkn
  clear: ls_fields.
  read table t_fields into ls_fields with key name = 'tcknvkn' binary search.
  if  ls_fields-value is not initial.
    lv_tcknvkn = ls_fields-value.
  endif.

*ortak vkn tiki
  clear: ls_fields.
  read table t_fields into ls_fields with key name = 'vkncol' binary search.
  if  ls_fields-value is not initial.
    lv_vkncol = 'X'.
  endif.


  if i_waers is not initial.
    move 'I'  to lr_waers-sign.
    move 'EQ' to lr_waers-option.
    move i_waers to lr_waers-low.
    append lr_waers.
  endif.

  move i_datefrom to lv_now.
  lv_now = lv_now - 1.
  move lv_now to lv_datefrom.

  call function 'CONVERSION_EXIT_ALPHA_INPUT'
    exporting
      input  = i_lifnr
    importing
      output = lh_lifnr.

  if lh_lifnr is not initial .
    select single supplier as lifnr,
                  suppliername as name1,
                  taxnumber1 as stcd1,
                  taxnumber2 as stcd2,
                  country as land1,
                  supplierLanguage as spras
      from i_supplier
      where supplier eq @lh_lifnr
      into corresponding fields of @e_detail.
    select supplier as lifnr
      from i_supplier
      where supplier eq @lh_lifnr
      into corresponding fields of table @lt_lfa1.
  else .
    select single supplier as lifnr,
                  suppliername as name1,
                  taxnumber1 as stcd1,
                  taxnumber2 as stcd2,
                  country as land1,
                  supplierLanguage as spras
      from i_supplier
      where taxnumber2 eq @lv_tcknvkn
      into corresponding fields of @e_detail.
  endif .

if lt_t003k is not INITIAL.
  endif.


  if e_detail-spras is initial . e_detail-spras = 'T' . endif .

  select accountingdocumenttype     as blart,
         AccountingDocumentTypeName as ltext
    from i_accountingdocumenttypetext
    where language eq @e_detail-spras
    order by primary key
    into corresponding fields of table @lt_t003.
  select * from tfk003t into table lt_t003k where spras eq e_detail-spras order by primary key. "#EC CI_ALL_FIELDS_NEEDED

  if lv_tcknvkn is not initial . " VKN girilmişse ..
    select supplier as lifnr
      from i_supplier
      where taxnumber2 eq @lv_tcknvkn
      into corresponding fields of table @lt_lfa1.
    if i_musitems eq 'X'. " VKN de satıcı kalemleride istenmişse ..
      select customer as kunnr
        from i_customer
        where taxnumber2 eq @lv_tcknvkn
        into corresponding fields of table @lt_kna1.
    endif .
  endif .

  if lv_vkncol eq 'X' . " Ortak VKN girilmişse ..
    select single taxnumber2
      from i_supplier
      where supplier eq @lh_lifnr
      into @lv_tcknvkn.
    select supplier as lifnr
      from i_supplier
      where taxnumber2 eq @lv_tcknvkn
      into corresponding fields of table @lt_lfa1.

    if i_musitems eq 'X'. " VKN de satıcı kalemleride istenmişse ..
      select customer as kunnr
        from i_customer
        where taxnumber2 eq @lv_tcknvkn
        into corresponding fields of table @lt_kna1.
    endif .
  endif .

  if lv_tcknvkn is initial and lv_vkncol ne 'X' . " VKN'siz süreç ..
    lt_lfa1-lifnr = lh_lifnr .
    clear ls_lifnr.
    ls_lifnr-low = lh_lifnr.
    ls_lifnr-sign = 'I'.
    ls_lifnr-option = 'EQ'.
    append ls_lifnr to lt_lifnr.
    if i_musitems eq 'X'.
      select customer as kunnr
        from i_supplier
        where supplier eq @lh_lifnr
        into corresponding fields of table @lt_kna1.
    endif .
  endif .

if lt_lifnr is INITIAL.
  endif.



  "devir bakiyesi  tıklandıysa
  if i_extrx eq 'X'.

    loop at lt_lfa1 .


      call function 'BAPI_AP_ACC_GETKEYDATEBALANCE' "#EC CI_USAGE_OK[2628704]
        exporting
          companycode  = i_bukrs
          vendor       = lt_lfa1-lifnr
          keydate      = lv_datefrom
          balancespgli = 'X'
        tables
          keybalance   = lt_keyblnc_tmp_main.


      append lines of lt_keyblnc_tmp_main to lt_keyblnc .
      clear lt_keyblnc_tmp_main[] .

    endloop .



    "Eğer Müşteri Kalemleri Seçildiye ve Devir bakiyesi hesaplanıyorsa satıcıdan da devreden bakiye üstüne eklenir.
    if i_musitems eq 'X'.

      loop at lt_kna1 .

        call function 'BAPI_AR_ACC_GETKEYDATEBALANCE' "#EC CI_USAGE_OK[2628704]
          exporting
            companycode  = i_bukrs
            customer     = lt_kna1-kunnr
            keydate      = lv_datefrom
            balancespgli = 'X'
          tables
            keybalance   = lt_muskbln_main.


        append lines of lt_muskbln_main to lt_keyblnc. clear lt_muskbln_main.

      endloop .

    endif.



    "data lv_subitem type char1.

"    perform user_exit_transfer_balance(zem_p000)
                                              .


    if i_musitems eq 'X'.
      append lines of lt_muskbln_main to lt_keyblnc.
      clear lt_muskbln_main.
    endif.

  endif.




  loop at lt_lfa1 .




    clear:lt_bitems_tmp_main.

    call function 'BAPI_AP_ACC_GETSTATEMENT'  "#EC CI_USAGE_OK[2628704]
      exporting
        companycode = i_bukrs
        vendor      = lt_lfa1-lifnr
        date_from   = i_datefrom
        date_to     = i_dateto
      tables
        lineitems   = lt_bitems_tmp_main.

    append lines of lt_bitems_tmp_main[] to lt_bitems_tmp[].


    append lines of lt_bitems_tmp to lt_bitems .
    clear lt_bitems_tmp[] .

  endloop .



  if i_musitems eq 'X'.

    loop at lt_kna1 .



      call function 'BAPI_AR_ACC_GETSTATEMENT' "#EC CI_USAGE_OK[2628704]
        exporting
          companycode = i_bukrs
          customer    = lt_kna1-kunnr
          date_from   = i_datefrom
          date_to     = i_dateto
        tables
          lineitems   = lt_musitms_main.


FIELD-SYMBOLS:
  <fs_source> TYPE any,
  <fs_target> TYPE any.

LOOP AT lt_musitms_main INTO ls_musitms.
  CLEAR ls_bitems.

  " Dinamik olarak tüm alanları kopyala
  DO.
    ASSIGN COMPONENT sy-index OF STRUCTURE ls_musitms TO <fs_source>.
    ASSIGN COMPONENT sy-index OF STRUCTURE ls_bitems TO <fs_target>.
    IF sy-subrc <> 0.
      EXIT.
    ENDIF.
    <fs_target> = <fs_source>.
  ENDDO.

  " Kopyalanan satırı tabloya ekle
  APPEND ls_bitems TO lt_bitems.
ENDLOOP.

CLEAR lt_musitms_main[].

endloop.

  endif.



  "---------------------------------------listeyi duzenliyorum--------------------------------------------"



*- iş alanlı belgeleri siliyorum başlangıc..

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

    data ls_bitems_rev like ls_bitems .
    if ls_bitems_rev is not INITIAL.
      endif.
    loop at lt_bitems into ls_bitems where reversal_doc is not initial .  "#EC CI_STDSEQ
      loop at lt_bitems into ls_bitems_rev where doc_no eq ls_bitems-reversal_doc and fisc_year = ls_bitems-fisc_year.  "#EC CI_STDSEQ
        delete lt_bitems . exit .
      endloop .
      if sy-subrc eq 0 . delete lt_bitems . endif .
    endloop .
  endif .
  "ters kayıtlı belgeleri siliyorum



*  perform user_exit_vendor_extre_data(zem_p000) tables lt_bitems   "#EC PF_NUM_ARG
*                                                       t_fields
*                                                 using i_bukrs
*                                                       i_lifnr
*                                                       i_waers
*                                                       i_oitms
*                                                       i_datefrom
*                                                       i_dateto.



  select  * from zem_t004    into gs_t004 up to 1 rows. "#EC CI_NOORDER
  endselect.

  data : begin of lt_c occurs 0 ,
           waers type waers,
           wrbtr type p length 12 decimals 2,
           lwaer type waers,
           dmbtr type p length 12 decimals 2,
         end of lt_c .


*özel defter kebriri satırı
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

  data : lt_beleg type sorted table of ty_beleg with unique key bukrs belnr gjahr bktxt.

  field-symbols : <ls_bseg> type ty_beleg.


  data : begin of ls_mrm ,
           rebzg type belnr_d,
           rebzj type gjahr,
         end of ls_mrm .

  data lv_del type char1.


  "genel loop içine attım selectler iadere ama loop ları azaltırsak daha az dondu olur.
  "gelen kalemleri direk loop aldım bkpf ve bseg yukarda select atıyorum




  loop at lt_bitems into ls_bitems .


    clear:lv_del.

    if gs_t004-clear ne 'X' and ls_bitems-comp_code ne 'TR10' ."denkleştirme belgeleri

*      clear:<ls_bseg>.
      read table lt_beleg assigning <ls_bseg>  with key  bukrs = ls_bitems-comp_code
                                                      belnr = ls_bitems-doc_no
                                                      gjahr = ls_bitems-fisc_year.

      if sy-subrc = 0.
        lv_tcode = <ls_bseg>-tcode.
      else.
        continue.
      endif.


      case lv_tcode .
        when 'FB1K' or 'FB1S'.
          if ls_bitems-clr_doc_no is not initial .
            if ls_bitems-currency ne 'TRY' .

              if ls_bitems-db_cr_ind eq 'H' .
                ls_bitems-lc_amount  = ls_bitems-lc_amount  * -1 .
                ls_bitems-amt_doccur = ls_bitems-amt_doccur * -1 .
              endif .

              move : ls_bitems-currency   to lt_c-waers ,
                     ls_bitems-loc_currcy to lt_c-lwaer ,
                     ls_bitems-lc_amount  to lt_c-dmbtr , "#EC CI_FLDEXT_OK[2610650]
                     ls_bitems-amt_doccur to lt_c-wrbtr . "#EC CI_FLDEXT_OK[2610650]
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
        when 'MR8M' .
          clear :  ls_mrm.
          select single invoicereference           as rebzg,
                        invoicereferencefiscalyear as rebzj
            from i_operationalacctgdocitem
            where companycode        eq @ls_bitems-comp_code
              and accountingdocument eq @ls_bitems-doc_no
              and fiscalyear         eq @ls_bitems-fisc_year
              and financialaccounttype eq 'K'
            into corresponding fields of @ls_mrm.

          if sy-subrc eq 0 .
            delete lt_bitems .
            if sy-subrc = '0'.
              lv_del = 'X'.
            endif.
            delete lt_bitems where comp_code eq ls_bitems-comp_code "#EC CI_STDSEQ
                             and   doc_no eq ls_mrm-rebzg
                             and   fisc_year eq ls_mrm-rebzj .
            if sy-subrc = '0'.
              lv_del = 'X'.
            endif.

          endif .
      endcase .

    endif.

    if  lv_del ne 'X'.
      move : ls_bitems-comp_code to lt_paytab-bukrs ,
             ls_bitems-doc_no    to lt_paytab-belnr ,
             ls_bitems-fisc_year to lt_paytab-gjahr .

      lt_paytab-vadat = ls_bitems-bline_date + ls_bitems-dsct_days1 .

      append lt_paytab .

    endif.

  endloop .

  "----------------------------------------------------------------------------"
  "-------------------listeyi select      -------------------------------------"
  "----------------------------------------------------------------------------"

**********************************************************************
  types : begin of ty_zbseg,
*            lifnr type lifnr,
            belnr type belnr_d,
            gjahr type gjahr,
            umskz type umskz,
            hkont type saknr,
            zterm type dzterm,
            dmbe2 type p length 12 decimals 2,
*            koart type bseg-koart,
          end of ty_zbseg.

  data : lt_zbseg type standard table of ty_zbseg,
         ls_zbseg type ty_zbseg.

  data ltr_items_belnr type range of zem_s026-belnr.

  data ls_items_belnr  like line of ltr_items_belnr.

  data: lltr_items_belnr_buffer type range of zem_s026-belnr,
        ls_items              type zem_s026,
        lt_items_fisc_year    type range of zem_s026-fisc_year,
        ls_items_fisc_year    like line of lt_items_fisc_year,
        lt_items_umskz        type range of zem_s026-umskz,
        ls_items_umskz        like line of lt_items_umskz,
        lt_items_lifnr        type range of zem_s026-lifnr,
        ls_items_lifnr        like line of lt_items_lifnr.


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
    ls_items_lifnr-low    = ls_items-lifnr.
    ls_items_lifnr-sign   = 'I'.
    ls_items_lifnr-option = 'EQ'.

    append ls_items_belnr to ltr_items_belnr.
    append ls_items_fisc_year to lt_items_fisc_year.
    append ls_items_umskz to lt_items_umskz.
    append ls_items_lifnr to lt_items_lifnr.
  endloop.

  sort ltr_items_belnr descending by low.
  delete adjacent duplicates from ltr_items_belnr.
  sort lt_items_fisc_year descending by low.
  delete adjacent duplicates from lt_items_fisc_year.
  sort lt_items_umskz descending by low.
  delete adjacent duplicates from lt_items_umskz.
  sort lt_items_lifnr descending by low.
  delete adjacent duplicates from lt_items_lifnr.

  data: lt_bitems_belnr type range of bapi3008_2-doc_no,
"        ls_zem_bitems            type bapi3008_2,
"        lt_zem_bitems_belnr      type range of bapi3008_2-doc_no,
        lt_bitems_belnr_bs   type range of bapi3008_2-doc_no,
        ls_bitems_belnr      like line of lt_bitems_belnr,
        lt_bitems_bukrs      type range of bapi3008_2-comp_code,
        ls_bitems_bukrs      like line of lt_bitems_bukrs,
        lt_bitems_gjahr      type range of bapi3008_2-fisc_year,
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



  if t_items is not initial.
    lt_bitems_belnr_bs[] = lt_bitems_belnr[] .
    do.
      clear lltr_items_belnr_buffer.
      append lines of ltr_items_belnr[] from 1 to 3000 to lltr_items_belnr_buffer[].
      if lltr_items_belnr_buffer[] is initial.
        exit.
      endif.
      select accountingdocument          as belnr,
             fiscalyear                  as gjahr,
             specialglcode               as umskz,
             glaccount                   as hkont,
             paymentterms                as zterm,
             amountinsecondlocalcurrency as dmbe2
        from i_operationalacctgdocitem
        appending corresponding fields of table @lt_zbseg
        where companycode        eq @i_bukrs
          and accountingdocument in @lltr_items_belnr_buffer
          and fiscalyear         in @lt_items_fisc_year
          and specialglcode      in @lt_items_umskz
          and ( supplier in @lt_items_lifnr or financialaccounttype eq 'D' or financialaccounttype eq 'K' ).
      delete ltr_items_belnr from 1 to 3000.
    enddo.
    do.
      clear lltr_items_belnr_buffer.
      append lines of lt_bitems_belnr_bs[] from 1 to 3000 to lltr_items_belnr_buffer[].
      if lltr_items_belnr_buffer[] is initial.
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
      delete lt_bitems_belnr_bs from 1 to 3000.
    enddo.

  endif.

  select mandt blart from zem_t023 into table lt_t023
    where blart is not initial
    order by primary key.

  loop at lt_t023 into ls_t023.
    lr_t023-sign = 'I' .
    lr_t023-option = 'EQ' .
    lr_t023-low = ls_t023-blart .
    append lr_t023 .
  endloop .

  sort lt_umskz  by umskz.
  sort lt_t074t  by shbkz.
  sort lt_t003   by blart.
  sort lt_zbseg  by belnr gjahr umskz.
  sort lt_paytab by bukrs belnr gjahr.

  "----------------------------------------------------------------------------"
  "-------------------listeyi select      -------------------------------------"
  "----------------------------------------------------------------------------"


******ab kayıtlarını atıyoruz baskangıc
  read table lt_bitems into ls_bitems2 index 1 .
  loop at lt_c .
    move : ls_bitems2-comp_code to ls_bitems-comp_code ,
           ls_bitems2-vendor    to ls_bitems-vendor ,
           i_dateto             to ls_bitems-pstng_date ,
           i_dateto             to ls_bitems-doc_date   ,
           'AB'                 to ls_bitems-doc_type   ,
           'Kur Farkı'          to ls_bitems-item_text   ,
           lt_c-waers           to ls_bitems-currency     ,
           lt_c-lwaer           to ls_bitems-loc_currcy   ,
           lt_c-dmbtr           to ls_bitems-lc_amount    , "#EC CI_FLDEXT_OK[2610650]
           lt_c-wrbtr           to ls_bitems-amt_doccur   . "#EC CI_FLDEXT_OK[2610650]

    if lt_c-dmbtr lt 0 .
      ls_bitems-db_cr_ind = 'H' .
      ls_bitems-lc_amount  = ls_bitems-lc_amount  * -1 .
      ls_bitems-amt_doccur = ls_bitems-amt_doccur * -1 .
    else .
      ls_bitems-db_cr_ind = 'S' .
    endif .

    append ls_bitems to lt_bitems .

  endloop.
  clear:ls_bitems2.

******ab kayıtlarını atıyoruz bitis

  lv_tabix = 0.
  lv_lpix  = 0.
"  data lv_aratop_v type zem_de_215.
  "odk tıklandımı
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

    "odk harç-değil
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

        loop at lt_bitems into ls_bitems where sp_gl_ind in lr_umskz and currency in lr_waers . "#EC CI_STDSEQ      " and reversal_doc is initial.

          add 1 to lv_lpix.
          "devir bakiyesi seçildiyse
          if lv_lpix eq 1 and i_extrx eq 'X'.

            ls_rtitems-netwr = e_detail-dntwr.
            ls_rtitems-netnc = e_detail-dntnc.

          endif.

          move: ls_bitems-doc_no      to  ls_titems-belnr,
                ls_bitems-doc_date    to  ls_titems-bldat,
                ls_bitems-sp_gl_ind   to  ls_titems-umskz,
                ls_bitems-pstng_date  to  ls_titems-budat,
                ls_bitems-doc_type    to  ls_titems-blart,
                ls_bitems-currency    to  ls_titems-waers,
                ls_bitems-ref_doc_no  to  ls_titems-xblnr,
                ls_bitems-comp_code   to  ls_titems-comp_code,
                ls_bitems-fisc_year   to  ls_titems-fisc_year,
                ls_bitems-vendor      to  ls_titems-lifnr,
                ls_bitems-db_cr_ind   to  ls_titems-db_cr_ind,
                ls_bitems-item_text   to  ls_titems-text.
          "odk acıklama dolduruyom
          read table lt_umskz assigning <ls_umskz1> with key umskz = ls_bitems-sp_gl_ind binary search.
          if sy-subrc = 0 .
            ls_titems-odktx = <ls_umskz1>-umtxt.
          else.
            read table lt_t074t assigning <ls_t074t1>  with key shbkz = ls_bitems-sp_gl_ind binary search.
            if sy-subrc = 0 .
              ls_titems-odktx = <ls_t074t1>-ltext.
            else.
              ls_titems-odktx =''.
            endif.
          endif.


          if ls_bitems-db_cr_ind eq 'H'.

            read table t_items into ls_rtitems index lv_tabix.

*            move ls_bitems-amt_doccur    to ls_titems-credt.
*            move ls_bitems-lc_amount  to ls_titems-crenc. "#EC CI_FLDEXT_OK[2610650]

            ls_temp = ls_bitems-amt_doccur.
            ls_leng = strlen( ls_temp ).
            ls_leng = ls_leng - 3.
            ls_titems-credt = ls_temp+0(ls_leng).

            ls_temp = ls_bitems-lc_amount.
            ls_leng = strlen( ls_temp ).
            ls_leng = ls_leng - 3.
            ls_titems-crenc = ls_temp+0(ls_leng).


            ls_titems-netwr = ls_rtitems-netwr + ( ls_titems-credt * ( -1 ) ). "#EC CI_FLDEXT_OK[2610650]
            ls_titems-netnc = ls_rtitems-netnc + ( ls_titems-crenc * ( -1 ) ). "#EC CI_FLDEXT_OK[2610650]

          elseif ls_bitems-db_cr_ind eq 'S'.

            read table t_items into ls_rtitems index lv_tabix.

*            move ls_bitems-amt_doccur to ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
            ls_temp = ls_bitems-amt_doccur.
            ls_leng = strlen( ls_temp ).
            ls_leng = ls_leng - 3.
            ls_titems-debit = ls_temp+0(ls_leng).
*            move ls_bitems-lc_amount  to ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]
            ls_temp = ls_bitems-lc_amount.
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

          "belge başlık metni
          clear lv_belnr.
          lv_belnr = ls_titems-belnr.
          read table lt_beleg assigning <ls_bseg>  with key   bukrs = ls_titems-comp_code
                                                      belnr = lv_belnr
                                                      gjahr = ls_titems-fisc_year.

          if sy-subrc = 0 .
            ls_titems-bktxt = <ls_bseg>-bktxt.
            ls_titems-kursf = <ls_bseg>-kursf.
          endif.

          read table lt_t003 with key blart = ls_titems-blart binary search.
          move lt_t003-ltext to ls_titems-ltext .


          "vade anahesap numarası

          clear:ls_zbseg.
          clear lv_belnr.
          lv_belnr = ls_titems-belnr.
          read table lt_zbseg into ls_zbseg with key belnr = lv_belnr gjahr = ls_titems-fisc_year umskz = ls_titems-umskz binary search.
          if ls_zbseg is not initial .
            ls_titems-hkont = ls_zbseg-hkont.
            ls_titems-zterm = ls_zbseg-zterm.
            ls_titems-dmbe2 = ls_zbseg-dmbe2.
          endif.

          clear lv_belnr.
          lv_belnr = ls_titems-belnr.

          if ls_titems-blart in lr_t023.
            read table lt_paytab with key bukrs = i_bukrs
                                          belnr = lv_belnr
                                          gjahr = ls_titems-budat+0(4) binary search.
            if sy-subrc eq 0 .
              write lt_paytab-vadat to ls_titems-pmdat dd/mm/yyyy ..
            endif .
          endif.


*------------------ekstara alanları burda yapıyorum bitsi


          append ls_titems to t_items.

          add 1 to lv_tabix. clear: ls_bitems, ls_titems.

        endloop.
        "Standart Kalemler Seçildiyse
      elseif i_sitms eq 'X'.

        loop at lt_bitems into ls_bitems where sp_gl_ind in lr_umskz and currency in lr_waers . "#EC CI_STDSEQ "  and reversal_doc is initial .
          add 1 to lv_lpix.

          if lv_lpix eq 1 and i_extrx eq 'X'.

            ls_rtitems-netwr = e_detail-dntwr.
            ls_rtitems-netnc = e_detail-dntnc.

          endif.

          move: ls_bitems-doc_no      to  ls_titems-belnr,
                ls_bitems-doc_date    to  ls_titems-bldat,
                ls_bitems-sp_gl_ind   to  ls_titems-umskz,
                ls_bitems-pstng_date  to  ls_titems-budat,
                ls_bitems-doc_type    to  ls_titems-blart,
                ls_bitems-currency    to  ls_titems-waers,
                ls_bitems-ref_doc_no  to  ls_titems-xblnr,
                ls_bitems-comp_code   to  ls_titems-comp_code,
                ls_bitems-fisc_year   to  ls_titems-fisc_year,
                ls_bitems-vendor      to  ls_titems-lifnr,
                ls_bitems-db_cr_ind   to ls_titems-db_cr_ind,
                ls_bitems-item_text   to  ls_titems-text.


          "odk acıklama dolduruyom
          read table lt_umskz assigning <ls_umskz2> with key umskz = ls_bitems-sp_gl_ind binary search.
          if sy-subrc = 0 .
            ls_titems-odktx = <ls_umskz2>-umtxt.
          else.
            read table lt_t074t assigning <ls_t074t2>  with key shbkz = ls_bitems-sp_gl_ind binary search.
            if sy-subrc = 0 .
              ls_titems-odktx = <ls_t074t2>-ltext.
            else.
              ls_titems-odktx =''.
            endif.
          endif.


          if ls_bitems-db_cr_ind eq 'H'.

            read table t_items into ls_rtitems index lv_tabix.

*            move ls_bitems-amt_doccur to ls_titems-credt.             "#EC CI_FLDEXT_OK[2610650]
*            move ls_bitems-lc_amount  to ls_titems-crenc. "#EC CI_FLDEXT_OK[2610650]


            ls_temp = ls_bitems-amt_doccur.
            ls_leng = strlen( ls_temp ).
            ls_leng = ls_leng - 3.
            ls_titems-credt = ls_temp+0(ls_leng).

            ls_temp = ls_bitems-lc_amount.
            ls_leng = strlen( ls_temp ).
            ls_leng = ls_leng - 3.
            ls_titems-crenc = ls_temp+0(ls_leng).

            ls_titems-netwr = ls_rtitems-netwr + ( ls_titems-credt *  ( -1 )  ). "#EC CI_FLDEXT_OK[2610650]
            ls_titems-netnc = ls_rtitems-netnc + ( ls_titems-crenc *  ( -1 )  ). "#EC CI_FLDEXT_OK[2610650]

          elseif ls_bitems-db_cr_ind eq 'S'.

            read table t_items into ls_rtitems index lv_tabix.

*            move ls_bitems-amt_doccur to ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
*            move ls_bitems-lc_amount to ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]


            ls_temp = ls_bitems-amt_doccur.
            ls_leng = strlen( ls_temp ).
            ls_leng = ls_leng - 3.
            ls_titems-debit = ls_temp+0(ls_leng).

            ls_temp = ls_bitems-lc_amount.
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



          "ekstara alanları burda yapıyorum

          "belge başlık metni
          clear lv_belnr.
          lv_belnr = ls_titems-belnr.
          read table lt_beleg assigning <ls_bseg>  with key   bukrs = ls_titems-comp_code
                                                      belnr = lv_belnr
                                                      gjahr = ls_titems-fisc_year.

          if sy-subrc = 0 .
            ls_titems-bktxt = <ls_bseg>-bktxt.
            ls_titems-kursf = <ls_bseg>-kursf.
          endif.

          read table lt_t003 with key blart = ls_titems-blart binary search.
          move lt_t003-ltext to ls_titems-ltext .


          "vade anahesap numarası

          clear:ls_zbseg.
          clear lv_belnr.
          lv_belnr = ls_titems-belnr.
          read table lt_zbseg into ls_zbseg with key belnr = lv_belnr gjahr = ls_titems-fisc_year umskz = ls_titems-umskz binary search.
          if ls_zbseg is not initial .
            ls_titems-hkont = ls_zbseg-hkont.
            ls_titems-zterm = ls_zbseg-zterm.
            ls_titems-dmbe2 = ls_zbseg-dmbe2.
          endif.

          clear lv_belnr.
          lv_belnr = ls_titems-belnr.

          if ls_titems-blart in lr_t023.
            read table lt_paytab with key bukrs = i_bukrs   "#EC CI_STDSEQ
                                    belnr = lv_belnr
                                    gjahr = ls_titems-budat+0(4) .
            if sy-subrc eq 0 .
              write lt_paytab-vadat to ls_titems-pmdat dd/mm/yyyy .
            endif .
          endif.

          "ekstara alanları burda yapıyorum

          append ls_titems to t_items.

          add 1 to lv_tabix.
          clear: ls_bitems, ls_titems.

        endloop.

      endif.


      clear: lv_tabix, lv_lpix.

      "odk harç-değil
    elseif i_umscs ne 'X'.

      loop at lt_keyblnc into ls_keyblnc where sp_gl_ind not in lr_umskz and currency in lr_waers.  "#EC CI_STDSEQ

        e_detail-dntwr = e_detail-dntwr + ls_keyblnc-t_curr_bal. "#EC CI_FLDEXT_OK[2610650]
        e_detail-dntnc = e_detail-dntnc + ls_keyblnc-lc_bal. "#EC CI_FLDEXT_OK[2610650]

***        clear:lv_aratop_v.
***        ls_temp = ls_keyblnc-t_curr_bal.
***        ls_leng = strlen( ls_temp ).
***        ls_leng = ls_leng - 3.
***        lv_aratop_v = ls_temp+0(ls_leng).
***        e_detail-dntwr = e_detail-dntwr + lv_aratop_v. "#EC CI_FLDEXT_OK[2610650]
***
***
***        clear:lv_aratop_v.
***        ls_temp = ls_bitems-lc_amount.
***        ls_leng = strlen( ls_temp ).
***        ls_leng = ls_leng - 3.
***        lv_aratop_v = ls_temp+0(ls_leng).
***
***        e_detail-dntnc = e_detail-dntnc + lv_aratop_v. "#EC CI_FLDEXT_OK[2610650]


      endloop.

      e_detail-waers = i_waers.
      if e_detail-dntwr lt 0.
        e_detail-shkzg = 'H'.
      elseif e_detail-dntwr gt 0.
        e_detail-shkzg = 'S'.
      endif.

      loop at lt_bitems into ls_bitems where sp_gl_ind not in lr_umskz and currency in lr_waers . "#EC CI_STDSEQ " and reversal_doc is initial.

        add 1 to lv_lpix.
        "devir bakiyesi  tıklandıysa
        if lv_lpix eq 1 and i_extrx eq 'X'.

          ls_rtitems-netwr = e_detail-dntwr.
          ls_rtitems-netnc = e_detail-dntnc.

        endif.

        move: ls_bitems-doc_no      to  ls_titems-belnr,
              ls_bitems-doc_date    to  ls_titems-bldat,
              ls_bitems-sp_gl_ind   to  ls_titems-umskz,
              ls_bitems-pstng_date  to  ls_titems-budat,
              ls_bitems-doc_type    to  ls_titems-blart,
              ls_bitems-currency    to  ls_titems-waers,
              ls_bitems-ref_doc_no  to  ls_titems-xblnr,
              ls_bitems-item_text   to  ls_titems-text,
              ls_bitems-comp_code   to  ls_titems-comp_code,
              ls_bitems-fisc_year   to  ls_titems-fisc_year,
              ls_bitems-vendor      to  ls_titems-lifnr,
              ls_bitems-db_cr_ind   to  ls_titems-db_cr_ind,
              ls_bitems-db_cr_ind   to  ls_titems-shkzg.

*              ls_titems-TEXT = '3333'.
        "odk acıklama dolduruyom
        read table lt_umskz assigning <ls_umskz3> with key umskz = ls_bitems-sp_gl_ind binary search.
        if sy-subrc = 0 .
          ls_titems-odktx = <ls_umskz3>-umtxt.
        else.
          read table lt_t074t assigning <ls_t074t3>  with key shbkz = ls_bitems-sp_gl_ind binary search.
          if sy-subrc = 0.
            ls_titems-odktx = <ls_t074t3>-ltext.
          endif.
        endif.

        if ls_bitems-db_cr_ind eq 'H'.

          read table t_items into ls_rtitems index lv_tabix.

*          move ls_bitems-amt_doccur          "#EC CI_FLDEXT_OK[2610650]
*           to ls_titems-credt.               "#EC CI_FLDEXT_OK[2610650]
*          move ls_bitems-lc_amount  to ls_titems-crenc. "#EC CI_FLDEXT_OK[2610650]
*


          ls_temp = ls_bitems-amt_doccur.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-credt = ls_temp+0(ls_leng).

          ls_temp = ls_bitems-lc_amount.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-crenc = ls_temp+0(ls_leng).



          ls_titems-netwr = ls_rtitems-netwr + ( ls_titems-credt * ( -1 ) ). "#EC CI_FLDEXT_OK[2610650]
          ls_titems-netnc = ls_rtitems-netnc + ( ls_titems-crenc * ( -1 ) ). "#EC CI_FLDEXT_OK[2610650]

        elseif ls_bitems-db_cr_ind eq 'S'.

          read table t_items into ls_rtitems index lv_tabix.

*          move ls_bitems-a<mt_doccur to ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
*          move ls_bitems-lc_amount to ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]

          ls_temp = ls_bitems-amt_doccur.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-debit = ls_temp+0(ls_leng).

          ls_temp = ls_bitems-lc_amount.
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



        "ekstara alanları burda yapıyorum
       clear lv_belnr.
        lv_belnr = ls_titems-belnr.
        "belge başlık metni
        read table lt_beleg assigning <ls_bseg>  with key   bukrs = ls_titems-comp_code
                                                    belnr = lv_belnr
                                                    gjahr = ls_titems-fisc_year.

        if sy-subrc = 0 .
          ls_titems-bktxt = <ls_bseg>-bktxt.
          ls_titems-kursf = <ls_bseg>-kursf.
        endif.

        read table lt_t003 with key blart = ls_titems-blart . "#EC CI_STDSEQ
        move lt_t003-ltext to ls_titems-ltext .


        "vade anahesap numarası

        clear:ls_zbseg, lv_belnr.
        lv_belnr = ls_titems-belnr.
        read table lt_zbseg into ls_zbseg with key belnr = lv_belnr gjahr = ls_titems-fisc_year umskz = ls_titems-umskz binary search.
        if ls_zbseg is not initial .
          ls_titems-hkont = ls_zbseg-hkont.
          ls_titems-zterm = ls_zbseg-zterm.
          ls_titems-dmbe2 = ls_zbseg-dmbe2.
        endif.


        clear lv_belnr.

        if ls_titems-blart in lr_t023.
          lv_belnr = ls_titems-belnr.
          read table lt_paytab with key bukrs = i_bukrs
                                  belnr = lv_belnr
                                  gjahr = ls_titems-budat+0(4) binary search.
          if sy-subrc eq 0 .
            write lt_paytab-vadat to ls_titems-pmdat dd/mm/yyyy .
          endif .
        endif.



        "ekstara alanları burda yapıyorum

        append ls_titems to t_items.

        add 1 to lv_tabix. clear: ls_bitems, ls_titems.

      endloop.

      clear: lv_tabix, lv_lpix.

    endif.
    "odk tıklandımadıysa
  elseif lv_umscn eq 0 or i_oitms ne 'X'.
    "odk harç-değil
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

      loop at lt_bitems into ls_bitems where currency in lr_waers and sp_gl_ind is initial .  "#EC CI_STDSEQ " and reversal_doc is initial .

        add 1 to lv_lpix.
        "devir bakiyesi  tıklandıysa
        if lv_lpix eq 1 and i_extrx eq 'X'.

          ls_rtitems-netwr = e_detail-dntwr.
          ls_rtitems-netnc = e_detail-dntnc.

        endif.

        move: ls_bitems-doc_no      to ls_titems-belnr,
              ls_bitems-doc_date    to ls_titems-bldat,
              ls_bitems-sp_gl_ind   to ls_titems-umskz,
              ls_bitems-pstng_date  to ls_titems-budat,
              ls_bitems-doc_type    to ls_titems-blart,
              ls_bitems-currency    to ls_titems-waers,
              ls_bitems-ref_doc_no  to ls_titems-xblnr,
              ls_bitems-item_text   to ls_titems-text,
              ls_bitems-comp_code   to ls_titems-comp_code,
              ls_bitems-fisc_year   to ls_titems-fisc_year,
              ls_bitems-vendor      to ls_titems-lifnr,
              ls_bitems-db_cr_ind   to ls_titems-db_cr_ind,
              ls_bitems-db_cr_ind   to ls_titems-shkzg.

        "odk alanını doldurdum
        read table lt_umskz assigning <ls_umskz4> with key umskz = ls_bitems-sp_gl_ind binary search.
        if sy-subrc = 0 .
          ls_titems-odktx = <ls_umskz4>-umtxt.
        else.
          read table lt_t074t assigning <ls_t074t4>  with key shbkz = ls_bitems-sp_gl_ind binary search.
          if sy-subrc = 0 .
            ls_titems-odktx = <ls_t074t4>-ltext.
          else.
            ls_titems-odktx =''.
          endif.
        endif.

        if ls_bitems-db_cr_ind eq 'H'.

          read table t_items into ls_rtitems index lv_tabix.

*          move ls_bitems-amt_doccur          "#EC CI_FLDEXT_OK[2610650]
*           to ls_titems-credt.               "#EC CI_FLDEXT_OK[2610650]
*          move ls_bitems-lc_amount to ls_titems-crenc. "#EC CI_FLDEXT_OK[2610650]


          ls_temp = ls_bitems-amt_doccur.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-credt = ls_temp+0(ls_leng).

          ls_temp = ls_bitems-lc_amount.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-crenc = ls_temp+0(ls_leng).


          ls_titems-netwr = ls_rtitems-netwr + ( ls_titems-credt * ( -1 ) ). "#EC CI_FLDEXT_OK[2610650]
          ls_titems-netnc = ls_rtitems-netnc + ( ls_titems-crenc * ( -1 ) ). "#EC CI_FLDEXT_OK[2610650]


        elseif ls_bitems-db_cr_ind eq 'S'.

          read table t_items into ls_rtitems index lv_tabix.

*          move ls_bitems-amt_doccur to ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
*          move ls_bitems-lc_amount to ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]

          ls_temp = ls_bitems-amt_doccur.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-debit = ls_temp+0(ls_leng).

          ls_temp = ls_bitems-lc_amount.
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

        "ekstara alanları burda yapıyorum

        "belge başlık metni
        clear lv_belnr.
        lv_belnr = ls_titems-belnr.
        read table lt_beleg assigning <ls_bseg>  with key   bukrs = ls_titems-comp_code
                                                    belnr = lv_belnr
                                                    gjahr = ls_titems-fisc_year.

        if sy-subrc = 0 .
          ls_titems-bktxt = <ls_bseg>-bktxt.
          ls_titems-kursf = <ls_bseg>-kursf.
        endif.

        read table lt_t003 with key blart = ls_titems-blart . "#EC CI_STDSEQ
        move lt_t003-ltext to ls_titems-ltext .


        "vade anahesap numarası
        clear lv_belnr.
        lv_belnr = ls_titems-belnr.
        clear:ls_zbseg.
        read table lt_zbseg into ls_zbseg with key belnr = lv_belnr gjahr = ls_titems-fisc_year umskz = ls_titems-umskz binary search.
        if ls_zbseg is not initial .
          ls_titems-hkont = ls_zbseg-hkont.
          ls_titems-zterm = ls_zbseg-zterm.
          ls_titems-dmbe2 = ls_zbseg-dmbe2.
        endif.


        clear lv_belnr.
        lv_belnr = ls_titems-belnr.
        if ls_titems-blart in lr_t023.
          read table lt_paytab with key bukrs = i_bukrs
                                  belnr = lv_belnr
                                  gjahr = ls_titems-budat+0(4) binary search.
          if sy-subrc eq 0 .
            write lt_paytab-vadat to ls_titems-pmdat dd/mm/yyyy .
          endif .
        endif.




        "ekstara alanları burda yapıyorum

        append ls_titems to t_items.

        add 1 to lv_tabix. clear: ls_bitems, ls_titems.

      endloop.

      clear: lv_tabix, lv_lpix.
      "odk harç-değil
    elseif i_umscs ne 'X'.

      loop at lt_keyblnc into ls_keyblnc where sp_gl_ind is initial and currency in lr_waers. "#EC CI_STDSEQ
***
        e_detail-dntwr = e_detail-dntwr + ls_keyblnc-t_curr_bal. "#EC CI_FLDEXT_OK[2610650]
        e_detail-dntnc = e_detail-dntnc + ls_keyblnc-lc_bal. "#EC CI_FLDEXT_OK[2610650]


***        clear:lv_aratop_v.
***        ls_temp = ls_keyblnc-t_curr_bal.
***        ls_leng = strlen( ls_temp ).
***        ls_leng = ls_leng - 3.
***        lv_aratop_v = ls_temp+0(ls_leng).
***        e_detail-dntwr = e_detail-dntwr + lv_aratop_v. "#EC CI_FLDEXT_OK[2610650]
***
***
***        clear:lv_aratop_v.
***        ls_temp = ls_bitems-lc_amount.
***        ls_leng = strlen( ls_temp ).
***        ls_leng = ls_leng - 3.
***        lv_aratop_v = ls_temp+0(ls_leng).
***
***        e_detail-dntnc = e_detail-dntnc + lv_aratop_v. "#EC CI_FLDEXT_OK[2610650]


      endloop.

      e_detail-waers = i_waers.
      if e_detail-dntwr lt 0.
        e_detail-shkzg = 'H'.
      elseif e_detail-dntwr gt 0.
        e_detail-shkzg = 'S'.
      endif.

      loop at lt_bitems into ls_bitems where sp_gl_ind is initial and currency in lr_waers .  "#EC CI_STDSEQ "  and reversal_doc is initial .

        add 1 to lv_lpix.
        "devir bakiyesi  tıklandıysa
        if lv_lpix eq 1 and i_extrx eq 'X'.

          ls_rtitems-netwr = e_detail-dntwr.
          ls_rtitems-netnc = e_detail-dntnc.

        endif.

        move: ls_bitems-doc_no      to ls_titems-belnr,
              ls_bitems-doc_date    to ls_titems-bldat,
              ls_bitems-sp_gl_ind   to ls_titems-umskz,
              ls_bitems-pstng_date  to ls_titems-budat,
              ls_bitems-doc_type    to ls_titems-blart,
              ls_bitems-currency    to ls_titems-waers,
              ls_bitems-ref_doc_no  to ls_titems-xblnr,
              ls_bitems-item_text   to ls_titems-text,
              ls_bitems-comp_code   to ls_titems-comp_code,
              ls_bitems-fisc_year   to ls_titems-fisc_year,
              ls_bitems-vendor      to ls_titems-lifnr,
              ls_bitems-db_cr_ind   to ls_titems-db_cr_ind,
              ls_bitems-db_cr_ind   to ls_titems-shkzg.



        "odk alanını doldurdum
        read table lt_umskz assigning <ls_umskz5> with key umskz = ls_bitems-sp_gl_ind binary search.
*                if <ls_umskz5> is assigned .
        if sy-subrc = 0 .
          ls_titems-odktx = <ls_umskz5>-umtxt.
        else.
          read table lt_t074t assigning <ls_t074t5>  with key shbkz = ls_bitems-sp_gl_ind binary search.
          if sy-subrc = 0.
            ls_titems-odktx = <ls_t074t5>-ltext.
          else.
            ls_titems-odktx =''.
          endif.
        endif.

        if ls_bitems-db_cr_ind eq 'H'.

          read table t_items into ls_rtitems index lv_tabix.

*          move ls_bitems-amt_doccur          "#EC CI_FLDEXT_OK[2610650]
*           to ls_titems-credt.               "#EC CI_FLDEXT_OK[2610650]
*          move ls_bitems-lc_amount to ls_titems-crenc. "#EC CI_FLDEXT_OK[2610650]
*
          ls_temp = ls_bitems-amt_doccur.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-credt = ls_temp+0(ls_leng).

          ls_temp = ls_bitems-lc_amount.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-crenc = ls_temp+0(ls_leng).

          ls_titems-netwr = ls_rtitems-netwr + ( ls_titems-credt * ( -1 )  ). "#EC CI_FLDEXT_OK[2610650]
          ls_titems-netnc = ls_rtitems-netnc + ( ls_titems-crenc * ( -1 )  ). "#EC CI_FLDEXT_OK[2610650]

        elseif ls_bitems-db_cr_ind eq 'S'.

          read table t_items into ls_rtitems index lv_tabix.

*          move ls_bitems-amt_doccur to ls_titems-debit. "#EC CI_FLDEXT_OK[2610650]
*          move ls_bitems-lc_amount to ls_titems-debnc. "#EC CI_FLDEXT_OK[2610650]

          ls_temp = ls_bitems-amt_doccur.
          ls_leng = strlen( ls_temp ).
          ls_leng = ls_leng - 3.
          ls_titems-debit = ls_temp+0(ls_leng).

          ls_temp = ls_bitems-lc_amount.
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

        "ekstara alanları burda yapıyorum
          data ls_kursf like ls_titems-KURSF.

        "belge başlık metni
        clear lv_belnr.
        lv_belnr = ls_titems-belnr.
        read table lt_beleg assigning <ls_bseg>  with key   bukrs = ls_titems-comp_code
                                                    belnr = lv_belnr
                                                    gjahr = ls_titems-fisc_year.

        if sy-subrc = 0 .
          clear ls_kursf.
          ls_kursf = <ls_bseg>-kursf.
          ls_titems-bktxt = <ls_bseg>-bktxt.
          ls_titems-kursf = ls_kursf.
        endif.

        read table lt_t003 with key blart = ls_titems-blart . "#EC CI_STDSEQ
        move lt_t003-ltext to ls_titems-ltext .


        "vade anahesap numarası

        clear:ls_zbseg.
        clear lv_belnr.
        lv_belnr = ls_titems-belnr.
        read table lt_zbseg into ls_zbseg with key belnr = lv_belnr gjahr = ls_titems-fisc_year umskz = ls_titems-umskz binary search.
        if ls_zbseg is not initial .
          ls_titems-hkont = ls_zbseg-hkont.
          ls_titems-zterm = ls_zbseg-zterm.
          ls_titems-dmbe2 = ls_zbseg-dmbe2.
        endif.

        if ls_titems-blart in lr_t023.
          clear lv_belnr.
        lv_belnr = ls_titems-belnr.
          read table lt_paytab with key bukrs = i_bukrs
                                  belnr = lv_belnr
                                  gjahr = ls_titems-budat+0(4) binary search.
          if sy-subrc eq 0 .
            write lt_paytab-vadat to ls_titems-pmdat dd/mm/yyyy .
          endif .
        endif.




        "ekstara alanları burda yapıyorum


        append ls_titems to t_items.

        add 1 to lv_tabix. clear: ls_bitems, ls_titems.

      endloop.

      clear: lv_tabix, lv_lpix.

    endif.

  endif.

  select tplmx into lv_tplmx up to 1 rows from zem_t005 where bukrs eq i_bukrs .endselect.


  if lv_tplmx eq 'X' and i_toplam   = 'X' .
    perform subtotal tables t_items
                            lt_keyblnc
                            i_umskz
                     using  i_oitms
                            lv_upb_typ.
  endif .



***  loop at lt_keyblnc into ls_keyblnc.
***    data ls_zem_s058 type zem_s058.
***
****    move-corresponding ls_keyblnc to ls_zem_s058.
***
***
***    ls_temp = ls_keyblnc-t_curr_bal.
***    ls_leng = strlen( ls_temp ).
***    ls_leng = ls_leng - 3.
***    ls_zem_s058-t_curr_bal = ls_temp+0(ls_leng).
***
***    ls_temp = ls_keyblnc-lc_bal.
***    ls_leng = strlen( ls_temp ).
***    ls_leng = ls_leng - 3.
***    ls_zem_s058-lc_bal = ls_temp+0(ls_leng).
***
***    append ls_zem_s058  to e_keybl_ven.
***
***  endloop.


  e_keybl_ven[] = lt_keyblnc[].
  perform user_exit_account_name(zem_p000) using   'K'    "#EC PF_NUM_ARG
                                                    e_detail-lifnr
                                           changing e_detail-name1 .

endfunction.
