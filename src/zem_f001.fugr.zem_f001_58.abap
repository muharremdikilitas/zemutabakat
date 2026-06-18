function zem_f001_58.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(I_MTYPE) TYPE  ZEM_T003-MTYPE OPTIONAL
*"     VALUE(I_WAERS) TYPE  ZEM_T003-WAERS OPTIONAL
*"     VALUE(I_PERIO) TYPE  ZEM_T003-PERIO OPTIONAL
*"     VALUE(I_GJAHR) TYPE  ZEM_T003-GJAHR OPTIONAL
*"  EXPORTING
*"     VALUE(E_GRAFIK_DETAY) TYPE  STRING
*"     VALUE(E_GRAFIK) TYPE  STRING
*"     VALUE(E_GRAFIK_TUTAR) TYPE  STRING
*"     REFERENCE(E_GRAFIK_ADET) TYPE  STRING
*"----------------------------------------------------------------------


  types: BEGIN OF ty_t003_compat,
        accno  type zem_t003-accno,
        budat  type zem_t003-budat,
        dcoun  type zem_t003-dcoun,
        ernam  type zem_t003-ernam,
        formn  type zem_t003-formn,
        gjahr  type zem_t003-gjahr,
        mstat  type zem_t003-mstat,
        mtype  type zem_t003-mtype,
        netwr  type zem_t003-netwr,
        perio  type zem_t003-perio,
        seqno  type zem_t003-seqno,
        shkzg  type zem_t003-shkzg,
        waers  type zem_t003-waers,
       END OF ty_t003_compat.




  data : lt_t003             type standard table of ty_t003_compat,
         lt_t003_main        type standard table of zem_t003,
         lt_t003_buffer      type standard table of zem_t003,
         ls_t003             type zem_t003,
"         ls_t003_buffer      type zem_t003,
         ls_grafik_detay     type zem_s052,
         ls_grafik           type zem_s052,
         ls_cost             type webtr,
         lt_grafik           type zem_tt046,
         begin of ls_dd07t,
           domainvalueposition type n length 4,
           domainvaluetext     type c length 60,
         end of ls_dd07t,
         lt_dd07t like standard table of ls_dd07t,
         lv_carp             type i,
         lt_grafik_detay_list type zem_tt046,
         lt_grafik_list       type zem_tt046,
         lv_tabix            type sy-tabix,
         lcl_serializer      type ref to ZCL_CL_JSON_SERIALIZER,
         lv_form             type zem_t003-formn,
         ls_grafik_adet      type zem_s052,
         lt_grafik_adet      type zem_tt046,
         ls_grafik_oran      type zem_s052,
         lt_grafik_oran      type zem_tt046.



  select value_position as domainvalueposition, text as domainvaluetext, value_low as domainvalue from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DE_006' ) into table lt_dd07t where language = 'T'.
  sort lt_dd07t by domainvalueposition.

*  select formn        "#ec needed
*         seqno
*         accno
*         stcd2
*         perio
*         mstat
*         shkzg
*         netwr
*         nettr from zem_t003 into corresponding fields of table lt_t003 where gjahr eq i_gjahr and
*                                                                              bukrs eq i_bukrs and
*                                                                              mtype eq i_mtype .

