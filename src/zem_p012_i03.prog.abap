*&---------------------------------------------------------------------*
*&  Include           ZEM_P012_I03
*&---------------------------------------------------------------------*

types: begin of ty_salv_layout_key,
         report type syrepid,
         handle type c length 4,
       end of ty_salv_layout_key.

class lcl_report definition.

  public section.
    data : mt_list  type standard table of zem_s042,
           mt_bukrs type standard table of rng_bukrs,
           mt_flst  type zem_s013.


    data : mt_bdcdata type standard table of bdcdata,
           mt_messtab type standard table of bdcmsgcoll.

    methods :
      set_first_status,
      at_selection_screen,
      get_data returning value(rv_subrc) type sy-subrc,
      progress_indicator importing iv_text type any,
      check_fields,
      start_report,
      prepare_report,
      prepare_alv,
      counter returning value(iv_count) type i.

  protected section.
    data : mo_alv       type ref to cl_salv_table,
           mo_detail    type ref to cl_salv_table,
           mo_functions type ref to cl_salv_functions_list,
           mo_display   type ref to cl_salv_display_settings,
           mo_columns   type ref to cl_salv_columns_table,
           mo_column    type ref to cl_salv_column_table,
           mo_selection type ref to cl_salv_selections,
           mo_layout    type ref to cl_salv_layout,
           mo_events    type ref to cl_salv_events_table,
           mo_sorts     type ref to cl_salv_sorts,
           mo_agg       type ref to cl_salv_aggregations,
           mo_exp_msg   type ref to cx_salv_msg.

    data : ms_key   type ty_salv_layout_key,
           ms_color type lvc_s_colo.

  private section.
    methods :
      create_alv,
      display_alv,
      set_pf_status,
      set_top_of_page,
      set_alv_properties,
      set_column_text
        importing iv_fname type lvc_fname
                  iv_text  type any,
      set_sort
        importing value(iv_col)  type lvc_fname
                  value(iv_seq)  type salv_de_sort_sequence
                  value(iv_subt) type sap_bool.

    methods :
      on_user_command for event added_function of cl_salv_events
        importing e_salv_function,

      on_link_click for event link_click of cl_salv_events_table
        importing row
                    column ,
      on_after_user_command for event after_salv_function of cl_salv_events
        importing e_salv_function.

*      after_user_command for event after_salv_function              .

endclass.                    "lcl_report DEFINITION

*----------------------------------------------------------------------*
*       CLASS lcl_report IMPLEMENTATION
*----------------------------------------------------------------------*
class lcl_report implementation.

  method set_first_status.

    loop at screen.
      if  screen-name eq 'P_BUKRS'.
        screen-input = 0.
      endif.


      modify screen.
    endloop.

  endmethod.

  method at_selection_screen.


  endmethod.

  method get_data.
    data ls_list   like line of mt_list.
    data lv_user   type zem_t003-ernam.
    data: begin of ls_dotext,
            domname             type c length 30,
            domainvalue         type c length 10,
            domainvaluetext     type c length 60,
            domainvalueposition type n length 4,
          end of ls_dotext.
    data lt_dotext like standard table of ls_dotext.
    data lv_tmtyp  type c length 60.

    rv_subrc = 0.

    progress_indicator( text-p01 ).

    append lines of s_bukrs to mt_bukrs.

    lv_user = s_suser-low.

    call function 'ZEM_F001_40'
      exporting
        i_perio = p_perio
        i_gjahr = p_gjahr
        i_mtype = p_mtype
        i_bukrs = mt_bukrs
        i_suser = lv_user
      importing
        e_dbrd  = mt_flst
        e_bukrs = mt_bukrs.

    ls_list-ernam = lv_user.
    ls_list-bukrs = s_bukrs-low.
    ls_list-mtype = p_mtype.
    ls_list-ttlrcnt = mt_flst-ttlrcnt.
    ls_list-acprcnt = mt_flst-acprcnt.
    ls_list-refrcnt = mt_flst-refrcnt.
    ls_list-revrcnt = mt_flst-revrcnt.
    ls_list-exprcnt = mt_flst-exprcnt.
    ls_list-unsrcnt = mt_flst-unsrcnt.
    ls_list-senrcnt = mt_flst-senrcnt.
    ls_list-ansrcnt = mt_flst-ansrcnt.
    ls_list-perio   = p_perio.
    ls_list-gjahr   = p_gjahr.

    if ls_list-perio is initial.
      ls_list-tperio = text-t03.
    endif.


