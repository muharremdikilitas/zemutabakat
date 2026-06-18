function zem_f001_13 .
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_MTYPE) TYPE  ZEM_DE_002 OPTIONAL
*"     VALUE(I_BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(I_GJAHR) TYPE  GJAHR OPTIONAL
*"     VALUE(I_PERIO) TYPE  ZEM_DE_011 OPTIONAL
*"     VALUE(I_STATU) TYPE  ZEM_DE_032 OPTIONAL
*"  EXPORTING
*"     REFERENCE(E_SUBRC) TYPE  SY-SUBRC
*"     REFERENCE(E_MDATA) TYPE  ZEM_T011
*"  TABLES
*"      E_DATA TYPE  ZEM_TT014
*"----------------------------------------------------------------------
*

  data : lt_t054     type zem_t054 occurs 0 with header line,
         lt_itab_mut type zem_t050 occurs 0 with header line,
         lt_itab_bey type zem_t050 occurs 0 with header line,
         ls_t003     type zem_t003,
         ls_data     type zem_s014,

         begin of lt_stdc_mut occurs 0 ,
           stcd2 type c length 11,
           dntam type p length 12 decimals 2,
           dnetm type p length 12 decimals 2,
           invcn type i,
         end of lt_stdc_mut          ,

         begin of lt_stdc_bey occurs 0 ,
           stcd2 type c length 11,
           dntam type p length 12 decimals 2,
           dnetm type p length 12 decimals 2,
           invcn type i,
         end of lt_stdc_bey      ,

         begin of lt_kunnr occurs 0 ,
           kunnr type kunnr,
           name1 type c length 35,
         end of lt_kunnr           ,

         begin of lt_lifnr occurs 0 ,
           lifnr type lifnr,
           name1 type c length 35,
         end of lt_lifnr            ,

         lv_seqno type zem_t003-seqno.

  e_subrc = 0 .

*  select * from zem_t004 up to 1 rows order by primary key. "#EC CI_ALL_FIELDS_NEEDED
*  endselect.

  select * into e_mdata from zem_t011 up to 1 rows "#EC CI_ALL_FIELDS_NEEDED
                                where bukrs eq i_bukrs
                                and   gjahr eq i_gjahr
                                and   perio eq i_perio
                                and   mtype eq i_mtype order by primary key.
  endselect.


  if e_mdata-statu eq '2'.

    case i_mtype .
      when '03' . " BA
*        select * from zem_t051 into table lt_itab_mut "#EC CI_ALL_FIELDS_NEEDED
*          where bukrs eq i_bukrs
*          and   gjahr eq i_gjahr
*          and   perio eq i_perio  .

*        select * from zem_t053 into table lt_itab_bey "#EC CI_ALL_FIELDS_NEEDED
*          where bukrs eq i_bukrs
*          and   gjahr eq i_gjahr
*          and   perio eq i_perio  .

      when '04' . " BS
*        select stcd2 dntam stcd1 land1 btype accno  from zem_t050 into CORRESPONDING FIELDS OF table lt_itab_mut "#EC CI_ALL_FIELDS_NEEDED
*          where bukrs eq i_bukrs
*          and   gjahr eq i_gjahr
*          and   perio eq i_perio.

*        select * from zem_t052 into table lt_itab_bey "#EC CI_ALL_FIELDS_NEEDED
*          where bukrs eq i_bukrs
*          and   gjahr eq i_gjahr
*          and   perio eq i_perio.
    endcase .

    if lt_itab_mut[] is not initial.
      select supplier     as lifnr,
             suppliername as name1
        from i_supplier
        for all entries in @lt_itab_mut
        where supplier = @lt_itab_mut-accno
        into corresponding fields of table @lt_lifnr.

      select customer     as kunnr,
             customername as name1
        from i_customer
        for all entries in @lt_itab_mut
        where customer = @lt_itab_mut-accno
        into corresponding fields of table @lt_kunnr.
    endif.


*   Collect Table ..

*   Mutabakat Tutarları ..
    loop at lt_itab_mut .

      move : lt_itab_mut-stcd2 to lt_stdc_mut-stcd2 ,
             lt_itab_mut-dntam to lt_stdc_mut-dntam ,
             lt_itab_mut-dntam to lt_stdc_mut-dnetm ,
             1                 to lt_stdc_mut-invcn .
      collect lt_stdc_mut .

    endloop .

*   Beyanname Tutarları ..
    loop at lt_itab_bey .

      move : lt_itab_bey-stcd2 to lt_stdc_bey-stcd2 ,
             lt_itab_bey-dntam to lt_stdc_bey-dntam ,
             lt_itab_bey-dntam to lt_stdc_bey-dnetm ,
             1                 to lt_stdc_bey-invcn .
      collect lt_stdc_bey .

    endloop .

*   BA/BS Tutarı altında kalan carilerin sildirilmesi için ..
*    delete lt_stdc_mut where dnetm lt zem_t004-netwr .

    move : i_bukrs to lt_t054-bukrs ,
           i_gjahr to lt_t054-gjahr ,
           i_perio to lt_t054-perio .

    loop at lt_stdc_mut where dnetm lt 5000 . "#EC CI_STDSEQ
      delete lt_stdc_bey where stcd2 eq lt_stdc_mut-stcd2 . "#EC CI_STDSEQ
    endloop .

