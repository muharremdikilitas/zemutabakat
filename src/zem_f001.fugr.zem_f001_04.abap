function zem_f001_04 .
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_MTYPE) TYPE  ZEM_DE_002
*"     REFERENCE(I_BUKRS) TYPE  BUKRS
*"     REFERENCE(I_GJAHR) TYPE  GJAHR
*"     REFERENCE(I_PERIO) TYPE  ZEM_DE_011
*"     REFERENCE(I_STCD2) TYPE  STCD2
*"     REFERENCE(I_BTYPE) TYPE  ZEM_DE_018
*"     REFERENCE(I_ACCNO) TYPE  ZEM_DE_020
*"  TABLES
*"      E_WAECOL TYPE  ZEM_TT004
*"----------------------------------------------------------------------
*
  data : lt_itab type zem_t050 occurs 0 with header line .

  data : begin of lt_waecol occurs 0 ,
           btype type zem_t050-btype,
           stcd2 type c length 11,
           accno type zem_t050-accno,
           wntam type p length 12 decimals 2,
           waers type waers,
           invcn type i,
         end of lt_waecol            .

*
  data : begin of lt_kunnr occurs 0 ,
           kunnr type kunnr,
           name1 type c length 35,
         end of lt_kunnr            .
*
  data : begin of lt_lifnr occurs 0 ,
           lifnr type lifnr,
           name1 type c length 35,
         end of lt_lifnr            .

  select single @abap_true from zem_t004 into @data(lv_dummy). "#EC CI_NOFIELD

*  case i_mtype .
*    when '03' . " BA
*      select * from zem_t051 into table lt_itab "#EC CI_ALL_FIELDS_NEEDED
*        where bukrs eq i_bukrs
*        and   gjahr eq i_gjahr
*        and   perio eq i_perio
*        and   stcd2 eq i_stcd2
*        and   accno eq i_accno
*        and   btype eq i_btype .
*    when '04' . " BS
*      select * from zem_t050 into table lt_itab "#EC CI_ALL_FIELDS_NEEDED
*        where bukrs eq i_bukrs
*        and   gjahr eq i_gjahr
*        and   perio eq i_perio
*        and   stcd2 eq i_stcd2
*        and   accno eq i_accno
*        and   btype eq i_btype .
*  endcase .

  if lt_itab[] is not initial.
    select supplier     as lifnr,
           suppliername as name1
      from i_supplier
      for all entries in @lt_itab
      where supplier = @lt_itab-accno
      into corresponding fields of table @lt_lifnr.

    select customer     as kunnr,
           customername as name1
      from i_customer
      for all entries in @lt_itab
      where customer = @lt_itab-accno
      into corresponding fields of table @lt_kunnr.
  endif.


* Collect Table ..
  loop at lt_itab .

    move : lt_itab-stcd2 to lt_waecol-stcd2 ,
           lt_itab-wntam to lt_waecol-wntam ,
           lt_itab-waers to lt_waecol-waers ,
           lt_itab-btype to lt_waecol-btype ,
           lt_itab-accno to lt_waecol-accno ,
           1             to lt_waecol-invcn .

    collect lt_waecol .

  endloop .

*
  sort lt_itab  by stcd2.
  sort lt_kunnr by kunnr.
  sort lt_lifnr by lifnr.

  loop at lt_waecol .

    move-corresponding lt_waecol to e_waecol .

    read table lt_itab with key stcd2 = lt_waecol-stcd2 binary search.

    move : lt_itab-stcd1  to e_waecol-stcd1 ,
           lt_itab-land1  to e_waecol-land1 .

    case lt_waecol-btype .
      when 'D' .
        read table lt_kunnr with key kunnr = lt_itab-accno binary search.
        move lt_kunnr-name1 to e_waecol-name1 .
      when 'K' .
        read table lt_lifnr with key lifnr = lt_itab-accno binary search.
        move lt_lifnr-name1 to e_waecol-name1 .
    endcase .

    perform user_exit_account_name(zem_p000) using    lt_waecol-btype   "#EC PF_NUM_ARG
                                                      lt_waecol-accno
                                             changing e_waecol-name1  .

    if lt_itab-xcpdk eq 'X' .
      move lt_itab-name1 to e_waecol-name1 .
    endif .

    netwr e_waecol-wntam e_waecol-wntam .

    append e_waecol .
  endloop .

endfunction.