"hana deleted begin meozdemir 12.06.2018.
*    select single text from ddcds_customer_domain_value_t into lv_tmtyp
*                                    where domainname = 'ZEM_DE_002' and
*                                          domainvalue = ls_list-mtype.
"hana deleted end meozdemir 12.06.2018.

"hana added begin meozdemir 12.06.2018.
      select text into lv_tmtyp from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DE_002' ) up to 1 rows where value_low = @ls_list-mtype
             order by primary key.
      endselect.

"hana added end meozdemir 12.06.2018.

    ls_list-tmtyp = lv_tmtyp.

    append ls_list to mt_list.
    clear : lv_user, mt_flst, s_bukrs-low, ls_list, mt_bukrs, mt_bukrs[], lv_tmtyp.

    if sy-subrc <> 0.
      rv_subrc = 4.
      return.
    endif.

  endmethod.

  method progress_indicator.
    call function 'SAPGUI_PROGRESS_INDICATOR'
      exporting
        percentage = 75
        text       = iv_text.
  endmethod.

  method check_fields.

    if p_gjahr = space.
      message text-m02 type 'S' display like 'E'.
      leave list-processing.
    endif.

    if p_check1 = space and p_check2 = space and
       p_check3 = space and p_check4 = space.
      message text-m03 type 'S' display like 'E'.
      leave list-processing.
    endif.

  endmethod.

  method start_report.


    field-symbols <fs_check> type any.
    data lv_fieldn type char15.
    data lv_index type char10.

    do 4 times.
      lv_fieldn = sy-index.
      lv_index = sy-index.

      condense lv_fieldn.
      condense lv_index.
      concatenate 'p_check' lv_fieldn into lv_fieldn.
      assign (lv_fieldn) to <fs_check>.
      if <fs_check> is assigned and <fs_check> is not initial.
        concatenate '0' lv_index into p_mtype.
        me->prepare_report( ).

        clear p_mtype.
      endif.
    enddo.


  endmethod.

  method prepare_report.

    data ls_list like line of mt_list.
    data ls_bukrs like line of s_bukrs.
*    data lv_count type i.
    data lv_user type zem_t003-ernam.
    data lt_bukrs2 type table of zem_t009.
    data ls_bukrs2 like line of lt_bukrs2.
    data : begin of lt_bukrs,
             uname type uname,
             bukrs type bukrs,
           end of lt_bukrs.
    data lv_subrc type sy-subrc.

    loop at s_suser into s_suser.

      if s_bukrs is initial.

        select bukrs from zem_t009 into lt_bukrs-bukrs where uname = s_suser-low.
          if sy-subrc = 0.
            if s_bukrs is initial.
              s_bukrs-sign = 'I'.
              s_bukrs-option = 'EQ'.
              s_bukrs-low = lt_bukrs-bukrs.
              append s_bukrs to s_bukrs.
            endif.
          endif.

          lv_subrc = me->get_data( ).
          if lv_subrc <> 0.
            message text-m01 type 'S' display like 'E'.
            leave list-processing.
          endif.

          progress_indicator( text-p02 ).

          clear : mt_flst, lt_bukrs-bukrs, s_bukrs[] , s_bukrs.

        endselect.

      else.

        lv_subrc = me->get_data( ).
        if lv_subrc <> 0.
          message text-m01 type 'S' display like 'E'.
          leave list-processing.
        endif.

        progress_indicator( text-p02 ).

        clear : mt_flst, lt_bukrs-bukrs, s_bukrs[] , s_bukrs.

      endif.

    endloop.

    if s_suser[] is initial. " Tüm Kullanıcılar

      select uname bukrs from zem_t009 into corresponding fields of table lt_bukrs2
