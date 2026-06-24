*&---------------------------------------------------------------------*
*&  include           zem_p018n_i03
*&---------------------------------------------------------------------*

define netwr .

  replace '.' with ',' into &1 .
  &2 = &1.
  condense &2 no-gaps.

end-of-definition .

class lcl_report definition.

  public section.

    constants co_x value 'X' .

    types : begin of ty_vendor,
              lifnr  type lifnr,
              kunnr  type kunnr,
              name1  type name1,
              land1  type land1,
              loevm  type loevm,
              sperr  type sperr,
              bloevm type loevm,
              bsperr type sperr,
            end of ty_vendor .

    types : begin of ty_list ,
              icon   type c LENGTH 4,
              lifnr  type lifnr,
              kunnr  type kunnr,
              name1  type name1,
              land1  type land1,
              cstxt  type txt50     , " Satıcı Cari Durumu
              cicon  type c LENGTH 4,
              dstxt  type txt50     , " Silme Göstergesi
              dicon  type c LENGTH 4,
              pstxt  type txt50     , " Hareket Durumu
              picon  type c LENGTH 4,
              ostxt  type txt50     , " ÖDK durumu
              oicon  type c LENGTH 4,
              mstxt  type txt50     , " Mail durumu
              micon  type c LENGTH 4,
              umskz  type umskz,
            "  wrbtr  type bseg-wrbtr,
              wrbtr  type p length 12 DECIMALS 2 ,
              waers  type waers,
           "   dmbtr  type bseg-dmbtr,
              dmbtr  type  p length 12 DECIMALS 2 ,
              waerd  type waers,
              gsber  type gsber,
              uname  type text200,
              loevm  type loevm,
              sperr  type sperr,
              bloevm type loevm,
              bsperr type sperr,
              btype  type emnam,
            end of ty_list .

    data : mt_list  type standard table of ty_list,
           ms_list  type ty_list.
"           mt_bukrs type standard table of rng_bukrs.


    methods :
      initialization,
      set_first_status,
      at_selection_screen,
      get_data returning value(r_subrc) type sy-subrc,
      set_data,
      progress_indicator importing i_text type any,
      check_fields,
      start_report,
      prepare_report,
      prepare_alv,
      counter returning value(r_count) type i,
      no_send_vendor,
      no_send_umskz,
      vendor_statu,
      mail_control,
      set_statu,
      get_balance ,
      delete_flag ,
      send_rec ,
      send_mail .

  protected section.

    data : mo_alv       type ref to cl_salv_table,
"           mo_detail    type ref to cl_salv_table,
"           mo_functions type ref to cl_salv_functions_list,
           mo_display   type ref to cl_salv_display_settings,
           mo_columns   type ref to cl_salv_columns_table,
           mo_column    type ref to cl_salv_column_table,
           mo_selection type ref to cl_salv_selections,
           mo_layout    type ref to cl_salv_layout,
           mo_events    type ref to cl_salv_events_table.
"           mo_sorts     type ref to cl_salv_sorts.
"           mo_agg       type ref to cl_salv_aggregations,
"           mo_exp_msg   type ref to cx_salv_msg.

    data : ms_key   type salv_s_layout_key.
"           ms_color type lvc_s_colo.

  private section.

    methods :
      create_alv,
      display_alv,
      set_pf_status,
      set_top_of_page,
      set_alv_properties,
      set_column_text
        importing i_fname type lvc_fname
                  i_text  type any,
*      set_sort
*        importing value(iv_col)  type lvc_fname
*                  value(iv_seq)  type salv_de_sort_sequence
*                  value(iv_subt) type sap_bool ,

      on_user_command for event added_function of cl_salv_events
        importing e_salv_function,

      on_link_click for event link_click of cl_salv_events_table.
"      on_after_user_command for event after_salv_function of cl_salv_events.
        "importing e_salv_function .

endclass.                    "lcl_report definition

*----------------------------------------------------------------------*
*       class lcl_report implementation
*----------------------------------------------------------------------*
class lcl_report implementation.

  method initialization .
return.
  endmethod .

  method set_first_status.
return.
  endmethod.

  method at_selection_screen.

        types: BEGIN OF ty_char1_range,
      sign type c LENGTH 1,
      option type c LENGTH 2,
      low type c LENGTH 1,
      high type c LENGTH 1,
      END OF ty_char1_range.

      types  tt_char1_range type STANDARD TABLE OF ty_char1_range WITH EMPTY KEY.
      data: lv_loevm type tt_char1_range,
            lv_sperr type tt_char1_range,
            lv_bloevm type tt_char1_range,
            lv_bsperr type tt_char1_range.
*-
    if p_loevm ne 'X' .
      data(ls_loevm) = value ty_char1_range(
        sign     = 'I'
        option   = 'NE'
        low      = 'X' ).
      append ls_loevm to gr_loevm .
    endif .

    if p_sperr  ne 'X' . append ls_loevm to gr_sperr  . endif .
    if p_bloevm ne 'X' . append ls_loevm to gr_bloevm . endif .
    if p_bsperr ne 'X' . append ls_loevm to gr_bsperr . endif .

  endmethod.

  method get_data.
*-
    data lt_vendor type table of ty_vendor .
    r_subrc = 0.
    progress_indicator( text-p01 ).

*-
  select ka~supplier              as lifnr,
       ka~customer              as kunnr,
       ka~suppliername          as name1,
       ka~country               as land1,
       ka~deletionindicator     as loevm,
       ka~postingisblocked      as sperr,
       kb~deletionindicator     as bloevm
       "kb~postingisblocked      as bsperr
  from i_supplier as ka
  inner join i_suppliercompany as kb
    on kb~supplier eq ka~supplier
  where ka~supplier in @s_lifnr
    and ka~deletionindicator in @gr_loevm
    and ka~postingisblocked in @gr_sperr
    and kb~deletionindicator in @gr_bloevm
    "and kb~postingisblocked in @gr_bsperr
    and kb~companycode eq @p_bukrs
    and kb~reconciliationaccount in @s_akont
    and ka~supplieraccountgroup in @s_ktokk
  into table @lt_vendor.  "#EC CI_NOORDER

    loop at lt_vendor into data(ls_vendor) .
      append initial line to mt_list assigning field-symbol(<fs_vendor>) .
      move-corresponding ls_vendor to <fs_vendor> .
    endloop .

    if sy-subrc <> 0. r_subrc = 4. return. endif.

  endmethod.

  method set_data .
