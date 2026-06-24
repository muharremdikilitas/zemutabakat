"Name: \PR:ZEM_P000\FO:USER_EXIT_SUBSCRIBER_ITEMS\SE:BEGIN\EI
ENHANCEMENT 0 ZEM_USEREXIT.
*
*
  data : lt_header type  zem_tt052,
         ls_header type  zem_s056,
         ls_items  type line of zem_tt042,
         et_return type  bapiret2.

  data :lv_gpart type dfkkbptaxnum-partner,
        lv_stcd2 type c length 11,
        ls_gpart type line of zem_tt038,
        lt_gpart type fkk_rt_gpart .

  data : lt_subsys type standard table of zem_t056,
         ls_subsys type zem_t056.
  data : lt_stcd2 type table of stcd2 .
  data : lv_v type i .

  data: begin of ls_kna1,
          kunnr type kunnr,
          stcd1 type c length 16,
          stcd2 type c length 11,
          name1 type c length 100,
          telf1 type c length 31,
          telfx type c length 31,
          land1 type land1,
        end of ls_kna1.
  data lt_keybalance type table of bapi3007_3 with header line .
  data : ls_kacc        type zem_s017,
         ls_kacc2       type zem_s017,
         ls_t015        type zem_t015,
         ls_statu_durum type c.

  data lv_dest type zem_t005-rdest .
  data lv_formn type zem_t003-formn .
  data gs_kunnr like ls_kna1.
  data lv_seqno type seqno .
  data zem_t003 type zem_t003 .
  data zem_t015 type zem_t015 .

  loop at p_gpart into ls_gpart.
    if ls_gpart-option eq 'EQ' .
      select single taxnumber2 from i_customer where customer = @ls_gpart-low  into @lv_stcd2.
      if sy-subrc eq 0 and lv_stcd2 is not initial . " Girilen numara FI müşteri numarası VKN ara ..
        append lv_stcd2 to lt_stcd2 .
      elseif sy-subrc eq 0 and lv_stcd2 is initial . " Girilen numara FI olabilir ama vknsi boş ..
        append ls_gpart to lt_gpart .
      elseif sy-subrc ne 0 . " Girilen numara FI da yok ISU da muhatap olarak ara ..
        append ls_gpart to lt_gpart .
      endif.
      clear : lv_stcd2 .
    elseif ls_gpart-option eq 'BT' .
      lv_v =  ( ls_gpart-high - ls_gpart-low ) + 1 .
      lv_gpart = ls_gpart-low - 1 .
      do lv_v times .
        lv_gpart = lv_gpart + 1 .
        clear ls_gpart-high .
        ls_gpart-option = 'EQ' .
        unpack lv_gpart to lv_gpart .
        select single taxnumber2 from i_customer where customer = @lv_gpart  into @lv_stcd2.
        if sy-subrc eq 0 and lv_stcd2 is not initial . " Girilen numara FI müşteri numarası VKN ara ..
          append lv_stcd2 to lt_stcd2 .
        elseif sy-subrc eq 0 and lv_stcd2 is initial . " Girilen numara FI olabilir ama vknsi boş ..
          ls_gpart-low = lv_gpart .
          append ls_gpart to lt_gpart .
        elseif sy-subrc ne 0 . " Girilen numara FI da yok ISU da muhatap olarak ara ..
          ls_gpart-low = lv_gpart .
          append ls_gpart to lt_gpart .
        endif.
      enddo .
    endif .
  endloop.


  select single httph from zem_t004 into lv_dest .

  call function 'ZFI_FG_EMUTABAKAT_01' destination lv_dest
    exporting
      i_bukrs = p_sirkod
      i_stcd2 = lt_stcd2
      i_kdate = p_key_date
      i_gpart = lt_gpart
      i_urt   = p_urt
      i_ted   = p_ted
      i_cat   = p_cat
    tables
      et_header = lt_header .

  if  ( p_urt  eq 'X' or p_ted  eq 'X' or p_cat eq 'X' )
  and ( p_sitm eq 'X' or p_oitm eq 'X' )
  and   ct_kacc[] is initial .

    loop at lt_header into ls_header.

      lv_stcd2 = ls_header-stcd2 .

      at new stcd2 .

      clear : lt_keybalance[] , ls_kna1 , ls_kacc .

      select single customer     as kunnr,
                    taxnumber1   as stcd1,
                    taxnumber2   as stcd2,
                    customername as name1,
                    country      as land1
        from i_customer
        where taxnumber2 eq @lv_stcd2
        into corresponding fields of @ls_kna1.

      if sy-subrc eq 0 .
        call function 'BAPI_AR_ACC_GETKEYDATEBALANCE'
          exporting
            companycode  = p_sirkod
            customer     = ls_kna1-kunnr
            keydate      = p_key_date
            balancespgli = p_oitm
          tables
            keybalance   = lt_keybalance .

         loop at lt_keybalance .  "#EC CI_NESTED
           ls_kacc-ctype = '1'.
           ls_kacc-odk   = lt_keybalance-sp_gl_ind.
           ls_kacc-accno = ls_kna1-kunnr.
           ls_kacc-nettr = lt_keybalance-lc_bal.
           ls_kacc-netwr = lt_keybalance-t_curr_bal.
           ls_kacc-stcd2 = ls_kna1-stcd2.
           ls_kacc-accnm = ls_kna1-name1 .
           ls_kacc-waers = lt_keybalance-currency .
           ls_kacc-stcd1 = ls_kna1-stcd1 .
           ls_kacc-telno = ls_kna1-telf1 .
           ls_kacc-faxno = ls_kna1-telfx .
           ls_kacc-land1 = ls_kna1-land1 .

          perform user_exit_account_name(zem_p000) using 'D' ls_kacc-accno
                                                   changing ls_kacc-accnm .

