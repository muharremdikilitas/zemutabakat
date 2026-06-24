*&---------------------------------------------------------------------*
*&  include           zem_mail_p001_i03
*&---------------------------------------------------------------------*
*- Class Definitions

define read_ddtext .
*-
  read table mt_dd07t into ms_dd07t with key domname = &1 domvalue_l = &2 binary search .
  &3 =  ms_dd07t-ddtext .

end-of-definition .

define set_icon .
*-
  case &1  .
    when '1' . &2 = icon_led_yellow .
    when '2' . &2 = icon_led_green .
    when '3' . &2 = icon_led_red .
    when '9' . &2 = icon_cancel .
  endcase .

end-of-definition .
class lcl_report definition.

  public section.

    types : begin of ty_list ,
              icon        type c LENGTH 4,
              proce_id    type zem_mail_t001-proce_id,
              ptext       type ddcds_customer_domain_value_t-text,
              mail_id     type zem_mail_t001-mail_id,
              statu       type zem_mail_t001-statu,
              stext       type ddcds_customer_domain_value_t-text,
              sender      type zem_mail_t001-sender,
              receiver    type so_recname,
              objdes      type zem_mail_t001-objdes,
              creator     type zem_mail_t001-creator,
              control_key type zem_mail_t001-control_key,
              stat_date   type zem_mail_t001-stat_date,
              stat_time   type zem_mail_t001-stat_time,
              send_date   type zem_mail_t001-send_date,
              send_time   type zem_mail_t001-send_time,
            end of ty_list .

   TYPES: BEGIN OF ty_dd07t,
         domname    TYPE c LENGTH 30,
         domvalue_l TYPE c LENGTH 10,
         ddtext     TYPE c LENGTH 60,
       END OF ty_dd07t.

    data : mt_list  type standard table of ty_list,
           ms_list  type ty_list.
"           mt_bukrs type standard table of rng_bukrs.

    data : mt_dd07t type table of ty_dd07t,
           ms_dd07t type ty_dd07t.

    data : mr_statu type range of zem_mail_t001-statu,
           ms_statu like line of  mr_statu.

    data : mt_t002t type table of zem_mail_t002_t,
           ms_t002t type  zem_mail_t002_t.

    "Mail kontrol metoduna vermek için tablo ve structure
    data : it_check type zem_mail_tt002,
           mt_check type zem_mail_tt002,
           ms_check type zem_mail_s002.

    methods :
      initialization,
      set_first_status,
      at_selection_screen,
      set_selection_value,
*      confirm_popup importing iv_message type char200 exporting ev_response type char1,
      get_data returning value(r_subrc) type sy-subrc,
      set_data,
      progress_indicator importing i_text type any,
      check_fields returning value(r_subrc) type sy-subrc,
      prepare_alv,
      counter importing i_statu type char1 returning value(r_count) type i,
      mails_to_check importing i_rows type salv_t_row,
      auto_check,
      show_mail importing i_rows type salv_t_row.

  protected section.

    data : mo_alv       type ref to cl_salv_table,
"           mo_detail    type ref to cl_salv_table,
           "mo_functions type ref to cl_salv_functions_list,
           mo_display   type ref to cl_salv_display_settings,
           mo_columns   type ref to cl_salv_columns_table,
           mo_column    type ref to cl_salv_column_table,
           mo_selection type ref to cl_salv_selections,
           mo_layout    type ref to cl_salv_layout,
           mo_events    type ref to cl_salv_events_table.
           "mo_sorts     type ref to cl_salv_sorts.
"           mo_agg       type ref to cl_salv_aggregations,
          " mo_exp_msg   type ref to cx_salv_msg.

    data : ms_key   type salv_s_layout_key.
         "  ms_color type lvc_s_colo.

  private section.

    methods :
      create_alv,
      display_alv,
      set_pf_status,
      set_top_of_page,
      set_end_of_page,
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
      "on_after_user_command for event after_salv_function of cl_salv_events.
       " importing e_salv_function .

endclass.                    "lcl_report definition

*----------------------------------------------------------------------*
*       class lcl_report implementation
*----------------------------------------------------------------------*
class lcl_report implementation.

  method initialization .
*-
    return.
  endmethod .

  method set_first_status.
    return.
*-
  endmethod.

  method at_selection_screen.
    return.
*-
  endmethod.

  method set_selection_value .