*-
*- hiç gönderim yapılmayacak cariler ..
    me->delete_flag( ) .
    me->no_send_vendor( ) .
    me->mail_control( ) .
*- bakiye ve müşteri hareketi
    me->get_balance( ).
    me->vendor_statu( ) .

*- açık kalem bakiyesine göre ÖDK kontrolü ..
    me->no_send_umskz( ) .

*- Genel statü
    me->set_statu( ) .

  endmethod .

  method delete_flag .
*-
    loop at mt_list assigning field-symbol(<fs_list>) .
      if <fs_list>-sperr  eq 'X' or <fs_list>-bsperr eq 'X'
      or <fs_list>-loevm  eq 'X' or <fs_list>-bloevm eq 'X'.
        <fs_list>-dstxt = text-s06 .
        <fs_list>-dicon = icon_cancel .
      else .
        <fs_list>-dicon = icon_okay .
      endif .
    endloop .

  endmethod .
  method no_send_vendor .
*-
*-
    data lr_accno type range of zem_t018-accno .
    data ls_accno_r like line of lr_accno .

    if mt_list is not initial .
      select accno from zem_t018 into table @data(lt_t018)
         where bukrs eq @p_bukrs
         and   mtype eq '02' .  "#EC CI_NOORDER

      loop at lt_t018 into data(ls_t018) where accno is not initial . "#EC CI_STDSEQ
        ls_accno_r-sign = 'I' .
        find '*' in ls_t018-accno .

        if sy-subrc eq 0 .
          ls_accno_r-option = 'CP' .
        else .
          ls_accno_r-option = 'EQ' .
        endif .
        ls_accno_r-low = ls_t018-accno .

        call function 'CONVERSION_EXIT_ALPHA_INPUT'
          exporting
            input  = ls_accno_r-low
          importing
            output = ls_accno_r-low.

        append ls_accno_r to lr_accno .

      endloop .

    endif .

    if p_nsend ne 'X' .
      if lr_accno is not initial .
        loop at mt_list into ms_list where lifnr in lr_accno .  "#EC CI_STDSEQ
          delete mt_list .
        endloop .
      endif .
    else .
      if lr_accno is not initial .
        loop at mt_list assigning field-symbol(<fs_list>) where lifnr in lr_accno . "#EC CI_STDSEQ
          <fs_list>-cstxt = text-s01 .
          <fs_list>-cicon = icon_cancel .
        endloop .
      endif .
    endif .

    clear ms_list .
    ms_list-cicon = icon_okay .
    modify mt_list from ms_list transporting cicon
      where cicon eq space .  "#EC CI_STDSEQ

**-
*    if mt_list is not initial .
*      select * from zem_t028 into table @data(lt_t028)
*        for all entries in @mt_list
*        where btype eq 'K'
*        and   bukrs eq @p_bukrs
*        and   accno eq @mt_list-lifnr .
*    endif .
*
*    if p_nsend ne 'X' .
*      loop at lt_t028 into data(ls_t028) .
*        delete mt_list where lifnr eq ls_t028-accno .
*      endloop .
*      clear ms_list .
*      ms_list-cicon = icon_okay .
*      modify mt_list from ms_list transporting cicon
*        where cicon eq space .
*    else .
*      loop at mt_list assigning field-symbol(<fs_list>) .
*        read table lt_t028 into ls_t028 with key accno = <fs_list>-lifnr .
*        if sy-subrc eq 0 .
*          <fs_list>-cstxt = text-s01 .
*          <fs_list>-cicon = icon_cancel .
*        else .
*          <fs_list>-cicon = icon_okay .
*        endif .
*      endloop .
*    endif .

  endmethod .
  method no_send_umskz.
*-
    data lr_umskz type range of umskz .
    data ls_umskz like line of lr_umskz .
    DATA lt_t029 TYPE TABLE OF zem_t029.
*-
    select MANDT
BUKRS
BTYPE
ODK
DURUM from zem_t029 into CORRESPONDING FIELDS OF table lt_t029
       where btype eq 'K'
       and   bukrs eq p_bukrs .  "#EC CI_NOORDER

    ls_umskz-sign = 'I' .
    ls_umskz-option = 'EQ' .

    loop at lt_t029 into data(ls_t029) where durum eq '1' . "#EC CI_STDSEQ
      ls_umskz-low = ls_t029-odk . append ls_umskz to lr_umskz .
    endloop .

*- İcralık ÖDK lar..
    if lr_umskz[] is not initial .
      loop at mt_list into ms_list where umskz in lr_umskz .  "#EC CI_STDSEQ
        ms_list-oicon = icon_cancel .
        ms_list-ostxt = text-s02 .
        modify mt_list from ms_list .
      endloop .
    endif .

    clear lr_umskz .
    loop at lt_t029 into ls_t029 where durum eq '2' . "#EC CI_STDSEQ
      ls_umskz-low = ls_t029-odk . append ls_umskz to lr_umskz .
    endloop .

*- Gönderilmeyecek ÖDK lar..
    if lr_umskz[] is not initial .
      loop at mt_list into ms_list where umskz in lr_umskz .  "#EC CI_STDSEQ
        ms_list-oicon = icon_failure .
        ms_list-ostxt = text-s03 .
        modify mt_list from ms_list .
      endloop .
    endif .

    if p_odk ne 'X' .
      loop at mt_list into ms_list where icon eq icon_led_red . "#EC CI_STDSEQ
        delete mt_list where lifnr eq ms_list-lifnr . "#EC CI_STDSEQ
      endloop .
    endif .

    loop at mt_list assigning field-symbol(<fs_list>) where oicon is initial  "#EC CI_STDSEQ
                                                      and   umskz is not initial .
      <fs_list>-oicon = icon_okay .
    endloop .

  endmethod .
  method vendor_statu .