"hana added begin meozdemir 12.06.2018.
     order by primary key.
"hana added end meozdemir 12.06.2018.

      if s_bukrs is not initial.
        delete lt_bukrs2 where bukrs not in s_bukrs.
      endif.
      loop at lt_bukrs2 into ls_bukrs2.

        s_suser-low = ls_bukrs2-uname.
        if sy-subrc = 0.
          if s_bukrs is initial.
            s_bukrs-sign = 'I'.
            s_bukrs-option = 'EQ'.
            s_bukrs-low = ls_bukrs2-bukrs.
            append s_bukrs to s_bukrs.
          endif.
        endif.

        lv_subrc = me->get_data( ).

        if lv_subrc <> 0.
          message text-m01 type 'S' display like 'E'.
          leave list-processing.
        endif.

        progress_indicator( text-p02 ).

        clear : mt_flst, s_bukrs[] , s_bukrs, ls_bukrs2.

      endloop.
    endif.

  endmethod.



  method prepare_alv.
    me->create_alv( ).
    me->set_pf_status( ).
    me->set_alv_properties( ).
    me->set_top_of_page( ).
    me->display_alv( ).
  endmethod.                    "prepare_alv



  method create_alv.

    try.
        cl_salv_table=>factory(
          importing
            r_salv_table = mo_alv
          changing
            t_table      = mt_list ).
      catch
        cx_salv_msg into mo_exp_msg.
    endtry.

  endmethod.                    "create_alv


  method display_alv.

    mo_alv->display( ).

  endmethod.                    "display_alv

  method set_pf_status.
    mo_alv->set_screen_status(
                pfstatus      = 'GUI'
                report        = sy-repid
                set_functions = mo_alv->c_functions_all ).
  endmethod.                    "set_pf_status

  method set_top_of_page.

    data : lo_grid_top    type ref to cl_salv_form_layout_grid,
           lo_text        type ref to cl_salv_form_text,
           lo_label       type ref to cl_salv_form_label,
           lo_logo        type ref to cl_salv_form_layout_logo,
           lv_count       type i,
           lv_date        type sy-datum,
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
                   row    = 3
                   column = 1 ).

    lo_label = lo_grid_bottom->create_label(
                   row     = 1
                   column  = 1
                   text    = text-t02
                   tooltip = text-t02 ).