select accno budat dcoun ernam formn gjahr mstat mtype netwr perio seqno shkzg waers
   from zem_t003 into corresponding fields of table lt_t003 where gjahr eq i_gjahr and
                                                                              bukrs eq i_bukrs and
                                                                              mtype eq i_mtype .



  loop at  lt_t003 into ls_t003 where waers eq space. "#EC CI_STDSEQ
    ls_t003-waers =  'TRY'.
    modify lt_t003 from ls_t003.
  endloop.

  sort lt_t003 descending by formn   seqno.
  lt_t003_buffer = lt_t003 .
  delete adjacent duplicates from lt_t003_buffer comparing formn.

  loop at  lt_t003_buffer into ls_t003 where seqno ne '001'.  "#EC CI_STDSEQ
    delete lt_t003 where formn eq ls_t003-formn and seqno ne ls_t003-seqno. "#EC CI_STDSEQ
  endloop.

  delete lt_t003 where mstat = '6'. "#EC CI_STDSEQ

  lt_t003_main = lt_t003.
  delete lt_t003 where perio ne i_perio.  "#EC CI_STDSEQ



  loop at lt_t003 into ls_t003.

    if ls_t003-mstat = '4'.
      ls_t003-mstat = '1'.
    endif.

    clear:ls_grafik_detay.
    condense ls_t003-netwr2 no-gaps.
    condense ls_t003-nettr2 no-gaps.
    replace all occurrences of regex cl_abap_char_utilities=>cr_lf          in ls_t003-netwr2  with space.
    replace all occurrences of regex cl_abap_char_utilities=>horizontal_tab in ls_t003-netwr2  with space.
    replace all occurrences of regex cl_abap_char_utilities=>newline        in ls_t003-netwr2  with space.
    replace all occurrences of regex cl_abap_char_utilities=>backspace      in ls_t003-netwr2  with space.

    replace all occurrences of regex cl_abap_char_utilities=>cr_lf          in ls_t003-nettr2  with space.
    replace all occurrences of regex cl_abap_char_utilities=>horizontal_tab in ls_t003-nettr2  with space.
    replace all occurrences of regex cl_abap_char_utilities=>newline        in ls_t003-nettr2  with space.
    replace all occurrences of regex cl_abap_char_utilities=>backspace      in ls_t003-nettr2  with space.
    sort lt_grafik by mstat waers.  "#EC CI_SORTLOOP
    read table lt_grafik into ls_grafik_detay with  key mstat = ls_t003-mstat waers = ls_t003-waers binary search .
    lv_tabix = sy-tabix.

    if sy-subrc ne 0.
      ls_grafik_detay-mstat = ls_t003-mstat.
      data lv_valpos like ls_dd07t-domainvalueposition.
      lv_valpos = ls_t003-mstat.
      read table lt_dd07t into ls_dd07t with  key domainvalueposition = lv_valpos binary search.
      ls_grafik_detay-mtext = ls_dd07t-domainvaluetext.
      ls_grafik_detay-adet = 1.
      ls_grafik_detay-waers = ls_t003-waers.
    else.
      ls_grafik_detay-adet = ls_grafik_detay-adet + 1.
    endif.
    lv_carp = 1.
    if ls_t003-shkzg = 'H' .
      lv_carp = -1.
    endif.
    clear ls_cost.
    ls_cost = ls_t003-nettr.
    ls_grafik_detay-nettr   = ls_grafik_detay-nettr    + ( lv_carp  * ls_cost ) .

    clear ls_cost.
    ls_cost = ls_t003-netwr.
    ls_grafik_detay-netwr   = ls_grafik_detay-netwr    + ( lv_carp  * ls_cost ) .

    lv_carp = 1.
    if ls_t003-shkzg2 = 'H' .
      lv_carp = -1.
    endif.
    clear ls_cost.
    ls_cost = ls_t003-netwr2.
    ls_grafik_detay-netwr2  = ls_grafik_detay-netwr2   + ( lv_carp  * ls_cost ) ..
    clear ls_cost.
    ls_cost = ls_t003-nettr2.
    ls_grafik_detay-nettr2  = ls_grafik_detay-nettr2   + ( lv_carp  * ls_cost ) ..
    ls_grafik_detay-farknettr = ls_grafik_detay-nettr - ls_grafik_detay-nettr2.
    ls_grafik_detay-farknetwr = ls_grafik_detay-netwr - ls_grafik_detay-netwr2.

    if ls_grafik_detay-adet = 1.
      append ls_grafik_detay to lt_grafik .
    else.
      modify lt_grafik from ls_grafik_detay index lv_tabix.
    endif.

  endloop.




  lt_grafik_detay_list = lt_grafik.

  loop at lt_grafik_detay_list into ls_grafik_detay.

    clear:ls_grafik.
    sort lt_grafik_list by mstat.  "#EC CI_SORTLOOP
    read table lt_grafik_list into ls_grafik with  key mstat = ls_grafik_detay-mstat binary search .
    lv_tabix = sy-tabix.

    if sy-subrc ne 0.

      ls_grafik-mstat = ls_grafik_detay-mstat.
      ls_grafik-mtext = ls_grafik_detay-mtext.
      ls_grafik-adet = 1.

    else.

      ls_grafik-adet = ls_grafik-adet + 1.

    endif.

    ls_grafik-nettr   = ls_grafik-nettr    + ls_grafik_detay-nettr.
    ls_grafik-nettr2  = ls_grafik-nettr2   + ls_grafik_detay-nettr2.
    ls_grafik-farknettr = ls_grafik-nettr - ls_grafik-nettr2.

    if ls_grafik-adet = 1.
      append ls_grafik to lt_grafik_list .
    else.
      modify lt_grafik_list from ls_grafik index lv_tabix.
    endif.

  endloop.




  data : lv_netwr         type webtr,
         lv_netwr_convert type webtr,
         lv_adet          type p decimals 2,
         lv_adet_convert  type p decimals 2,
         lv_netwr_type    type webtr,
         lv_adet_type     type p decimals 2.


  loop at lt_grafik_detay_list into ls_grafik_detay.

    lv_tabix = sy-tabix.
    lv_netwr = lv_adet = lv_netwr_type = lv_adet_type = 0.
    loop at lt_grafik_detay_list  into ls_grafik where waers = ls_grafik_detay-waers.  "#EC CI_STDSEQ
      lv_netwr = lv_netwr + ls_grafik-netwr.
      lv_adet  = lv_adet  + ls_grafik-adet.
    endloop.

    loop at lt_grafik_detay_list  into ls_grafik where mstat = ls_grafik_detay-mstat.  "#EC CI_STDSEQ
      lv_netwr_type = lv_netwr_type + ls_grafik-netwr.
      lv_adet_type  = lv_adet_type  + ls_grafik-adet.
    endloop.

    lv_adet_convert = ls_grafik_detay-adet.
    lv_adet =  lv_adet_convert / lv_adet  .
    ls_grafik_detay-torana =  lv_adet * 100 .

    lv_netwr_convert = ls_grafik_detay-netwr .
    lv_netwr =  lv_netwr_convert / lv_netwr.
    ls_grafik_detay-torant =  lv_netwr * 100.

    lv_netwr_convert = ls_grafik_detay-netwr.
    lv_netwr_type    = lv_netwr_convert / lv_netwr_type .
    ls_grafik_detay-korant =  lv_netwr_type * 100.

    lv_adet_convert = ls_grafik_detay-adet.
    lv_adet_type =  lv_adet_convert / lv_adet_type  .
    ls_grafik_detay-korana =  lv_adet_type * 100 .

    modify lt_grafik_detay_list from ls_grafik_detay index lv_tabix.

  endloop.

  """"


  loop at lt_grafik_list into ls_grafik_detay.

    lv_tabix = sy-tabix.
    lv_netwr = lv_adet = lv_netwr_type = lv_adet_type = 0.
    loop at lt_grafik_list  into ls_grafik .
      lv_netwr = lv_netwr + ls_grafik-nettr.
      lv_adet  = lv_adet  + ls_grafik-adet.
    endloop.

    lv_adet_convert = ls_grafik_detay-adet.
    ls_grafik_detay-torana = lv_adet_convert / lv_adet *  100.
    lv_netwr_type = ls_grafik_detay-nettr.
    ls_grafik_detay-torant =  lv_netwr_type /  lv_netwr * 100.

    modify lt_grafik_list from ls_grafik_detay index lv_tabix.

  endloop.



  sort lt_t003 ascending by formn.
  delete adjacent duplicates from lt_t003 comparing formn.

  loop at lt_grafik_list into ls_grafik_adet.

    lv_tabix = sy-tabix.
    lv_adet = 0.
    loop at lt_t003 into ls_t003 where mstat = ls_grafik_adet-mstat.  "#EC CI_STDSEQ
      lv_adet = lv_adet + 1.
    endloop.
    ls_grafik_adet-adet = lv_adet.
    modify lt_grafik_list from ls_grafik_adet index lv_tabix.
  endloop.




  create object lcl_serializer
    exporting
      iv_data = lt_grafik_list.
  lcl_serializer->serialize( ).
  e_grafik  = lcl_serializer->get_data( ) .





  sort lt_t003_main ascending by perio.
  delete lt_t003_main where mstat eq '6'. "#EC CI_STDSEQ
  loop at lt_t003_main into ls_t003.
    clear : ls_grafik_adet , ls_grafik_oran , lv_tabix.

    data lv_perio like ls_grafik_adet-perio.
    lv_perio = ls_t003-perio.

    sort lt_grafik_adet by perio mstat. "#EC CI_SORTLOOP
    read table lt_grafik_adet into ls_grafik_adet with key perio = lv_perio mstat = ls_t003-mstat binary search.
    lv_tabix = sy-tabix.
    if ls_grafik_adet is initial.
      move-corresponding ls_t003 to ls_grafik_adet.
      ls_grafik_adet-adet = 1.
      append ls_grafik_adet to lt_grafik_adet.
    else.
      if lv_form ne ls_t003-formn.
        ls_grafik_adet-adet = ls_grafik_adet-adet + 1.
        modify lt_grafik_adet from ls_grafik_adet index lv_tabix.
      endif.

    endif.


****1	Mutabakat Gönderildi
****2	Mutabık
****3	Mutabık Değil
****4	İlgilisi Yanlış Mutabakat
****5	Mutabakat Gönderilemedi
****6	Mutabakat İptal Edildi
****7	Mutabakat Formu Görüntülendi
****8	Mutabakat Gönderimi Yapılamaz
****9	Mutabakat Gönderilmeye Hazır
****10  Cevaplanan Mutabakatlar
****11  Cevap Beyleyen Mutabakatlar
****12  Yeniden Düzenlenen Mutabakatlar


    if ls_t003-mstat = '1' or ls_t003-mstat = '7'.
      ls_t003-mstat = '1'.
    endif.

    lv_carp = 1.
    if ls_t003-shkzg = 'H' .
      lv_carp = -1.
    endif.


    clear ls_cost.
    ls_cost = ls_t003-nettr.
    ls_cost = ( lv_carp  * ls_cost ) .

  data ls_perio like ls_grafik_oran-PERIO.
  ls_perio  = ls_t003-perio.
    sort lt_grafik_oran by perio mstat. "#EC CI_SORTLOOP
    read table lt_grafik_oran into ls_grafik_oran with key perio = ls_perio mstat = ls_t003-mstat binary search.
    lv_tabix = sy-tabix.
    if ls_grafik_oran is initial.
      move-corresponding ls_t003 to ls_grafik_oran.
      ls_t003-nettr = ls_cost.
      append ls_grafik_oran to lt_grafik_oran.

    else.

      ls_grafik_oran-nettr = ls_cost + ls_grafik_oran-nettr.
      modify lt_grafik_oran from ls_grafik_oran index lv_tabix.
    endif.

    lv_form = ls_t003-formn.
  endloop.





  create object lcl_serializer
    exporting
      iv_data = lt_grafik_oran.
  lcl_serializer->serialize( ).
  e_grafik_tutar  = lcl_serializer->get_data( ) .


  create object lcl_serializer
    exporting
      iv_data = lt_grafik_adet.
  lcl_serializer->serialize( ).
  e_grafik_adet  = lcl_serializer->get_data( ) .




endfunction.