*-
    ms_statu-sign = 'I' .
    ms_statu-option = 'EQ' .

    if p_c1 eq 'X' .
      ms_statu-low = '1' . append ms_statu to mr_statu .
    endif .

    if p_c2 eq 'X' .
      ms_statu-low = '2' . append ms_statu to mr_statu .
    endif .

    if p_c3 eq 'X' .
      ms_statu-low = '3' . append ms_statu to mr_statu .
    endif .

    if p_c4 eq 'X' .
      ms_statu-low = '9' . append ms_statu to mr_statu .
    endif .

  endmethod .

  method get_data.
*
    r_subrc = 0.

*    select  PROCE_ID
*            MAIL_ID
*      statu
*      sender
*       creator
*       control_key
*      stat_time
*      send_date
*      send_time                                             "#EC CI_ALL_FIELDS_NEEDED
*      up to p_amount rows
*      from zem_mail_t001
*      into corresponding fields of table mt_list
*      where   proce_id  in s_prcid
*        and   statu     in mr_statu
*        and   stat_date in s_stdat
*        and   send_date in s_sddat
*        and   send_time in s_sdtim
*        and   sender    in s_sendr
*        and   creator   in s_creat .
*
*   select  *                                            "#EC CI_ALL_FIELDS_NEEDED
* up to p_amount rows                                        "#EC CI_ALL_FIELDS_NEEDED
*      from zem_mail_t001    "#EC CI_ALL_FIELDS_NEEDED
*      into corresponding fields of table mt_list    "#EC CI_ALL_FIELDS_NEEDED
*      where   proce_id  in s_prcid
*        and   statu     in mr_statu
*        and   stat_date in s_stdat
*        and   send_date in s_sddat
*        and   send_time in s_sdtim
*        and   sender    in s_sendr
*        and   creator   in s_creat .
*
*    if sy-subrc <> 0. rv_subrc = 4. return. endif.



TYPES: BEGIN OF ty_list_db,
         mandt       TYPE zem_mail_t001-mandt,
         proce_id    TYPE zem_mail_t001-proce_id,
         mail_id     TYPE zem_mail_t001-mail_id,
         statu       TYPE zem_mail_t001-statu,
         sender      TYPE zem_mail_t001-sender,
         objdes      TYPE zem_mail_t001-objdes,
         creator     TYPE zem_mail_t001-creator,
         control_key TYPE zem_mail_t001-control_key,
         stat_date   TYPE zem_mail_t001-stat_date,
         stat_time   TYPE zem_mail_t001-stat_time,
         send_date   TYPE zem_mail_t001-send_date,
         send_time   TYPE zem_mail_t001-send_time,
       END OF ty_list_db.

DATA: lt_list_db TYPE STANDARD TABLE OF ty_list_db.

SELECT mandt
       proce_id
       mail_id
       statu
       sender
       objdes
       creator
       control_key
       stat_date
       stat_time
       send_date
       send_time
  FROM zem_mail_t001
  INTO TABLE lt_list_db
    UP TO p_amount ROWS
  WHERE proce_id  IN s_prcid
    AND statu     IN mr_statu
    AND stat_date IN s_stdat
    AND send_date IN s_sddat
    AND send_time IN s_sdtim
    AND sender    IN s_sendr
    AND creator   IN s_creat.


IF sy-subrc <> 0.
  r_subrc = 4.
  RETURN.
ENDIF.

*--------------------------
CLEAR mt_list.
LOOP AT lt_list_db INTO DATA(ls_db).
  CLEAR ms_list.

  " Temel alanları kopyala
  MOVE-CORRESPONDING ls_db TO ms_list.

  " ALV için ekstra alanlar default değer ile set
  ms_list-icon     = ''.
  ms_list-ptext    = ''.
  ms_list-stext    = ''.
  ms_list-receiver = ''.

  APPEND ms_list TO mt_list.
ENDLOOP.




SELECT domain_name AS domname,
       value_low   AS domvalue_l,
       text        AS ddtext
  FROM ddcds_customer_domain_value_t(
         p_domain_name = 'ZEM_MAIL'
       )
  WHERE language = @sy-langu
  INTO TABLE @mt_dd07t.

    sort mt_dd07t by domname domvalue_l.

    select mandt langu proce_id  proce_text from zem_mail_t002_t into corresponding fields of table mt_t002t
      where langu eq sy-langu .

*Alıcıların da tabloya eklenmesi için düzenleme / 20.08.2021 / EGS