*    lv_date = |{ sy-datum date = environment }|.
*    WRITE sy-datum to lv_date.
    lo_text = lo_grid_bottom->create_text(
                   row     = 1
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
    me->set_column_text( iv_fname = 'PERIO' iv_text = text-h01 ).
    me->set_column_text( iv_fname = 'ACPRCNT' iv_text = text-h02 ).
    me->set_column_text( iv_fname = 'REFRCNT' iv_text = text-h03 ).
*    me->set_column_text( iv_fname = 'BUDAT' iv_text = text-h04 ).

** Set Total.
*    mo_agg = mo_alv->get_aggregations( ).
*    TRY.
*        mo_agg->add_aggregation(
*                   columnname  = 'NETWR'
*                   aggregation = if_salv_c_aggregation=>total ).
*      CATCH cx_salv_data_error.
*      CATCH cx_salv_not_found.
*      CATCH cx_salv_existing.
*    ENDTRY.
*
*    mo_agg = mo_alv->get_aggregations( ).
*    TRY.
*        mo_agg->add_aggregation(
*                   columnname  = 'NETTR'
*                   aggregation = if_salv_c_aggregation=>total ).
*      CATCH cx_salv_data_error.
*      CATCH cx_salv_not_found.
*      CATCH cx_salv_existing.
*    ENDTRY.
*
*    mo_agg = mo_alv->get_aggregations( ).
*    TRY.
*        mo_agg->add_aggregation(
*                   columnname  = 'KSL'
*                   aggregation = if_salv_c_aggregation=>total ).
*      CATCH cx_salv_data_error.
*      CATCH cx_salv_not_found.
*      CATCH cx_salv_existing.
*    ENDTRY.


* Sort.
*    mo_sorts = mo_alv->get_sorts( ).
*      me->set_sort( iv_col = 'KOSTL' iv_seq = '1' iv_subt = abap_true ).


* Hotspot.
*    TRY.
*        mo_column ?= mo_columns->get_column( 'BELNR' ).
*        mo_column->set_cell_type( if_salv_c_cell_type=>hotspot ).
*      CATCH cx_salv_not_found .
*    ENDTRY.

*  Hide columns.
    try.
        if p_perio is initial.
          mo_column ?= mo_columns->get_column( 'PERIO' ).
          mo_column->set_technical( if_salv_c_bool_sap=>true ).
        else.
          mo_column ?= mo_columns->get_column( 'TPERIO' ).
          mo_column->set_technical( if_salv_c_bool_sap=>true ).
        endif.
        mo_column ?= mo_columns->get_column( 'MTYPE' ).
        mo_column->set_technical( if_salv_c_bool_sap=>true ).
      catch cx_salv_not_found.
    endtry.

* Icon
*    TRY.
*        go_column ?= go_columns->get_column( 'ICON' ).
*        go_column->set_icon( mc_x ).
*      CATCH cx_salv_not_found .
*    ENDTRY.

* Column Color.
*    TRY.
*        gs_color-col = '7'.
*        gs_color-int = '0'.
*        gs_color-inv = '0'.
*        go_column ?= go_columns->get_column( 'MOVE_TYPE_543' ).
*        go_column->set_color( gs_color ).
*      CATCH cx_salv_not_found .
*    ENDTRY.

* Key.
*    TRY.
*        go_column ?= go_columns->get_column( 'TARIH' ).
*        go_column->set_key( mc_x ).
*      CATCH cx_salv_not_found .
*    ENDTRY.


  endmethod.                    "set_alv_properties

  method set_column_text.
    data : lv_textl type scrtext_l,
           lv_textm type scrtext_m,
           lv_texts type scrtext_s.

    lv_texts = lv_textm = lv_textl = iv_text.

    try.
        mo_column ?= mo_columns->get_column( iv_fname ).
        mo_column->set_long_text( lv_textl ).
        mo_column->set_medium_text( lv_textm ).
        mo_column->set_short_text( lv_texts ).
      catch cx_salv_not_found .
    endtry.

  endmethod.                    "set_column_text

  method set_sort.
    try.
        mo_sorts->add_sort( columnname = iv_col
                            sequence   = iv_seq
                            subtotal   = iv_subt ).
      catch cx_salv_not_found .
      catch cx_salv_existing .
      catch cx_salv_data_error .
    endtry.
  endmethod.                    "set_sort

  method on_user_command.

*    case e_salv_function.
*      when 'EXCEL'.
**        data(lo_selection) = mo_alv->get_selections( ).
**        data(lt_rows) = lo_selection->get_selected_rows( ).
*
*        data lv_fname type rlgrap-filename.
*        data lv_fname2 type string.
*        data ls_list like line of mt_list.
*
*        loop at mt_list into ls_list.
*
*          if ls_list-ddurm = text-a01.
*            ls_list-ddurm = text-e01.
*          elseif ls_list-ddurm = text-a02.
*            ls_list-ddurm = text-e02.
*          endif.
*
*          if ls_list-avdrm = text-a01.
*            ls_list-avdrm = text-e03.
*          endif.
*          modify mt_list from ls_list.
*        endloop.
*
*
*
*        call function 'WS_FILENAME_GET'
*          exporting
*            def_filename     = 'evrimraporu.xlsx'
*            def_path         = 'C:\'
*            mask             = ',*'
*            mode             = 'S'
*            title            = 'File:'(025)
*          importing
*            filename         = lv_fname
*          exceptions
*            inv_winsys       = 1
*            no_batch         = 2
*            selection_cancel = 3
*            selection_error  = 4.
*
*        check sy-subrc = 0.
*
*        mo_alv->refresh( ).
*        lv_fname2 = lv_fname.
*
*        data(lv_xml_xstr) = mo_alv->to_xml( if_salv_bs_xml=>c_type_xlsx ).
*        data : lt_data type solix_tab.
*
*        call function 'SCMS_XSTRING_TO_BINARY'
*          exporting
*            buffer     = lv_xml_xstr
**           APPEND_TO_TABLE       = ' '
**       IMPORTING
**           OUTPUT_LENGTH         =
*          tables
*            binary_tab = lt_data.
*
*        call function 'GUI_DOWNLOAD'
*          exporting
**           BIN_FILESIZE                    =
*            filename = lv_fname2
**            'C:\temp\file.xlsx'
*            filetype = 'BIN'
**           APPEND   = ' '
**           WRITE_FIELD_SEPARATOR           = ' '
**           HEADER   = '00'
**           TRUNC_TRAILING_BLANKS           = ' '
**           WRITE_LF = 'X'
**           COL_SELECT                      = ' '
**           COL_SELECT_MASK                 = ' '
**           DAT_MODE = ' '
**           CONFIRM_OVERWRITE               = ' '
**           NO_AUTH_CHECK                   = ' '
**           CODEPAGE = ' '
**           IGNORE_CERR                     = ABAP_TRUE
**           REPLACEMENT                     = '#'
**           WRITE_BOM                       = ' '
**           TRUNC_TRAILING_BLANKS_EOL       = 'X'
**           WK1_N_FORMAT                    = ' '
**           WK1_N_SIZE                      = ' '
**           WK1_T_FORMAT                    = ' '
**           WK1_T_SIZE                      = ' '
**           WRITE_LF_AFTER_LAST_LINE        = ABAP_TRUE
**           SHOW_TRANSFER_STATUS            = ABAP_TRUE
**           VIRUS_SCAN_PROFILE              = '/SCET/GUI_DOWNLOAD'
** IMPORTING
**           FILELENGTH                      =
*          tables
*            data_tab = lt_data
**           FIELDNAMES                      =
** EXCEPTIONS
**           FILE_WRITE_ERROR                = 1
**           NO_BATCH = 2
**           GUI_REFUSE_FILETRANSFER         = 3
**           INVALID_TYPE                    = 4
**           NO_AUTHORITY                    = 5
**           UNKNOWN_ERROR                   = 6
**           HEADER_NOT_ALLOWED              = 7
**           SEPARATOR_NOT_ALLOWED           = 8
**           FILESIZE_NOT_ALLOWED            = 9
**           HEADER_TOO_LONG                 = 10
**           DP_ERROR_CREATE                 = 11
**           DP_ERROR_SEND                   = 12
**           DP_ERROR_WRITE                  = 13
**           UNKNOWN_DP_ERROR                = 14
**           ACCESS_DENIED                   = 15
**           DP_OUT_OF_MEMORY                = 16
**           DISK_FULL                       = 17
**           DP_TIMEOUT                      = 18
**           FILE_NOT_FOUND                  = 19
**           DATAPROVIDER_EXCEPTION          = 20
**           CONTROL_FLUSH_ERROR             = 21
**           OTHERS   = 22
*          .
*        if sy-subrc <> 0.
** Implement suitable error handling here
*        endif.
*
*        loop at mt_list into ls_list.
*
*          if ls_list-ddurm = text-e01.
*            ls_list-ddurm = text-a01.
*          elseif ls_list-ddurm = text-e02.
*            ls_list-ddurm = text-a02.
*          endif.
*
*          if ls_list-avdrm = text-e03.
*            ls_list-avdrm = text-a01.
*          endif.
*          modify mt_list from ls_list.
*        endloop.
*
*
*
*
*        mo_alv->refresh( ).
*      when others.
*    endcase.

  endmethod.                   "on_user_command

  method on_link_click.

*    case column.
*      when 'BELNR'.
*    endcase.

  endmethod.                    "on_link_click


  method on_after_user_command.

*    case e_salv_function.
*      when 'CREATE'.
*        data(lo_selection) = mo_alv->get_selections( ).
*        data(lt_rows) = lo_selection->get_selected_rows( ).
*
**        me->asset_batch( lt_rows ).
*
*        mo_alv->refresh( ).
*      when others.
*    endcase.

  endmethod.                    "on_user_command

  method counter.

    describe table mt_list lines iv_count.

  endmethod.

endclass.