*-
    data lt_vend type table of lifnr .
    data lr_budat type range of budat .
    data ls_budat like line  of lr_budat .

     check mt_list is not initial.
    if p_yearc ne 'X' .
*{   REPLACE        CEQK900200                                        1
*\      select lifnr from bsik into table lt_vend
*\        for all entries in mt_list
*\        where bukrs eq p_bukrs
*\        and   monat in s_monat
*\        and   gjahr eq p_datum+0(4)
*\        and   lifnr eq mt_list-lifnr
*\        group by lifnr .

      select lifnr from bsik into table lt_vend "#EC CI_FAE_NO_LINES_OK
        for all entries in mt_list
        where bukrs eq p_bukrs
        and   monat in s_monat
        and   gjahr eq p_datum+0(4)
        and   lifnr eq mt_list-lifnr.  "#EC CI_NOORDER

        IF sy-subrc IS INITIAL.
          SORT lt_vend.
          DELETE ADJACENT DUPLICATES FROM lt_vend.
        ENDIF.


*}   REPLACE

*{   REPLACE        CEQK900200                                        2
*\      select lifnr from bsak appending table lt_vend
*\        for all entries in mt_list
*\        where bukrs eq p_bukrs
*\        and   monat in s_monat
*\        and   gjahr eq p_datum+0(4)
*\        and   lifnr eq mt_list-lifnr
*\        group by lifnr  .
      select lifnr from bsak appending table lt_vend  "#EC CI_FAE_NO_LINES_OK
        for all entries in mt_list
        where bukrs eq p_bukrs
        and   monat in s_monat
        and   gjahr eq p_datum+0(4)
        and   lifnr eq mt_list-lifnr.

        IF sy-subrc IS INITIAL.
          SORT lt_vend.
          DELETE ADJACENT DUPLICATES FROM lt_vend.
        ENDIF.
*}   REPLACE
    else .
      ls_budat-sign = 'I' .
      ls_budat-option = 'BT' .
      ls_budat-low  = p_datum - 365 .
      ls_budat-high = p_datum .

      append ls_budat to lr_budat .
*{   REPLACE        CEQK900200                                        3
*\      select lifnr from bsik into table lt_vend
*\        for all entries in mt_list
*\        where bukrs eq p_bukrs
*\        and   budat in lr_budat
*\        and   lifnr eq mt_list-lifnr
*\        group by lifnr .
      select lifnr from bsik into table lt_vend "#EC CI_FAE_NO_LINES_OK
        for all entries in mt_list
        where bukrs eq p_bukrs
        and   budat in lr_budat
        and   lifnr eq mt_list-lifnr.  "#EC CI_NOORDER

        IF sy-subrc IS INITIAL.
          SORT lt_vend.
          DELETE ADJACENT DUPLICATES FROM lt_vend.
        ENDIF.
*}   REPLACE

*{   REPLACE        CEQK900200                                        4
*\      select lifnr from bsak appending table lt_vend
*\        for all entries in mt_list
*\        where bukrs eq p_bukrs
*\        and   budat in lr_budat
*\        and   lifnr eq mt_list-lifnr
*\        group by lifnr  .

      select lifnr from bsak appending table lt_vend  "#EC CI_FAE_NO_LINES_OK
        for all entries in mt_list
        where bukrs eq p_bukrs
        and   budat in lr_budat
        and   lifnr eq mt_list-lifnr.

        IF sy-subrc IS INITIAL.
          SORT lt_vend.
          DELETE ADJACENT DUPLICATES FROM lt_vend.
        ENDIF.
*}   REPLACE

    endif .

    loop at mt_list assigning field-symbol(<fs_list>) .
      read table lt_vend TRANSPORTING NO FIELDS with key table_line = <fs_list>-lifnr . "#EC CI_STDSEQ
      if sy-subrc ne 0 .
        <fs_list>-pstxt = text-s04 .
        <fs_list>-picon = icon_cancel .
***        if p_proce ne 'X' . delete mt_list . endif .
      else .
        <fs_list>-picon = icon_okay .
      endif .
    endloop .

*- Gönderilmiş Mutabakat Statüsü
  if mt_list is not initial.
    if p_sent eq 'X' .
      select accno from zem_t003 into table @data(lt_t003)
        for all entries in @mt_list
        where bukrs eq @p_bukrs
        and   accno eq @mt_list-lifnr
        and   mtype eq '02'
        and   budat eq @p_datum .  "#EC CI_NOORDER

      loop at lt_t003 into data(ls_t003).
        delete mt_list where lifnr eq ls_t003-accno . "#EC CI_STDSEQ
      endloop .
    endif .
endif.

  endmethod .
  method mail_control .
*-
    select accno from zem_t015 into table @data(lt_t015)
      where btype eq 'K'
      and  bukrs eq @p_bukrs
      and ( pafkt eq '99' or  pafkt eq '97' ).  "#EC CI_NOORDER

    loop at mt_list assigning field-symbol(<fs_list>) .
      read table lt_t015 TRANSPORTING NO FIELDS with key accno = <fs_list>-lifnr .  "#EC CI_STDSEQ
      if sy-subrc ne 0 .
        <fs_list>-mstxt = text-s05 .
        <fs_list>-micon = icon_cancel .
        if p_mail ne 'X' . delete mt_list . endif .
      else .
        <fs_list>-micon = icon_okay .
      endif .
    endloop .

  endmethod .
  method set_statu .
*-
    loop at mt_list assigning field-symbol(<fs_list>) where mstxt is not initial "#EC CI_STDSEQ  " Mail adresi yok
                                                      or    cstxt is not initial . " Gönderilmeyecek işaretli

      move icon_led_red to <fs_list>-icon .
    endloop .

*- İcralık ÖDK lı cariler..
    clear ms_list .
    ms_list-icon = icon_led_red .
    loop at mt_list assigning <fs_list> where oicon eq icon_cancel .  "#EC CI_STDSEQ  " İcra ödk
      modify mt_list from ms_list transporting icon
        where lifnr eq <fs_list>-lifnr .  "#EC CI_STDSEQ
    endloop .