types: BEGIN OF tt_receivers_sel,
      PROCE_ID      Type ZEM_MAIL_DE003,
      MAIL_ID     Type  ZEM_MAIL_DE001,
      SEQNO         Type  SEQNO,
      RECEIVER     Type SO_RECNAME,

      END OF Tt_RECEIVERS_SEL.
    data: lt_receivers type  TABLE OF tt_receivers_sel.

    if mt_list is not initial.
      select PROCE_ID
             MAIL_ID
             SEQNO
             RECEIVEr
        from zem_mail_t006
        into corresponding fields of table lt_receivers
        for all entries in mt_list
        where
        proce_id eq mt_list-proce_id and
        mail_id  eq mt_list-mail_id.
    endif.

    sort lt_receivers by mail_id.
    loop at mt_list assigning field-symbol(<check>).
      if <check> is assigned.
        read table lt_receivers assigning field-symbol(<receiver>) with key mail_id = <check>-mail_id binary search.

        if <receiver> is assigned.
          <check>-receiver = <receiver>-receiver.
          unassign: <receiver>.
        endif.
      endif.
    endloop.
  endmethod.

  method set_data .
*-
    loop at mt_list into ms_list .
      read_ddtext 'ZEM_MAIL_DO001' ms_list-statu ms_list-stext .
      set_icon  ms_list-statu ms_list-icon .
      modify mt_list from ms_list .
    endloop .

    loop at mt_t002t into ms_t002t .
      clear ms_list .
      move ms_t002t-proce_text to ms_list-ptext .
      modify mt_list from ms_list transporting ptext
        where proce_id eq ms_t002t-proce_id . "#EC CI_STDSEQ
    endloop .

  endmethod .

*  method confirm_popup .
*
*    call function 'POPUP_TO_CONFIRM'
*      exporting
*        text_question  = iv_message
*      importing
*        answer         = ev_response
*      exceptions
*        text_not_found = 1
*        others         = 2.
*
*  endmethod .

  method progress_indicator.
*
    call function 'SAPGUI_PROGRESS_INDICATOR'
      exporting
        percentage = 75
        text       = i_text.

  endmethod.

  method check_fields.
*-
"    data lv_response .
    r_subrc = 0 .
return.
  endmethod.



  method prepare_alv.
*
    me->create_alv( ).
    me->set_pf_status( ).
    me->set_alv_properties( ).
    me->set_top_of_page( ).
    me->set_end_of_page( ).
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
        return.
        catch cx_root.
          return.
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
           lv_date        type char10,
           lo_grid_bottom type ref to cl_salv_form_layout_grid.

    create object lo_grid_top.

    lo_grid_top->create_header_information(
                  row     = 1
                  column  = 1
                  text    = text-t01
                  tooltip = text-t01 ).

    lo_grid_top->add_row( ).

    lo_grid_bottom = lo_grid_top->create_grid(
                   row    = 3
                   column = 1 ).

    lo_label = lo_grid_bottom->create_label(
                   row     = 1
                   column  = 1
                   text    = text-t02
                   tooltip = text-t02 ).

    write sy-datum to lv_date dd/mm/yyyy .

    lo_text = lo_grid_bottom->create_text(
                   row     = 1
                   column  = 2
                   text    = lv_date
                   tooltip = lv_date ).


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

    lo_label->set_label_for( lo_text ).

    create object lo_logo.
*    lo_logo->set_right_logo( 'ZMDPOCTET' ).
*    lo_logo->set_left_content( lo_grid_top ).

*    mo_alv->set_top_of_list( lo_logo ).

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
try.
* Set Column Text..
    me->set_column_text( i_fname = 'STEXT' i_text = text-h01 ).
    me->set_column_text( i_fname = 'PTEXT' i_text = text-h02 ).
    me->set_column_text( i_fname = 'CREATOR' i_text = text-h03 ).
    me->set_column_text( i_fname = 'RECEIVER'  i_text = text-h12 ).
    me->set_column_text( i_fname = 'STAT_DATE' i_text = text-h04 ).
    me->set_column_text( i_fname = 'STAT_TIME' i_text = text-h05 ).
    me->set_column_text( i_fname = 'SEND_DATE' i_text = text-h06 ).
    me->set_column_text( i_fname = 'SEND_TIME' i_text = text-h07 ).

    mo_columns = mo_alv->get_columns( ).
    mo_column ?= mo_columns->get_column( 'RECEIVER' ).
    mo_column->set_output_length('100').

    catch cx_salv_not_found into data(lv_not_found).
      message Lv_NOT_FOUND->GET_TEXT( ) type 'S' DISPLAY LIKE 'E'.
      endtry.