*- firma ilgilisi ..
           select * from zem_t015 into ls_t015 up to 1 rows
                    where accno eq ls_kacc-accno
                    and   btype eq 'D'
                    and   pafkt in ('97','99')
                    and   bukrs eq p_sirkod
               order by primary key.
           endselect.

          if sy-subrc ne 0 .
            ls_kacc-statu = '8'.
          else.
            ls_kacc-statu = '9'.
          endif.
*- önce gönderilmiş mutabakat statüsü ..
          select single max( formn ) from zem_t003 into lv_formn
              where accno eq ls_kacc-accno
              and   bukrs eq p_sirkod
              and   mtype eq '01'
              and   budat eq p_key_date.

          select single max( seqno ) from zem_t003 into lv_seqno
              where accno eq ls_kacc-accno
              and   formn eq lv_formn
              and   bukrs eq p_sirkod
              and   mtype eq '01'
              and   budat eq p_key_date.

          select * from zem_t003 up to 1 rows
                   where accno eq ls_kacc-accno
                   and bukrs eq p_sirkod
                   and seqno eq lv_seqno
                   and formn eq lv_formn
                   and mtype eq '01'
                   and budat eq p_key_date
            order by primary key.
          endselect.

          if sy-subrc eq 0 . ls_kacc-statu = zem_t003-mstat . endif .

          append ls_kacc to ct_kacc .


        endloop .
      endif .
      endat .
    endloop .
  endif .



  loop at lt_header into ls_header.

    ls_kacc-ctype = '3'.
    ls_kacc-odk = p_type.
    ls_kacc-accno = ls_header-gpart.
    ls_kacc-gpart = ls_header-gpart.
    ls_kacc-nettr = ls_header-betrh.
    ls_kacc-netwr = ls_header-betrh.
    ls_kacc-stcd2 = ls_header-stcd2.
    ls_kacc-accnm = ls_header-name .
    ls_kacc-waers = 'TRY'.

    concatenate ls_header-vkont '`nolu sözleşme' into ls_kacc-chktx .

    if ls_header-stcd2 is initial .
      select single taxnum from dfkkbptaxnum into ls_header-stcd2
        where partner eq ls_header-gpart
        and   taxtype eq 'TR2' .

      if sy-subrc ne 0 .
        select single idnumber from but0id into ls_header-stcd2
          where partner eq ls_header-gpart
          and   ( type     eq 'ZTIN' or type eq 'ZTAXN' ).
      endif .

    endif .
    if ls_header-stcd2 is not initial .
      read table ct_kacc into ls_kacc2 with  key stcd2 = ls_header-stcd2.
    endif .

    if ls_kacc2 is not initial .
       move :  ls_kacc2-accno to  ls_kacc-accno ,
               ls_kacc2-accnm to  ls_kacc-accnm ,
               ls_kacc2-statu to  ls_kacc-statu ,
               ls_kacc2-gpart to  ls_header-gpart ,
               ls_kacc2-telno to  ls_kacc-telno ,
               ls_kacc2-faxno to  ls_kacc-faxno ,
               ls_kacc2-land1 to  ls_kacc-land1 ,
               ls_kacc2-accno to  ls_kacc-accno .
    else .
       move :  'TR' to  ls_kacc-land1 .
    endif.

    if ls_kacc2 is initial.
      ls_kacc-accno =  ls_header-gpart.
    endif.

    append ls_kacc to ct_kacc.
    clear: ls_kacc,ls_kacc2.

     loop at ct_kacc into ls_kacc2  where stcd2 ne space and stcd2 eq ls_kacc-stcd2.  "#EC CI_NESTED
       ls_kacc2-gpart = ls_kacc-gpart.
       modify ct_kacc from ls_kacc2 index sy-tabix.
     endloop.

  endloop.

  loop at ct_kacc into ls_kacc where accnm is initial.

    select single customer     as kunnr,
                  taxnumber1   as stcd1,
                  taxnumber2   as stcd2,
                  customername as name1,
                  country      as land1
      from i_customer
      where customer eq @ls_kacc-accno
      into corresponding fields of @gs_kunnr.


    select single max( formn ) from zem_t003 into lv_formn
        where accno eq ls_kacc-accno
        and   bukrs eq p_sirkod
        and   mtype eq '01'
        and   budat eq p_key_date.

    select single max( seqno ) from zem_t003 into lv_seqno
        where accno eq ls_kacc-accno
        and   formn eq lv_formn
        and   bukrs eq p_sirkod
        and   mtype eq '01'
        and   budat eq p_key_date.

    select * from zem_t003 up to 1 rows
             where accno eq ls_kacc-accno
             and bukrs eq p_sirkod
             and seqno eq lv_seqno
             and formn eq lv_formn
             and mtype eq '01'
             and budat eq p_key_date
      order by primary key.
    endselect.

    perform user_exit_account_name(zem_p000) using 'A' ls_kacc-accno
                                             changing gs_kunnr-name1 .

    move gs_kunnr-name1 to ls_kacc-accnm.
    move gs_kunnr-land1 to ls_kacc-land1.
    move gs_kunnr-stcd2 to ls_kacc-stcd2.

    select single taxnumber1
      from i_customer
      where customer eq @ls_kacc-accno
      into @ls_kacc-stcd1.

    modify ct_kacc from ls_kacc.
    clear: ls_kacc, zem_t003, gs_kunnr.

  endloop.

  sort ct_kacc by accno.

  loop at ct_kacc into ls_kacc where statu eq '9' .

    modify ct_kacc from ls_kacc transporting statu
      where accno eq ls_kacc-accno .

  endloop .

  delete ct_kacc where ctype eq '1' and netwr eq 0 .

  loop at ct_kacc into ls_kacc .
      select * from zem_t015 into ls_t015 up to 1 rows
               where accno eq ls_kacc-accno
               and ( btype eq 'A'
               or    btype eq 'D' )
               and   pafkt in ('97','99')
               and   bukrs eq p_sirkod
          order by primary key.
      endselect.

      if sy-subrc ne 0 .
        read table lt_header into ls_header with key stcd2 = ls_kacc-stcd2 .
        select * from zem_t015 into ls_t015 up to 1 rows
                 where accno eq ls_header-gpart
                 and ( btype eq 'A'
                 or    btype eq 'D' )
                 and   pafkt in ('97','99')
                 and   bukrs eq p_sirkod
            order by primary key.
        endselect.
      endif .
      if sy-subrc ne 0 .
        ls_kacc-statu = '8'.
      else.
        ls_kacc-statu = '9'.
      endif.
      modify ct_kacc from ls_kacc .
  endloop .

  loop at ct_kacc into ls_kacc where ctype ne '3'
                               and   odk is not initial .
    if ls_kacc-odk ne 'G' and ls_kacc-odk ne 'N' .
      delete ct_kacc .
    endif .
  endloop .




ENDENHANCEMENT.