*- Gönderilmeyecek ÖDK lar..
    loop at mt_list assigning <fs_list> where icon  eq space  "#EC CI_STDSEQ
                                        and   oicon eq icon_failure.
      move icon_led_yellow to <fs_list>-icon .
    endloop .

*- Caride sadece gönderilmeyecek ÖDK varsa kırmızıya dönmesi..
    loop at mt_list assigning <fs_list> where icon  eq icon_led_yellow .  "#EC CI_STDSEQ
      loop at mt_list into ms_list where lifnr eq <fs_list>-lifnr "#EC CI_STDSEQ "#EC CI_NESTED
                                   and   umskz ne <fs_list>-umskz
                                   and   oicon ne icon_failure .
      endloop .
      if sy-subrc ne 0 . move icon_led_red to <fs_list>-icon . endif .
    endloop .

*- Gönderilecek cariler..
    loop at mt_list assigning <fs_list> where mstxt is initial  "#EC CI_STDSEQ " Mail adresi yok
                                        and   cstxt is initial " Gönderilmeyecek işaretli
                                        and   ostxt is initial " Ödk durumu
                                        and   icon  is initial." Önceden statü belirlenmediyse
      move icon_led_green to <fs_list>-icon .
    endloop .

    clear ms_list .
    ms_list-icon = icon_led_red .

    case 'X' .
      when p_perio.
        modify mt_list from ms_list transporting icon
          where wrbtr eq 0  "#EC CI_STDSEQ
          and   dmbtr eq 0
          and   picon eq icon_cancel
          and   icon  eq icon_led_green .
      when p_zerob.
        modify mt_list from ms_list transporting icon
          where wrbtr eq 0  "#EC CI_STDSEQ
          and   dmbtr eq 0
          and   icon  eq icon_led_green .
      when p_allpr.
    endcase .

  endmethod .
  method get_balance .
*-
    data lt_balance type table of bapi3008_3 .
    data lt_list_temp like mt_list .

    lt_list_temp[] = mt_list[] . clear mt_list .

    loop at lt_list_temp assigning field-symbol(<fs_list_tmp>) where cicon eq icon_okay .  "#EC CI_STDSEQ  " Gönderilmeyecek kontrolü
      clear lt_balance[] .
      call function 'BAPI_AP_ACC_GETKEYDATEBALANCE'
        exporting
          companycode  = p_bukrs
          vendor       = <fs_list_tmp>-lifnr
          keydate      = p_datum
          balancespgli = 'X'
        tables
          keybalance   = lt_balance.

      if p_umskz ne 'X' . delete lt_balance where sp_gl_ind is not initial . endif .  "#EC CI_STDSEQ

      loop at lt_balance into data(ls_balance)  "#EC CI_NESTED
        where sp_gl_ind is not initial  "#EC CI_STDSEQ
        and   sp_gl_ind not in s_umskz .
        delete lt_balance .
      endloop.

      loop at lt_balance into ls_balance .  "#EC CI_NESTED
        append initial line to mt_list assigning field-symbol(<fs_list>) .
        move-corresponding <fs_list_tmp> to <fs_list> .
        move : ls_balance-sp_gl_ind   to <fs_list>-umskz ,
               ls_balance-currency    to <fs_list>-waers ,
               ls_balance-t_curr_bal  to <fs_list>-wrbtr ,
               ls_balance-loc_currcy  to <fs_list>-waerd ,
               ls_balance-lc_bal      to <fs_list>-dmbtr ,
               text-t06               to <fs_list>-btype .
        if p_bukrs eq 'HU01' .
          <fs_list>-wrbtr = <fs_list>-wrbtr / 100 .
          <fs_list>-dmbtr = <fs_list>-dmbtr / 100 .
        endif .
      endloop .

*- Customer Balance ..
      data lt_cust_balance type table of bapi3007_3 .

      if <fs_list_tmp>-kunnr is not initial and p_custb eq 'X' .
        clear lt_cust_balance[] .
        call function 'BAPI_AR_ACC_GETKEYDATEBALANCE'
          exporting
            companycode  = p_bukrs
            customer     = <fs_list_tmp>-kunnr
            keydate      = p_datum
            balancespgli = 'X'
          tables
            keybalance   = lt_cust_balance.

        if p_umskz ne 'X' . delete lt_cust_balance where sp_gl_ind is not initial . endif . "#EC CI_STDSEQ

        loop at lt_cust_balance into data(ls_cust_balance)  "#EC CI_NESTED
          where sp_gl_ind is not initial  "#EC CI_STDSEQ
          and   sp_gl_ind not in s_umskz .
          delete lt_cust_balance .
        endloop.

        loop at lt_cust_balance into ls_cust_balance .  "#EC CI_NESTED
          append initial line to mt_list assigning <fs_list> .
          move-corresponding <fs_list_tmp> to <fs_list> .
          move : ls_cust_balance-sp_gl_ind   to <fs_list>-umskz ,
                 ls_cust_balance-currency    to <fs_list>-waers ,
                 ls_cust_balance-t_curr_bal  to <fs_list>-wrbtr ,
                 ls_cust_balance-loc_currcy  to <fs_list>-waerd ,
                 ls_cust_balance-lc_bal      to <fs_list>-dmbtr ,
                 text-t05                    to <fs_list>-btype .
        endloop .
      endif .

    endloop .

    loop at lt_list_temp assigning <fs_list_tmp> .
      read table mt_list assigning <fs_list> with key lifnr = <fs_list_tmp>-lifnr .   "#EC CI_STDSEQ
      if sy-subrc ne 0 . append <fs_list_tmp> to mt_list . endif .
    endloop .

*- begin of *- istasyonlar için iş alanı ayrıştırma *-
    data lv_lifnr type lifnr .
    data lv_begda type begda .
*    data : begin of ls_bsiak ,
*             gsber type bseg-gsber,
*             shkzg type bseg-shkzg,
*             db    type i,
*           end of ls_bsiak .


            types : begin of  ty_bsiak,
             gsber type gsber,
             shkzg type shkzg,
             db    type i,
           end of ty_bsiak .

*    data : begin of ls_acc  ,
*             lifnr type bsik-lifnr,
*             gsber type bsik-gsber,
*           end of ls_acc .

    data ls_bsiak type ty_bsiak.
    data lt_bsiak type table of ty_bsiak .