* Hotspot.
*    try.
***        mo_column ?= mo_columns->get_column( 'BELNR' ).
***        mo_column->set_cell_type( if_salv_c_cell_type=>hotspot ).
***
***        mo_column ?= mo_columns->get_column( 'PBLNR' ).
***        mo_column->set_cell_type( if_salv_c_cell_type=>hotspot ).
***
***        mo_column ?= mo_columns->get_column( 'CBLNR' ).
***        mo_column->set_cell_type( if_salv_c_cell_type=>hotspot ).
***
***        mo_column ?= mo_columns->get_column( 'DETAIL' ).
***        mo_column->set_cell_type( if_salv_c_cell_type=>hotspot ).
***
***        mo_column ?= mo_columns->get_column( 'CANCEL' ).
***        mo_column->set_cell_type( if_salv_c_cell_type=>hotspot ).
*        catch CX_DOCUMENT_BCS.
*      catch cx_salv_not_found .
*    endtry.

*- Button ..
***    mo_columns = mo_alv->get_columns( ).
***    mo_column ?= mo_columns->get_column( 'DETAIL' ).
***    mo_column->set_icon( if_salv_c_bool_sap=>true ).
***
***    me->set_column_text( iv_fname = 'DETAIL' iv_text = text-h03 ) .
***
***    mo_column ?= mo_columns->get_column( 'WRBTR' ).
***    mo_column->set_currency_column( 'WAERS' ).
***
***
***    mo_columns = mo_alv->get_columns( ).
***    mo_column ?= mo_columns->get_column( 'CANCEL' ).
***    mo_column->set_icon( if_salv_c_bool_sap=>true ).
***    me->set_column_text( iv_fname = 'CANCEL' iv_text = text-h04 ) .
*    mo_column->set_long_text(  ).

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
      catch cx_salv_not_found .
        return.
          catch CX_DOCUMENT_BCS.
            return.
    endtry.

  endmethod.                    "set_column_text

*  method set_sort.
**
*    try.
*        mo_sorts->add_sort( columnname = iv_col
*                            sequence   = iv_seq
*                            subtotal   = iv_subt ).
*
*      catch cx_root into data(lo_error).
*                  MESSAGE lo_error->GET_TEXT( ) type 'E'.
*    endtry.
*
*  endmethod.                    "set_sort

  method on_user_command.
*-
    data lo_selections type ref to cl_salv_selections.
    data lt_rows type salv_t_row.
"    data ls_row  type line of salv_t_row.

*--- mail gönderim fonksiyonu
*--- gönderim öncesi kontroller
*--- gönderim sonrası alv güncelleme
*--- mail içerik görüntüleme
*--- bir kaç tane raporlama için alan açılması(vkn, cari no gibi değerler için )
*--- tablo güncellemeleri
*--- otomatik mail gönderim işlemleri

*-
    case e_salv_function.

      when '&SEND'.

        lo_selections = mo_alv->get_selections( ).
        lt_rows = lo_selections->get_selected_rows( ).

        go_report->mails_to_check(
          exporting
            i_rows = lt_rows ).

        go_check->control_mails(
          exporting
            i_check = mt_check
            i_wait  = p_wait
          importing
            e_check = it_check ).

        sort it_check by proce_id mail_id.
        loop at mt_list assigning field-symbol(<mail>).
          clear ms_check.

          read table it_check into ms_check with key proce_id = <mail>-proce_id
                                                     mail_id  = <mail>-mail_id binary search.

          if ms_check is initial.
            continue.

          else.
            <mail>-send_date = ms_check-send_date.
            <mail>-send_time = ms_check-send_time.
            <mail>-statu     = ms_check-statu.

            set_icon <mail>-statu <mail>-icon.
            read_ddtext 'ZEM_MAIL_DO001' <mail>-statu <mail>-stext.

          endif.
        endloop.

        mo_alv->refresh( refresh_mode = if_salv_c_refresh=>full ).

      when '&SHOW'.

        lo_selections = mo_alv->get_selections( ).
        lt_rows = lo_selections->get_selected_rows( ).

        go_report->show_mail(
          exporting
            i_rows = lt_rows ).

      when '&CANCEL'.

        lo_selections = mo_alv->get_selections( ).
        lt_rows = lo_selections->get_selected_rows( ).

      when '&CREATE'.

      when others.
    endcase.

    mo_alv->refresh( refresh_mode = if_salv_c_refresh=>full ).

  endmethod.                    "on_user_command

  method on_link_click.
