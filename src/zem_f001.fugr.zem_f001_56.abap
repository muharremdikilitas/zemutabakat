function zem_f001_56.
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
*"----------------------------------------------------------------------
TYPES: BEGIN OF ty_t003_sel,
         formn  TYPE zem_t003-formn,
         seqno  TYPE zem_t003-seqno,
         accno  TYPE zem_t003-accno,
         stcd2  TYPE zem_t003-stcd2,
         waers  TYPE zem_t003-waers,
         mstat  TYPE zem_t003-mstat,
         gsber  TYPE zem_t003-gsber,
         shkzg  TYPE zem_t003-shkzg,
         netwr  TYPE zem_t003-netwr,
         nettr  TYPE zem_t003-nettr,
         netwr2 TYPE zem_t003-netwr2,
         nettr2 TYPE zem_t003-nettr2,
         erdat  TYPE zem_t003-erdat,
         erzet  TYPE zem_t003-erzet,
       END OF ty_t003_sel.


  data : lt_t003             type standard table of ty_t003_sel,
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
         lcl_serializer      type ref to ZCL_CL_JSON_SERIALIZER.


  select value_position as domainvalueposition, text as domainvaluetext, value_low as domainvalue from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DE_006' ) into table lt_dd07t where language = 'T'. "#EC CI_ALL_FIELDS_NEEDED
  sort lt_dd07t by domainvalueposition.

  select formn
         seqno
         accno
         stcd2
         waers
         mstat
         gsber
         shkzg
         netwr
         nettr
         netwr2
         nettr2
         erdat
         erzet from zem_t003 into corresponding fields of table lt_t003 where perio eq i_perio
                                                                          and gjahr eq i_gjahr
                                                                          and bukrs eq i_bukrs
                                                                          and mtype eq i_mtype .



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

  loop at lt_t003 into ls_t003.

    clear:ls_grafik_detay.
    condense ls_t003-netwr2 no-gaps.
    condense ls_t003-nettr2 no-gaps.
    replace all occurrences of regex cl_abap_char_utilities=>cr_lf          in ls_t003-netwr2  with space.
    replace all occurrences of regex cl_abap_char_utilities=>horizontal_tab in ls_t003-netwr2  with space.
    replace all occurrences of regex cl_abap_char_utilities=>newline        in ls_t003-netwr2  with space.
    replace all occurrences of regex cl_abap_char_utilities=>backspace      in ls_t003-netwr2  with space.

    replace all occurrences of regex '[[:punct:][:space:]]'                 in ls_t003-netwr2  with space.

    replace all occurrences of regex cl_abap_char_utilities=>cr_lf          in ls_t003-nettr2  with space.
    replace all occurrences of regex cl_abap_char_utilities=>horizontal_tab in ls_t003-nettr2  with space.
    replace all occurrences of regex cl_abap_char_utilities=>newline        in ls_t003-nettr2  with space.
    replace all occurrences of regex cl_abap_char_utilities=>backspace      in ls_t003-nettr2  with space.

    replace all occurrences of regex '[[:punct:][:space:]]'                 in ls_t003-nettr2 with space.

    sort lt_grafik by mstat waers.  "#EC CI_SORTLOOP
    read table lt_grafik into ls_grafik_detay with  key mstat = ls_t003-mstat waers = ls_t003-waers binary search .
    lv_tabix = sy-tabix.

    data lv_valpos type n length 4.
    lv_valpos = ls_t003-mstat.

    if sy-subrc ne 0.
      ls_grafik_detay-mstat = ls_t003-mstat.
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
    if i_mtype eq '02'.
      lv_carp = lv_carp * ( -1 ).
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
    if i_mtype eq '02'.
      lv_carp = lv_carp * ( -1 ).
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



  create object lcl_serializer
    exporting
      iv_data = lt_grafik_detay_list.
  lcl_serializer->serialize( ).
  e_grafik_detay  = lcl_serializer->get_data( ) .


  create object lcl_serializer
    exporting
      iv_data = lt_grafik_list.
  lcl_serializer->serialize( ).
  e_grafik  = lcl_serializer->get_data( ) .



endfunction.