"    data lt_acc like table of ls_acc .

    lv_begda = p_datum - 70 .
    lv_begda = lv_begda+0(6) && '01' .

    loop at mt_list assigning <fs_list> .
      lv_lifnr = <fs_list>-lifnr .

      at new lifnr .
        clear :  lt_bsiak[] .

*        select gsber  count( * ) as db from bsik into corresponding fields of table lt_bsiak
*          where bukrs eq p_bukrs
*          and   budat le p_datum
*          and   budat ge lv_begda
*          and   lifnr eq lv_lifnr
*          and   umskz eq space
*          group by gsber .
*
*        select gsber   count( * ) as db from bsak appending corresponding fields of table lt_bsiak
*          where bukrs eq p_bukrs
*          and   budat le p_datum
*          and   budat ge lv_begda
*          and   lifnr eq lv_lifnr
*          and   umskz eq space
*          group by gsber .
*
*        if lt_bsiak[] is initial .
*          select gsber  count( * ) as db from bsik into corresponding fields of table lt_bsiak
*            where bukrs eq p_bukrs
*            and   lifnr eq lv_lifnr
*            and   umskz eq space
*            group by gsber .
*        endif .

        if lt_bsiak[] is not initial .

          clear ms_list .
          sort lt_bsiak by db descending. "#EC CI_SORTLOOP
          read table lt_bsiak into ls_bsiak index 1 .
*          move : lv_lifnr       to ls_acc-lifnr ,
*                 ls_bsiak-gsber to ls_acc-gsber .
         " append ls_acc to lt_acc .

*          loop at lt_gsber into data(ls_gsber) where gsber = ls_bsiak-gsber .
*            ms_list-uname = ms_list-uname && |,| && ls_gsber-uname .
*          endloop .
          shift ms_list-uname left deleting leading ',' .
          ms_list-gsber = ls_bsiak-gsber .

          modify mt_list from ms_list transporting gsber uname
            where lifnr eq lv_lifnr . "#EC CI_STDSEQ

        endif .
      endat .
    endloop .

*- end of   *- istasyonlar için iş alanı ayrıştırma *-

  endmethod .
  method send_rec .
*-
    loop at mt_list into data(ls_list) where icon eq icon_led_green . "#EC CI_STDSEQ
      move : ls_list to ms_list .
      at new lifnr .
        me->send_mail( ) .
      endat .
    endloop .
  endmethod .
  method send_mail .

    TYPES: BEGIN OF ty_t074t,
         financialaccounttype   TYPE koart,
         specialglcode         TYPE c LENGTH 4,
         language              TYPE spras,
         specialglcodename     TYPE ktext,
         specialglcodelongname TYPE ltext,
       END OF ty_t074t.
*-
    data ls_accdata type zem_s018 .
    data lv_umscs    type xfeld.
    data lv_sitems   type xfeld.
    data lv_oitems   type xfeld.
    data lv_satitems type xfeld.
    data lv_musitems type xfeld.
    data lt_fields   type tihttpnvp.
    data lv_exview   type c.
    data lv_name     type  char12.
    data lv_netbk_type type zem_t005-netbk.
"    data lv_subrc     type sy-subrc .
    data lt_recdtl    type zem_tt018.
    data lt_recdtl2   type zem_tt018.
    data lt_t016      type zem_tt016.
    data lt_t027      type zem_tt027.
"    data lv_tabix     type sy-tabix .
    data lv_netwr(16) type c .
    data lv_nettr(16) type c .
    data lv_shkzg     type shkzg.
"    data lv_shtxt     type string.
    data lv_shkzx(1)  type c.
    data lv_shkzxt(1) type c.
    data lv_rowtypetr type string.
    data lv_rowtypeen type string.
"    data lv_rowodk    type c.
    data lv_countlt   type i value 0.
    data lv_lentxt    type string.
"    data ls_t024e     type zem_t024.
    data lt_t024e     type standard table of zem_t024.
    data ls_t024      type zem_t024.
    data lt_t024      type standard table of zem_t024.
    data ls_t074t     type ty_t074t.
    data lt_t074t     type standard table of ty_t074t.
"    data ls_t074te    type t074t.
  "  data lt_t074te    type standard table of t074t.
    data lv_gtxttr    type string.
    data lv_gtxten    type string.

*-
*    select * from zem_t005 into @data(ls_t005) up to 1 rows "#EC CI_ALL_FIELDS_NEEDED
*      where bukrs eq @p_bukrs .
*    endselect.

*    select * from zem_t017 into table @data(lt_t017) "#EC CI_ALL_FIELDS_NEEDED
*      where bukrs eq @p_bukrs
*      and   btype eq 'K' .

    check ms_list-icon eq icon_led_green .
*-
    lv_netbk_type = 'X'.

*- header
    ls_accdata-mtype = '02' .
    ls_accdata-bukrs = p_bukrs .
    ls_accdata-accno = ms_list-lifnr .
    ls_accdata-name1 = ms_list-name1 .
    ls_accdata-land1 = ms_list-land1 .
    ls_accdata-budat = p_datum+6(2) && '.' && p_datum+4(2) && '.' && p_datum+0(4) .
*- other variable
    lv_umscs  = 'X'.
    lv_sitems = 'X'.
    lv_oitems = 'X'.
    lv_netbk_type = 'X'.
    lv_exview = 'X' .

    lv_name = ms_list-uname .
    if lv_name is initial . lv_name = 'JOBUSER'. endif .


*    read table lt_t017 into data(ls_t017)
*      with key accno = ms_list-lifnr.
*
*    if sy-subrc = 0 and ls_t017-bares is not initial. lv_name = ls_t017-bares. endif.

*- SPGL ind..
    loop at mt_list into data(ls_list_tmp) where lifnr eq ms_list-lifnr "#EC CI_STDSEQ
                                           and   umskz ne space
                                           and   oicon eq space .
      append initial line to lt_t016 assigning field-symbol(<fs_t016>) .
      <fs_t016>-sign = 'I' .
      <fs_t016>-sign = 'EQ' .
      move ls_list_tmp-umskz to <fs_t016>-low .
    endloop .
