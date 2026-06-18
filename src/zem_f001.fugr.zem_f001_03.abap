function zem_f001_03 .
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_MTYPE) TYPE  ZEM_DE_002 OPTIONAL
*"     VALUE(I_BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(I_GJAHR) TYPE  GJAHR OPTIONAL
*"     VALUE(I_PERIO) TYPE  ZEM_DE_011 OPTIONAL
*"     VALUE(I_STCD2) TYPE  STCD2 OPTIONAL
*"  TABLES
*"      E_ACCCOL TYPE  ZEM_TT003
*"----------------------------------------------------------------------
*

  data : begin of lt_acccol occurs 0 ,
           btype type zem_t050-btype,
           stcd2 type c length 11,
           accno type zem_t050-accno,
           dntam type p length 12 decimals 2,
           invcn type i,
         end of lt_acccol            .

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

  data lt_itab type zem_t050 occurs 0 with header line .

  select single @abap_true from zem_t004 into @data(lv_t004_exists). "#EC CI_NOFIELD


  if i_stcd2 = '0000000001'.
    clear:i_stcd2.
  endif.


  case i_mtype .
    when '03' . " BA
*      select stcd2 stcd1 land1 name1 btype accno dntam xcpdk
*        from zem_t051
*        into corresponding fields of table lt_itab
*        where bukrs eq i_bukrs
*        and   gjahr eq i_gjahr
*        and   perio eq i_perio
*        and   stcd2 eq i_stcd2 .
    when '04' . " BS
*      select stcd2 stcd1 land1 name1 btype accno dntam xcpdk
*        from zem_t050
*        into corresponding fields of table lt_itab
*        where bukrs eq i_bukrs
*        and   gjahr eq i_gjahr
*        and   perio eq i_perio
*        and   stcd2 eq i_stcd2.
  endcase .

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

    move : lt_itab-stcd2 to lt_acccol-stcd2 ,
           lt_itab-dntam to lt_acccol-dntam ,
           lt_itab-btype to lt_acccol-btype ,
           lt_itab-accno to lt_acccol-accno ,
           1             to lt_acccol-invcn .

    if lt_acccol-stcd2 is initial.
      lt_acccol-stcd2 = '0000000001'.
    endif.

    collect lt_acccol .

  endloop .

*
  sort lt_itab  by stcd2.
  sort lt_kunnr by kunnr.
  sort lt_lifnr by lifnr.

  loop at lt_acccol .

    move-corresponding lt_acccol to e_acccol .

    read table lt_itab with key stcd2 = lt_acccol-stcd2 binary search .

    move : lt_itab-stcd1 to e_acccol-stcd1 ,
           lt_itab-land1 to e_acccol-land1 ,
           'TRY'         to e_acccol-waers .

    case lt_acccol-btype .
      when 'D' .
        read table lt_kunnr with key kunnr = lt_acccol-accno binary search .
        move lt_kunnr-name1 to e_acccol-name1 .
      when 'K' .
        read table lt_lifnr with key lifnr = lt_acccol-accno binary search .
        move lt_lifnr-name1 to e_acccol-name1 .
    endcase .

    perform user_exit_account_name(zem_p000) using    lt_acccol-btype   "#EC PF_NUM_ARG
                                                      lt_acccol-accno
                                             changing e_acccol-name1  .

    if lt_itab-xcpdk eq 'X' .
      move lt_itab-name1 to e_acccol-name1 .
    endif .

    if lt_acccol-accno is initial .
      e_acccol-name1 = 'Belgede Cari Belirlenemedi!!!' .
    endif .

    netwr e_acccol-dntam e_acccol-dntam .

    append e_acccol .

  endloop .

endfunction.
