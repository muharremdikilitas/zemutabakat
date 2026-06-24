function zem_f001_05 .
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_MTYPE) TYPE  ZEM_DE_002 OPTIONAL
*"     VALUE(I_BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(I_GJAHR) TYPE  GJAHR OPTIONAL
*"     VALUE(I_PERIO) TYPE  ZEM_DE_011 OPTIONAL
*"     VALUE(I_STCD2) TYPE  STCD2 OPTIONAL
*"     VALUE(I_ACCNO) TYPE  ZEM_DE_020 OPTIONAL
*"     VALUE(I_BTYPE) TYPE  ZEM_DE_018 OPTIONAL
*"  TABLES
*"      E_DETAIL TYPE  ZEM_TT005
*"----------------------------------------------------------------------
*

  data : begin of lt_kunnr occurs 0 ,
           kunnr like kna1-kunnr,
           name1 like kna1-name1,
         end of lt_kunnr            .
*
  data : begin of lt_lifnr occurs 0 ,
           lifnr like lfa1-lifnr,
           name1 like lfa1-name1,
         end of lt_lifnr            .

  data : lv_dntam(20) type c,
         lv_dtxam(20) type c,
         lv_dtamn(20) type c,
         lv_wntam(20) type c,
         lv_wtxam(20) type c,
         lv_wtamn(20) type c,
         lv_bldat(8)  type c,
         lv_cpudt(8)  type c,
         lt_itab      type zem_t050 occurs 0 with header line.

  select single @abap_true from zem_t004 into @data(lv_dummy). "#EC CI_NOFIELD

  if i_stcd2 = '0000000001'.
    clear:i_stcd2.
  endif.


  if i_btype is not initial .
    case i_mtype .
      when '03' . " BA
        select * from zem_t051 into table lt_itab "#EC CI_ALL_FIELDS_NEEDED
          where bukrs eq i_bukrs
          and   gjahr eq i_gjahr
          and   perio eq i_perio
          and   stcd2 eq i_stcd2
          and   accno eq i_accno
          and   btype eq i_btype .  "#EC CI_NOORDER
      when '04' . " BS
        select * from zem_t050 into table lt_itab "#EC CI_ALL_FIELDS_NEEDED
          where bukrs eq i_bukrs
          and   gjahr eq i_gjahr
          and   perio eq i_perio
          and   stcd2 eq i_stcd2
          and   accno eq i_accno
          and   btype eq i_btype .  "#EC CI_NOORDER
    endcase .
  else .
    case i_mtype .
      when '03' . " BA
        select * from zem_t051 into table lt_itab "#EC CI_ALL_FIELDS_NEEDED
          where bukrs eq i_bukrs
          and   gjahr eq i_gjahr
          and   perio eq i_perio
          and   stcd2 eq i_stcd2
          and   accno eq i_accno .  "#EC CI_NOORDER
      when '04' . " BS
        select * from zem_t050 into table lt_itab "#EC CI_ALL_FIELDS_NEEDED
          where bukrs eq i_bukrs
          and   gjahr eq i_gjahr
          and   perio eq i_perio
          and   stcd2 eq i_stcd2
          and   accno eq i_accno .  "#EC CI_NOORDER
    endcase .
  endif .

  if lt_itab[] is not initial.
    select supplier as lifnr, suppliername as name1 from i_supplier into corresponding fields of table @lt_lifnr
      for all entries in @lt_itab
      where supplier = @lt_itab-accno.  "#EC CI_NOORDER

    select customer as kunnr, customername as name1 from i_customer into corresponding fields of table @lt_kunnr
      for all entries in @lt_itab
      where customer = @lt_itab-accno.  "#EC CI_NOORDER
  endif.

*
  sort lt_itab  by stcd2.
  sort lt_kunnr by kunnr.
  sort lt_lifnr by lifnr.

  loop at lt_itab .

    move-corresponding lt_itab to e_detail .

    read table lt_itab with key stcd2 = lt_itab-stcd2 binary search.

    move : lt_itab-stcd1 to e_detail-stcd1 ,
           lt_itab-land1 to e_detail-land1 .
*           'TRY'         to e_detail-waers .

    case lt_itab-btype .
      when 'D' .
        read table lt_kunnr with key kunnr = lt_itab-accno binary search.
        move lt_kunnr-name1 to e_detail-name1 .
      when 'K' .
        read table lt_lifnr with key lifnr = lt_itab-accno binary search.
        move lt_lifnr-name1 to e_detail-name1 .
    endcase .

    perform user_exit_account_name(zem_p000) using    lt_itab-btype "#EC PF_NUM_ARG
                                                      lt_itab-accno
                                             changing e_detail-name1  .

    select single documentreferenceid from i_journalentry into @e_detail-xblnr
                       where companycode       eq @e_detail-bukrs
                         and accountingdocument eq @e_detail-belnr
                         and fiscalyear        eq @e_detail-gjahr.

    lv_dntam = e_detail-dntam.
    lv_dtxam = e_detail-dtxam.
    lv_dtamn = e_detail-dtamn.
    lv_wntam = e_detail-wntam.
    lv_wtxam = e_detail-wtxam.
    lv_wtamn = e_detail-wtamn.
    lv_bldat = e_detail-bldat.
    lv_cpudt = e_detail-cpudt.

    condense: lv_dntam no-gaps,
              lv_dtxam no-gaps,
              lv_dtamn no-gaps,
              lv_wntam no-gaps,
              lv_wtxam no-gaps,
              lv_wtamn no-gaps,
              lv_bldat no-gaps,
              lv_cpudt no-gaps.

    netwr: lv_dntam e_detail-dntams,
           lv_dtxam e_detail-dtxams,
           lv_dtamn e_detail-dtamns,
           lv_wntam e_detail-wntams,
           lv_wtxam e_detail-wtxams,
           lv_wtamn e_detail-wtamns.

    date:  lv_bldat e_detail-bldat,
           lv_cpudt e_detail-cpudt.

    append e_detail .
  endloop .

endfunction.