*- rec items ..
    loop at mt_list into ls_list_tmp where lifnr eq ms_list-lifnr "#EC CI_STDSEQ
                                     and   icon  eq icon_led_green .

      select * from zem_t024 into table lt_t024 "#EC CI_ALL_FIELDS_NEEDED
        where btype = 'K'
        order by primary key.
      select * from t074t into table lt_t074t "#EC CI_ALL_FIELDS_NEEDED
        where koart = 'K' order by primary key.

      "lv_tabix = sy-tabix.
      replace all occurrences of cl_abap_char_utilities=>horizontal_tab in ls_list_tmp-name1 with ''.
      replace all occurrences of cl_abap_char_utilities=>newline in ls_list_tmp-name1 with ''.
      replace all occurrences of cl_abap_char_utilities=>cr_lf   in ls_list_tmp-name1 with ''.
      replace all occurrences of '/' in ls_list_tmp-name1 with ''.
      replace all occurrences of '#' in ls_list_tmp-name1 with ''.

      lv_netwr = ls_list_tmp-wrbtr.
      lv_nettr = ls_list_tmp-dmbtr.

      condense: lv_netwr no-gaps,
                lv_nettr no-gaps.

      if ls_list_tmp-wrbtr lt 0 .
        replace all occurrences of '-' in lv_netwr with ''.
        lv_shkzg = 'H'.
        lv_shkzx = '-'.
        "lv_shtxt = 'Alacak'.
      elseif ls_list_tmp-dmbtr gt 0.
        lv_shkzg = 'S'.
        lv_shkzx = ''.
        "lv_shtxt = 'Borç'.
      endif.

      if ls_list_tmp-dmbtr lt 0 .
        replace all occurrences of '-' in lv_nettr with ''.
        lv_shkzxt = '-' .
      else .
        lv_shkzxt = '' .
      endif .

      netwr : lv_netwr lv_netwr ,
              lv_nettr lv_nettr .

*alt satır
   lv_rowtypetr = lv_rowtypeen = ''.

      lv_rowtypetr = ls_list_tmp-btype .
      case lv_rowtypetr .
        when text-t05 . lv_rowtypeen = text-t07.
        when text-t06 . lv_rowtypeen = text-t08.
      endcase .

      if  ls_list_tmp-umskz is not initial.

        "lv_rowodk = ls_list_tmp-umskz.
        clear: ls_t024 , lv_gtxttr , lv_gtxten.

        loop at lt_t024 into ls_t024 where umskz =  ls_list_tmp-umskz.  "#EC CI_STDSEQ  "#EC CI_NESTED
          append ls_t024 to lt_t024e. clear: ls_t024.
        endloop.

        clear: ls_t024.
        read table lt_t024e into ls_t024 with  key umskz = ls_list_tmp-umskz spras = 'T'.  "#EC CI_STDSEQ
        if ls_t024 is not initial.
          concatenate ls_list_tmp-umskz  '-' ls_t024-umtxt into
          lv_gtxttr separated by space.
        endif.

        clear : ls_t024.
        read table lt_t024e into ls_t024 with  key umskz =  "#EC CI_STDSEQ
        ls_list_tmp-umskz spras = 'E'.
        if ls_t024 is not initial.
          concatenate ls_list_tmp-umskz  '-' ls_t024-umtxt into
          lv_gtxten separated by space.
        endif.

        if lv_gtxten  is initial or  lv_gtxttr  is initial.
          clear: lv_gtxttr ,lv_gtxten.
          loop at lt_t074t into ls_t074t where specialglcode =  "#EC CI_STDSEQ  "#EC CI_NESTED
          ls_list_tmp-umskz.
          "  append ls_t074t to "lt_t074te.
            clear: ls_t074t.
          endloop.
          clear: ls_t074t.
          if  lv_gtxttr is initial.
            read table lt_t074t into ls_t074t "#EC CI_STDSEQ
            with  key specialglcode = ls_list_tmp-umskz language  = 'T'.

            concatenate ls_list_tmp-umskz  '-' ls_t074t-specialglcodelongname
            into lv_gtxttr separated by space.
          endif.

          clear: ls_t074t.

          if  lv_gtxten is initial.
            read table lt_t074t into ls_t074t "#EC CI_STDSEQ
            with  key specialglcode = ls_list_tmp-umskz language  = 'E'.
            concatenate ls_list_tmp-umskz  '-' ls_t074t-specialglcodelongname
            into lv_gtxten separated by space.
          endif.
        endif.
        concatenate lv_rowtypetr '(' lv_gtxttr ')'
        into lv_rowtypetr separated by space.
        concatenate lv_rowtypeen '(' lv_gtxten ')'
        into lv_rowtypeen separated by space.

      else.
        "lv_rowodk = ''.
      endif.

      if ls_list_tmp-dmbtr lt 0 .
        replace all occurrences of '-' in lv_nettr with ''.
        lv_shkzxt = '-' .
      else .
        lv_shkzxt = '' .
      endif .

      lv_lentxt = lv_countlt.
      data lv_txt      type string .
      append initial line to lt_fields assigning field-symbol(<fs_fields>) .
      clear:  lv_txt.
      concatenate 'net[' lv_lentxt '][row]' into lv_txt.
      condense lv_txt no-gaps.
      <fs_fields>-name = lv_txt.
      <fs_fields>-value = lv_lentxt + 1  .

      clear lv_txt.
      append initial line to lt_fields assigning <fs_fields> .
      concatenate 'net[' lv_lentxt '][shkzg]' into lv_txt.
      condense lv_txt no-gaps.
      <fs_fields>-name = lv_txt.
      <fs_fields>-value = lv_shkzg.

      clear lv_txt.
      append initial line to lt_fields assigning <fs_fields> .
      concatenate 'net[' lv_lentxt '][shkzx]' into lv_txt.
      condense lv_txt no-gaps.
      <fs_fields>-name = lv_txt.
      <fs_fields>-value = lv_shkzx.

      clear lv_txt.
      append initial line to lt_fields assigning <fs_fields> .
      concatenate 'net[' lv_lentxt '][shkzxt]' into lv_txt.
      condense lv_txt no-gaps.
      <fs_fields>-name = lv_txt.
      <fs_fields>-value = lv_shkzxt.

      clear lv_txt.
      append initial line to lt_fields assigning <fs_fields> .
      concatenate 'net[' lv_lentxt '][netwr]' into lv_txt.
      condense lv_txt no-gaps.
      <fs_fields>-name = lv_txt.
      <fs_fields>-value = lv_netwr.

      clear lv_txt.
      append initial line to lt_fields assigning <fs_fields> .
      concatenate 'net[' lv_lentxt '][nettr]' into lv_txt.
      condense lv_txt no-gaps.
      <fs_fields>-name = lv_txt.
      <fs_fields>-value = lv_nettr.

      clear lv_txt.
      append initial line to lt_fields assigning <fs_fields> .
      concatenate 'net[' lv_lentxt '][rowtxttr]' into lv_txt.
      condense lv_txt no-gaps.
      <fs_fields>-name = lv_txt.
      <fs_fields>-value = lv_rowtypetr.

      clear lv_txt.
      append initial line to lt_fields assigning <fs_fields> .
      concatenate 'net[' lv_lentxt '][rowtxten]' into lv_txt.
      condense lv_txt no-gaps.
      <fs_fields>-name = lv_txt.
      <fs_fields>-value = lv_rowtypeen.

      clear lv_txt.
      append initial line to lt_fields assigning <fs_fields> .
      concatenate 'net[' lv_lentxt '][odk]' into lv_txt.
      condense lv_txt no-gaps.
      <fs_fields>-name = lv_txt.
      <fs_fields>-value = ls_list_tmp-umskz .

      clear lv_txt.
      append initial line to lt_fields assigning <fs_fields> .
      concatenate 'net[' lv_lentxt '][waers]' into lv_txt.
      condense lv_txt no-gaps.
      <fs_fields>-name = lv_txt.
      <fs_fields>-value = ls_list_tmp-waers.

      clear lv_txt.
      append initial line to lt_fields assigning <fs_fields> .
      concatenate 'net[' lv_lentxt '][valtr]' into lv_txt.
      condense lv_txt no-gaps.
      <fs_fields>-name = lv_txt.
      <fs_fields>-value = '0,00' .

      lv_countlt = lv_countlt + 1.

    endloop .

