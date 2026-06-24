function zem_f001_45.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(T_FIELDS) TYPE  TIHTTPNVP OPTIONAL
*"     VALUE(I_FORM) TYPE  ZEM_T003-FORMN OPTIONAL
*"     VALUE(I_LANG) TYPE  LANGU OPTIONAL
*"     VALUE(I_DETAY) TYPE  CHAR1 OPTIONAL
*"  EXPORTING
*"     REFERENCE(E_SUBRC) TYPE  CHAR1
*"     REFERENCE(E_TXT) TYPE  STRING
*"     REFERENCE(E_LIST) TYPE  ZEM_TT045
*"----------------------------------------------------------------------

  types: begin of tt_t101_sel,
           seqnr type zem_t101-seqnr,
           textl type zem_t101-textl,
         end of tt_t101_sel .

  types: begin of tt_satir_sel,
           statu    type zem_s050-statu,
           appdt    type zem_s050-appdt,
           rplyn    type zem_s050-rplyn,
           appuz    type zem_s050-appuz,
           uresn    type zem_s050-uresn,
           reasn    type zem_s050-reasn,
           formn    type zem_s050-formn,
           seqno    type zem_s050-seqno,
           desc     type zem_s050-desc,
           tarih    type zem_s050-tarih,
           datum    type zem_s050-datum,
           email    type zem_s050-email,
           accno    type zem_s050-accno,
           sender   type zem_s050-sender,
           ipadr    type zem_s050-ipadr,
           saat     type zem_s050-saat,
           time     type zem_s050-time,
         end of tt_satir_sel.

  types: begin of tt_dd07v_sel,
           domainvalueposition type n length 4,
           domainvaluetext type c length 60,
         end of tt_dd07v_sel.
*

  data : lv_user_spras_first type zem_t009-spras,
         lv_spras_out_first  type c,
         lv_sirkod           type bukrs,
         "         ls_t500             type zem_t500,
         "         lt_t500             type standard table of  zem_t500,
         "         lv_user_spras_scd   type zem_t009-spras,
         "         lv_spras_out_scd    type c,
         ls_fields           type ihttpnvp,
         lt_t010_display     type standard table of zem_t010_display,
         "         lt_t003             type standard table of zem_t003,
         lv_fomnr            type zem_t003-formn,
         ls_t003             type zem_t003,
*         ls_t008             type zem_t008,
         "lt_t010             type standard table of zem_t010,
         ls_t010_display     type zem_t010_display,
         lt_dd07v            type standard table of tt_dd07v_sel,
         ls_dd07v            type tt_dd07v_sel,
         lv_utf8             type string,