*
    sort lt_itab_mut  by stcd2.
    sort lt_stdc_mut  by stcd2.
    sort lt_kunnr     by kunnr.
    sort lt_lifnr     by lifnr.

    loop at lt_stdc_bey .
**    loop at lt_stdc_mut .

      move-corresponding lt_stdc_bey to e_data .

      clear : lt_itab_mut , lt_stdc_mut .
      read table : lt_itab_mut with key stcd2 = lt_stdc_bey-stcd2 binary search,
                   lt_stdc_mut with key stcd2 = lt_stdc_bey-stcd2 binary search.


      move : lt_itab_mut-stcd1 to e_data-stcd1 ,
             lt_itab_mut-land1 to e_data-land1 ,
             'TRY'             to e_data-waers ,
             lt_stdc_mut-dntam to e_data-mtamo ,
             lt_stdc_mut-invcn to e_data-mtdcn ,
             lt_stdc_bey-dntam to e_data-mramo ,
             lt_stdc_bey-invcn to e_data-mrdcn .

      case lt_itab_mut-btype .
        when 'D' .

          read table lt_kunnr with key kunnr = lt_itab_mut-accno binary search.
          move lt_kunnr-name1 to e_data-name1 .

        when 'K' .
          read table lt_lifnr with key lifnr = lt_itab_mut-accno binary search.
          move lt_lifnr-name1 to e_data-name1 .

      endcase .

      if e_data-stcd2 is initial .

        e_data-stcd2 = '0000000001' .
        e_data-name1 = 'Hatalı Kayıtlar Mevcut!!!' .
        e_data-statu = '4'.

      else.

        select  max( seqno ) from zem_t003 into lv_seqno
          where stcd2 eq e_data-stcd2
          and   bukrs eq i_bukrs
          and   mtype eq i_mtype
          and   gjahr eq i_gjahr
          and   perio eq i_perio .


        move : lt_stdc_bey-dntam to e_data-beamo ,
               lt_stdc_bey-invcn to e_data-bedcn .


        select
          DCOUN
FORMN
MSTAT
MSTAT
NETWR
           into ls_t003 from zem_t003 up to 1 rows
                               where stcd2 eq e_data-stcd2
                               and   bukrs eq i_bukrs
                               and   seqno eq lv_seqno
                               and   mtype eq i_mtype
                               and   gjahr eq i_gjahr
                               and   perio eq i_perio
             order by primary key.
        endselect.

        if sy-subrc ne 0 .
          move : '6' to e_data-statu.
        else.
          move : ls_t003-mstat to e_data-statu.

          if ls_t003-mstat eq '3' or ls_t003-mstat eq '2'.

            move : ls_t003-netwr to e_data-beamo ,
                   ls_t003-dcoun to e_data-bedcn .

          endif.
        endif .


        select DCOUN
                NETWR
           from zem_t010 into CORRESPONDING FIELDS OF zem_t010 up to 1 rows
                 where formn eq ls_t003-formn
                 and   seqno eq lv_seqno
                 and   statu eq 3
          order by primary key.
        endselect.

        if sy-subrc eq 0 .

          move : zem_t010-netwr to e_data-beamo ,
                 zem_t010-dcoun to e_data-bedcn .

          replace all occurrences of '.' in e_data-beamo with ''.
          replace all occurrences of ',' in e_data-beamo with '.'.

        endif .

      endif .



      condense: e_data-mramo no-gaps,
                e_data-beamo no-gaps,
                e_data-byamo no-gaps,
                e_data-mtamo no-gaps.

      move-corresponding e_data to lt_t054 .
      append lt_t054 .

      append e_data. clear e_data.

    endloop .

    case i_mtype .
      when '03' . modify zem_t054 from table lt_t054 .
      when '04' . modify zem_t055 from table lt_t054 .
    endcase .

  else .

     data: lte_data type table of zem_t054,
           lse_data type zem_t054.

    case i_mtype .
      when '03' .
        select * from zem_t054 into corresponding fields of table lte_data "#EC CI_ALL_FIELDS_NEEDED
                where bukrs eq i_bukrs
                  and gjahr eq i_gjahr
                  and perio eq i_perio  .
      when '04' .
        select * from zem_t055 into corresponding fields of table lte_data "#EC CI_ALL_FIELDS_NEEDED
                where bukrs eq i_bukrs
                  and   gjahr eq i_gjahr
                  and   perio eq i_perio.
    endcase .

    loop at lte_data into lse_data.
      clear ls_data.
      MOVE-CORRESPONDING lse_data to ls_data.
      append ls_data to e_data.
      ENDLOOP.

    clear ls_data.
    loop at e_data into ls_data.

      select max( seqno ) from zem_t003 into lv_seqno
                         where stcd2 eq ls_data-stcd2
                           and mtype eq i_mtype
                           and bukrs eq i_bukrs
                           and gjahr eq i_gjahr
                           and perio eq i_perio.


      select mstat into ls_data-statu from zem_t003 up to 1 rows
                                      where stcd2 eq ls_data-stcd2
                                        and mtype eq i_mtype
                                        and bukrs eq i_bukrs
                                        and gjahr eq i_gjahr
                                        and perio eq i_perio
                                        and seqno eq lv_seqno order by primary key.
      endselect.

      if ls_data-statu is initial.
        move : '6' to ls_data-statu.
      endif.

      modify e_data from ls_data.

    endloop.

  endif .

endfunction.