*- Sending ..
    call function 'ZEM_F001_26'
      exporting
        i_accdata  = ls_accdata
        i_umscs    = lv_umscs
        i_sitms    = lv_sitems
        i_oitms    = lv_oitems
        i_musitems = lv_musitems
        i_satitems = lv_satitems
        t_fields   = lt_fields
        i_netbk    = lv_netbk_type
        i_exviw    = lv_exview
        i_sender   = lv_name
      tables
        t_recdtl   = lt_recdtl
        t_recdtl2  = lt_recdtl2
        t_mumskz   = lt_t016
        t_blart    = lt_t027.

    clear : lt_fields , lt_t027 , lt_t016 , lv_name , ls_accdata .

  endmethod .
  method progress_indicator.
*
    call function 'SAPGUI_PROGRESS_INDICATOR'
      exporting
        percentage = 75
        text       = i_text.

  endmethod.

  method check_fields.
return.
  endmethod.

  method start_report.
*
    me->prepare_report( ).

  endmethod.

  method prepare_report.
*
    me->get_data( ).
    progress_indicator( text-p02 ).
    me->set_data( ) .

  endmethod.

  method prepare_alv.
*
    me->create_alv( ).
    me->set_pf_status( ).
    me->set_alv_properties( ).
    me->set_top_of_page( ).
    me->display_alv( ).

  endmethod.                    "prepare_alv

  method create_alv.
*
    try.
        cl_salv_table=>factory(
          importing
            r_salv_table = mo_alv
          changing
            t_table      = mt_list ).
      catch
        cx_salv_msg .
        RETURN.
    endtry.

  endmethod.                    "create_alv

  method display_alv.
*
    mo_alv->display( ).

  endmethod.                    "display_alv

  method set_pf_status.
*
    mo_alv->set_screen_status(
                pfstatus      = 'GUI'
                report        = sy-repid
                set_functions = mo_alv->c_functions_all ).

  endmethod.                    "set_pf_status

  method set_top_of_page.
*
    data : lo_grid_top    type ref to cl_salv_form_layout_grid,
           lo_text        type ref to cl_salv_form_text,
           lo_label       type ref to cl_salv_form_label,
           lo_logo        type ref to cl_salv_form_layout_logo,
           lv_count       type i,
"           lv_date        type sy-datum,
           lo_grid_bottom type ref to cl_salv_form_layout_grid.

    create object lo_grid_top.

    lo_grid_top->create_header_information(
                  row     = 1
                  column  = 1
                  text    = text-t01
                  tooltip = text-t01 ).

    lo_grid_top->add_row( ).

    lv_count = me->counter( ).

    lo_grid_bottom = lo_grid_top->create_grid(
                   row    = 4
                   column = 1 ).

    lo_label = lo_grid_bottom->create_label(
                   row     = 1
                   column  = 1
                   text    = text-t02
                   tooltip = text-t02 ).

    lo_text = lo_grid_bottom->create_text(
                   row     = 1
                   column  = 2
                   text    = lv_count
                   tooltip = lv_count ).
    clear lv_count .
    sort mt_list by lifnr .
    loop at mt_list into ms_list where icon eq icon_led_green.  "#EC CI_STDSEQ
      at new lifnr . add 1 to lv_count . endat .
    endloop .
    lo_label = lo_grid_bottom->create_label(
                   row     = 2
                   column  = 1
                   text    = text-t03
                   tooltip = text-t03 ).

    lo_text = lo_grid_bottom->create_text(
                   row     = 2
                   column  = 2
                   text    = lv_count
                   tooltip = lv_count ).

    clear lv_count .
    loop at mt_list into ms_list where icon eq icon_led_red . "#EC CI_STDSEQ
      at new lifnr . add 1 to lv_count . endat .
    endloop .
    lo_label = lo_grid_bottom->create_label(
                   row     = 3
                   column  = 1
                   text    = text-t04
                   tooltip = text-t04 ).

    lo_text = lo_grid_bottom->create_text(
                   row     = 3
                   column  = 2
                   text    = lv_count
                   tooltip = lv_count ).

    lo_label->set_label_for( lo_text ).

    create object lo_logo.