*         ls_satir            type tt_satir_sel,
         ls_satir            type zem_s050,
         lt_t101             type standard table of zem_t101,
         ls_t101             type zem_t101,
         lt_satir            type standard table of tt_satir_sel,
         lt_satir2           type standard table of zem_s050,
         lcl_serializer      type ref to zcl_cl_json_serializer.


  sort t_fields by name.
  if i_form is initial.
    read table t_fields into ls_fields with key name = 'formn' binary search.
    lv_fomnr = ls_fields-value.
  else .
    lv_fomnr = i_form.
  endif.

  select  bukrs from zem_t003 up to 1 rows into lv_sirkod where formn  = lv_fomnr order by primary key.
  endselect.

  if i_lang is initial.

    select  spras from zem_t009 into lv_user_spras_first  up to 1 rows where uname eq sy-uname
                                                                         and bukrs eq lv_sirkod.  "#EC CI_NOORDER
    endselect.
    if lv_user_spras_first is initial.
      lv_user_spras_first = 'TR'.
    endif.
    select single @abap_true into @data(lv_t500_exists) from zem_t500 where bukrs eq @lv_sirkod.

    if lv_user_spras_first is initial .
      lv_user_spras_first = 'TR'.
    endif.

    call function 'CONVERSION_EXIT_ISOLA_INPUT'
      exporting
        input  = lv_user_spras_first
      importing
        output = lv_spras_out_first.

  endif.
  lv_spras_out_first = lv_user_spras_first = i_lang.


  select seqnr textl from zem_t101 into corresponding fields of table lt_t101 where spras eq lv_spras_out_first
                                                                                or spras eq lv_user_spras_first.  "#EC CI_NOORDER


  select value_position as domainvalueposition, text as domainvaluetext from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DE_006' ) into corresponding fields of table @lt_dd07v where language = @lv_spras_out_first.  "#EC CI_NOORDER
  if  lt_dd07v is initial.
    select value_position as domainvalueposition, text as domainvaluetext from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DE_006' ) into corresponding fields of table @lt_dd07v where language = 'E'.  "#EC CI_NOORDER
  endif.




  if lv_fomnr is not initial.


    data : lv_txt  type string.
    "           lv_txt2 type string.


    types: begin of ty_satir_db,
             statu type zem_s050-statu,
             appdt type zem_s050-appdt,
             rplyn type zem_s050-rplyn,
             appuz type zem_s050-appuz,
             uresn type zem_s050-uresn,
             reasn type zem_s050-reasn,
             formn type zem_s050-formn,
             seqno type zem_s050-seqno,
             email type zem_s050-email,
             accno type zem_s050-accno,
             ipadr type zem_s050-ipadr,
           end of ty_satir_db.

    data: lt_satir_db type standard table of ty_satir_db.



    select statu,
           appdt,
           rplyn,
           appuz,
           uresn,
           reasn,
           formn,
           seqno,
           email,
           accno,
           ipadr
      from zem_t010
      into table @lt_satir_db
      where formn = @lv_fomnr
        and statu ne '7'.  "#EC CI_NOORDER


    clear lt_satir.
    loop at lt_satir_db into data(ls_db).
      clear ls_satir.

      " Temel alanları kopyala
      move-corresponding ls_db to ls_satir.

      " Eksik alanları default / boş değer ile doldur
      ls_satir-desc = ''.  " boş string
      ls_satir-tarih    = ''.  " boş string, loop içinde sonradan formatlanabilir
      ls_satir-datum    = ls_db-appdt.
      ls_satir-saat     = ''.  " boş string, loop içinde sonradan formatlanabilir
      ls_satir-time     = ls_db-appuz.
      ls_satir-sender   = ''.  " boş string, loop içinde sonradan set edilecek

      append ls_satir to lt_satir.
    endloop.

    sort lt_dd07v by domainvalueposition.
    sort lt_t101 by seqnr.

    data lv_valpos type n length 4.
    lv_valpos = ls_satir-statu.
    loop at lt_satir into ls_satir.

      read table lt_dd07v into ls_dd07v with key domainvalueposition = lv_valpos binary search.
      ls_satir-desc = ls_dd07v-domainvaluetext.


      data : lv_tarih type char10,
             lv_saat  type char8.


      concatenate ls_satir-appdt+6(2) '.' ls_satir-appdt+4(2) '.' ls_satir-appdt(4) into lv_tarih.
      ls_satir-tarih = lv_tarih.
      ls_satir-datum = ls_satir-appdt.
      if ls_satir-rplyn is not initial .
        ls_satir-email = ls_satir-rplyn.
      endif.

      lv_saat = substring( val = ls_satir-appuz off = 0 len = 2 ) &&
                 ':' &&
                 substring( val = ls_satir-appuz off = 2 len = 2 ) &&
                 ':' &&
                 substring( val = ls_satir-appuz off = 4 len = 2 ).

      if ls_satir-statu eq '4'.  ls_satir-uresn = ls_satir-reasn .ls_satir-reasn = ''. endif.

      if ls_satir-statu eq '1'.

        select  ernam erdat erzet into corresponding fields of ls_t003 up to 1 rows from zem_t003 where formn = ls_satir-formn and seqno = ls_satir-seqno order by primary key.
        endselect.
        clear:ls_satir-ipadr,ls_satir-accno.
        ls_satir-sender = ls_t003-ernam.

        clear: lv_tarih, lv_saat.

        lv_tarih = substring( val = ls_t003-erdat off = 6 len = 2 ) && '.' &&
                   substring( val = ls_t003-erdat off = 4 len = 2 ) && '.' &&
                   substring( val = ls_t003-erdat off = 0 len = 4 ).

        ls_satir-tarih = lv_tarih.

        lv_saat = substring( val = ls_t003-erzet off = 0 len = 2 ) && ':' &&
                  substring( val = ls_t003-erzet off = 2 len = 2 ) && ':' &&
                  substring( val = ls_t003-erzet off = 4 len = 2 ).

        ls_satir-saat = lv_saat.

        ls_satir-datum = ls_t003-erdat.
        ls_satir-time  = ls_t003-erzet.

      endif.

      clear : ls_t003.
      select  mtype ernam erdat erzet into corresponding fields of ls_t003 from zem_t003 up to 1 rows where formn = ls_satir-formn and seqno = ls_satir-seqno order by primary key.
      endselect.

      if ( ls_t003-mtype = '06' or ls_t003-mtype = '07' ) and ls_satir-statu = '2'.

        clear : ls_t101.
        read table lt_t101 into ls_t101 with key seqnr = '141' binary search.
        ls_satir-desc = ls_t101-textl.

      endif.


      clear: lv_utf8.
      lv_utf8 = ls_satir-uresn.

      call function 'ZEM_F001_33'
        changing
          c_utf8 = lv_utf8.
      ls_satir-uresn  = lv_utf8 .

      clear: lv_utf8.
      lv_utf8 = ls_satir-reasn.
      call function 'ZEM_F001_33'
        changing
          c_utf8 = lv_utf8.
      ls_satir-reasn  = lv_utf8 .

      append ls_satir  to lt_satir2 .



      select single @abap_true into @data(lv_t008_exists3) from zem_t008 where formn = @ls_satir-formn and seqno = @ls_satir-seqno.

      if ls_satir-statu ne '1' and sy-subrc eq 0.


        clear:ls_satir-ipadr,ls_satir-accno.
        ls_satir-sender = ls_t003-ernam.

        clear: lv_tarih, lv_saat.

        lv_tarih = substring( val = ls_t003-erdat off = 6 len = 2 ) && '.' &&
                   substring( val = ls_t003-erdat off = 4 len = 2 ) && '.' &&
                   substring( val = ls_t003-erdat off = 0 len = 4 ).

        ls_satir-tarih = lv_tarih.

        lv_saat = substring( val = ls_t003-erzet off = 0 len = 2 ) && ':' &&
                  substring( val = ls_t003-erzet off = 2 len = 2 ) && ':' &&
                  substring( val = ls_t003-erzet off = 4 len = 2 ).

        ls_satir-saat = lv_saat.

        if ls_satir-statu eq '4'. ls_satir-uresn = ls_satir-reasn = ''. endif.

        ls_satir-appuz = ls_t003-erzet.

        clear : ls_t101.
        read table lt_t101 into ls_t101 with key seqnr = '142' binary search.
        ls_satir-desc = ls_t101-textl.


        ls_satir-datum    =  ls_t003-erdat.
        ls_satir-time     =  ls_t003-erzet.
        ls_satir-formn    =  lv_fomnr.

        data lv_ename type zem_t009-ename.
        clear:lv_ename.

        select  ename  from zem_t009 into lv_ename where  uname = ls_satir-sender.  "#EC CI_NOORDER
        endselect.
        if lv_ename is not initial.
          ls_satir-sender = lv_ename.
        endif.


        clear: lv_utf8.
        lv_utf8 = ls_satir-uresn.

        call function 'ZEM_F001_33'
          changing
            c_utf8 = lv_utf8.
        ls_satir-uresn  = lv_utf8 .

        clear: lv_utf8.
        lv_utf8 = ls_satir-reasn.
        call function 'ZEM_F001_33'
          changing
            c_utf8 = lv_utf8.
        ls_satir-reasn  = lv_utf8 .


        append ls_satir  to lt_satir2 .

      endif.

    endloop.

    select * from zem_t010_display into table lt_t010_display where formn = lv_fomnr. "#EC CI_ALL_FIELDS_NEEDED
    sort   lt_t010_display descending by formn seqno.  "#EC CI_NOORDER


    if i_detay eq space.
      delete adjacent duplicates from lt_t010_display comparing formn seqno.
    endif.

    sort   lt_t010_display descending by appdt appuz.
    sort lt_satir by formn seqno.
    if lt_t010_display is not initial.
      loop at lt_t010_display into ls_t010_display.

        read table lt_satir into ls_satir with key formn = ls_t010_display-formn seqno = ls_t010_display-seqno binary search.

        select single @abap_true into @data(lv_t008_exists2) from zem_t008 where formn = @ls_t010_display-formn and seqno = @ls_t010_display-seqno.

        if sy-subrc eq 0.

          data lv_email type zem_t015-email.
          select email from zem_t015 into lv_email up to 1 rows where parnr = ls_t010_display-parnr.endselect.  "#EC CI_NOORDER


          clear : ls_t101.
          read table lt_t101 into ls_t101 with key seqnr = '143' binary search.
          ls_satir-desc = ls_t101-textl.


          clear: ls_satir-ipadr, ls_satir-accno.
          ls_satir-sender = lv_email.

          clear: lv_tarih, lv_saat.

          lv_tarih = substring( val = ls_t010_display-appdt off = 6 len = 2 ) && '.' &&
                     substring( val = ls_t010_display-appdt off = 4 len = 2 ) && '.' &&
                     substring( val = ls_t010_display-appdt off = 0 len = 4 ).

          ls_satir-tarih = lv_tarih.

          lv_saat = substring( val = ls_t010_display-appuz off = 0 len = 2 ) && ':' &&
                    substring( val = ls_t010_display-appuz off = 2 len = 2 ) && ':' &&
                    substring( val = ls_t010_display-appuz off = 4 len = 2 ).

          ls_satir-saat = lv_saat.
          ls_satir-ipadr = ls_t010_display-ipadr.


          clear: lv_utf8.
          lv_utf8 = ls_satir-uresn.

          call function 'ZEM_F001_33'
            changing
              c_utf8 = lv_utf8.
          ls_satir-uresn  = lv_utf8 .

          clear: lv_utf8.
          lv_utf8 = ls_satir-reasn.
          call function 'ZEM_F001_33'
            changing
              c_utf8 = lv_utf8.
          ls_satir-reasn  = lv_utf8 .


          append ls_satir to lt_satir2.

        endif.
      endloop.
    endif.

    sort lt_satir2  by tarih saat.
    e_list = lt_satir2.

    sort lt_satir2 ascending by formn seqno.

    if lt_satir2 is initial .
      e_subrc = 1.
    else.
      create object lcl_serializer
        exporting
          iv_data = lt_satir2[].

      lcl_serializer->serialize( ).
      lv_txt = lcl_serializer->get_data( ) .

      concatenate '"T003":' lv_txt ',"T010":""'  into  e_txt.

      e_subrc = 0.
    endif.
  else.
    e_subrc = 4.
  endif.

endfunction.