*-
return.

  endmethod.                    "on_link_click

*  method on_after_user_command.
**
**    case e_salv_function.
**      when 'CREATE'.
**        data(lo_selection) = mo_alv->get_selections( ).
**        data(lt_rows) = lo_selection->get_selected_rows( ).
**
**        mo_alv->refresh( ).
**      when others.
**    endcase.
*return.
*  endmethod.                    "on_user_command

  method counter.
*
    data lt_list type table of ty_list .

    lt_list[] = mt_list[] .
    if i_statu ne space . delete lt_list where statu ne i_statu . endif . "#EC CI_STDSEQ
    describe table lt_list lines r_count .

  endmethod.

  method set_end_of_page.
*
    data: lo_footer  type ref to cl_salv_form_layout_grid,
          lo_f_label type ref to cl_salv_form_label,
          lo_f_flow  type ref to cl_salv_form_layout_flow.
*
    data lv_count type i .

    create object lo_footer.
*
    lo_f_label = lo_footer->create_label( row = 1 column = 1 ).
    lo_f_label->set_text( text-h08 ).

    lv_count = me->counter( exporting i_statu = '1' ).
    lo_f_flow = lo_footer->create_flow( row = 1  column = 2 ).
    lo_f_flow->create_text( text = lv_count ).
*
    lo_f_label = lo_footer->create_label( row = 1 column = 3 ).
    lo_f_label->set_text( text-h09 ).

    lv_count = me->counter( exporting i_statu = '2' ).
    lo_f_flow = lo_footer->create_flow( row = 1  column = 4 ).
    lo_f_flow->create_text( text = lv_count ).
*
    lo_f_label = lo_footer->create_label( row = 1 column = 5 ).
    lo_f_label->set_text( text-h10 ).

    lv_count = me->counter( exporting i_statu = '3' ).
    lo_f_flow = lo_footer->create_flow( row = 1  column = 6 ).
    lo_f_flow->create_text( text = lv_count ).
*
    lo_f_label = lo_footer->create_label( row = 1 column = 7 ).
    lo_f_label->set_text( text-h11 ).

    lv_count = me->counter( exporting i_statu = '' ).
    lo_f_flow = lo_footer->create_flow( row = 1  column = 8 ).
    lo_f_flow->create_text( text = lv_count ).

    mo_alv->set_end_of_list( lo_footer ).
    mo_alv->set_end_of_list_print( lo_footer ).
*
  endmethod.                    "set_end_of_page

  method mails_to_check.
    clear mt_check.
    loop at i_rows into data(ls_row) .
      read table mt_list into ms_list index ls_row .
      if sy-subrc eq 0.
        clear ms_check.

        move-corresponding ms_list to ms_check.
        ms_check-is_allowed = 'CTR'.

        append ms_check to mt_check.
      endif.
    endloop.

    sort mt_check by mail_id ascending.
  endmethod.

  method auto_check.
    loop at mt_list into ms_list.
      clear ms_check.

      move-corresponding ms_list to ms_check.
      ms_check-is_allowed = 'CTR'.

      append ms_check to mt_check.
    endloop.

    sort mt_check by mail_id ascending.

    go_check->control_mails(
      exporting
        i_check = mt_check
        i_wait  = p_wait
      importing
        e_check = it_check ).

  endmethod.

  method show_mail.
    data: lt_contents_txt type srm_t_solisti1,
          lv_line         type string.

    loop at i_rows into data(ls_row) .
      read table mt_list into ms_list index ls_row .
    endloop.

    select *                                          "#EC CI_ALL_FIELDS_NEEDED
        from zem_mail_t005
        into corresponding fields of table lt_contents_txt
        where
          proce_id = ms_list-proce_id and
          mail_id  = ms_list-mail_id.

    if lt_contents_txt is initial.
      cl_demo_output=>display( 'Mail içeriği boş!' ).

    else.
      loop at lt_contents_txt into data(ls_contents).
        concatenate lv_line ls_contents-line into lv_line.  "#EC CI_NOORDER
      endloop.

      cl_demo_output=>begin_section( 'Mail Contents' ).
      cl_demo_output=>write_html( lv_line ).
      cl_demo_output=>display( ).
    endif.
  endmethod.
endclass.