*    lo_logo->set_right_logo( 'BL_LOGO' ).
    lo_logo->set_left_content( lo_grid_top ).

    mo_alv->set_top_of_list( lo_logo ).

  endmethod.                    "set_top_of_page

  method set_alv_properties.
*
    mo_display = mo_alv->get_display_settings( ).

* Zebra sytle..
    mo_display->set_striped_pattern( cl_salv_display_settings=>true ).

    mo_columns = mo_alv->get_columns( ).
* Set optimize..
    mo_columns->set_optimize( abap_true ).

    mo_layout = mo_alv->get_layout( ).
* Set variant..
    ms_key-report = sy-repid.
    mo_layout->set_key( ms_key ).
    mo_layout->set_save_restriction( cl_salv_layout=>restrict_none ).
    mo_layout->set_default( abap_true ).

* Set selection..
    mo_selection = mo_alv->get_selections( ).
    mo_selection->set_selection_mode( if_salv_c_selection_mode=>cell ).

    mo_events = mo_alv->get_event( ).
* Set ALV Events.
    set handler go_report->on_user_command for mo_events.
    set handler go_report->on_link_click for mo_events.

* Set Column Text..
    me->set_column_text( i_fname = 'CSTXT' i_text = text-h01 ).
    me->set_column_text( i_fname = 'PSTXT' i_text = text-h02 ).
    me->set_column_text( i_fname = 'OSTXT' i_text = text-h03 ).
    me->set_column_text( i_fname = 'MSTXT' i_text = text-h04 ).
    me->set_column_text( i_fname = 'DSTXT' i_text = text-h05 ).
    me->set_column_text( i_fname = 'BTYPE' i_text = text-h06 ).

    me->set_column_text( i_fname = 'CICON' i_text = text-h01 ).
    me->set_column_text( i_fname = 'PICON' i_text = text-h02 ).
    me->set_column_text( i_fname = 'OICON' i_text = text-h03 ).
    me->set_column_text( i_fname = 'MICON' i_text = text-h04 ).
    me->set_column_text( i_fname = 'DICON' i_text = text-h05 ).

* Icon
    try.
        mo_column ?= mo_columns->get_column( 'ICON' ).
        mo_column->set_icon( co_x ).
        mo_column ?= mo_columns->get_column( 'CICON' ).
        mo_column->set_icon( co_x ).
        mo_column ?= mo_columns->get_column( 'PICON' ).
        mo_column->set_icon( co_x ).
        mo_column ?= mo_columns->get_column( 'OICON' ).
        mo_column->set_icon( co_x ).
        mo_column ?= mo_columns->get_column( 'MICON' ).
        mo_column->set_icon( co_x ).
        mo_column ?= mo_columns->get_column( 'DICON' ).
        mo_column->set_icon( co_x ).
       catch cx_salv_not_found .
         RETURN.
    endtry.

try.
    mo_column ?= mo_columns->get_column( 'WRBTR' ).
    mo_column->set_sign('X').
    mo_column->set_currency_column( 'WAERS' ).

    mo_column ?= mo_columns->get_column( 'DMBTR' ).
    mo_column->set_sign('X').
    mo_column->set_currency_column( 'WAERD' ).

      catch CX_SALV_DATA_ERROR.
        RETURN.
      catch cx_salv_not_found .
        RETURN.
    endtry.

  endmethod.                    "set_alv_properties

  method set_column_text.
*
    data : lv_textl type scrtext_l,
           lv_textm type scrtext_m,
           lv_texts type scrtext_s.

    lv_texts = lv_textm = lv_textl = i_text.

    try.
        mo_column ?= mo_columns->get_column( i_fname ).
        mo_column->set_long_text( lv_textl ).
        mo_column->set_medium_text( lv_textm ).
        mo_column->set_short_text( lv_texts ).
      catch cx_salv_not_found.
        RETURN.
    endtry.

  endmethod.                    "set_column_text

*  method set_sort.
**
*    try.
*        mo_sorts->add_sort( columnname = iv_col
*                            sequence   = iv_seq
*                            subtotal   = iv_subt ).
*        catch CX_SALV_EXISTING.
*          RETURN.
*         catch CX_SALV_DATA_ERROR.
*           RETURN.
*
*       catch cx_salv_not_found.
*         RETURN.
*    endtry.
*
*  endmethod.                    "set_sort

  method on_user_command.
*
    data(lo_selection) = mo_alv->get_selections( ).
    data(lt_rows) = lo_selection->get_selected_rows( ).
    data lv_lifnr type lifnr .

*-
    sort mt_list by lifnr .
    case e_salv_function.
      when '&SEND'.
        loop at lt_rows into data(ls_rows) .
          read table mt_list into ms_list index ls_rows .
          check lv_lifnr ne ms_list-lifnr .
          me->send_mail( ) .
          lv_lifnr = ms_list-lifnr .
        endloop .
*        mo_alv->refresh( ).
      when others.
    endcase.

  endmethod.                    "on_user_command

  method on_link_click.
*
*    case column.
*      when 'BELNR'.
*    endcase.

    me->get_data( ) .
    me->set_data( ) .

    mo_alv->refresh( refresh_mode = if_salv_c_refresh=>full ).

  endmethod.                    "on_link_click


*  method on_after_user_command.
**
**    case e_salv_function.
**      when 'CREATE'.
**        data(lo_selection) = mo_alv->get_selections( ).
**        data(lt_rows) = lo_selection->get_selected_rows( ).
**
***        me->asset_batch( lt_rows ).
**
**        mo_alv->refresh( ).
**      when others.
**    endcase.
*return.
*  endmethod.                    "on_user_command

  method counter.
*
    data lt_mt_list like mt_list .

    lt_mt_list[] = mt_list[] .
    sort lt_mt_list by lifnr .
    delete adjacent duplicates from lt_mt_list comparing lifnr .
    describe table lt_mt_list lines r_count .

  endmethod.
endclass.
