*&---------------------------------------------------------------------*
*&  Include           ZEM_P011_I06
*&---------------------------------------------------------------------*

CLASS lcl_display DEFINITION ABSTRACT.
  PUBLIC SECTION.
    CLASS-DATA : go_matched   TYPE REF TO lcl_display,
                 go_missing   TYPE REF TO lcl_display,
                 go_over      TYPE REF TO lcl_display,
                 go_incorrect TYPE REF TO lcl_display,
                 go_header    TYPE REF TO lcl_display.

    CLASS-METHODS :
      factory
        IMPORTING iv_output_type TYPE sy-ucomm
        RETURNING VALUE(ro_obj)  TYPE REF TO lcl_display,

      create_fcat
        IMPORTING iv_strname     TYPE dd02l-tabname
        RETURNING VALUE(rt_fcat) TYPE lvc_t_fcat,

      modify_fcat
        CHANGING ct_fcat TYPE lvc_t_fcat,

      set_column_color
        CHANGING ct_fcat TYPE lvc_t_fcat,

      set_layout
        IMPORTING iv_title         TYPE any OPTIONAL
        RETURNING VALUE(rs_layout) TYPE lvc_s_layo,

      exclude_buttons
        RETURNING VALUE(rt_exclude) TYPE ui_functions,

      display_alv_grid
        IMPORTING io_grid    TYPE REF TO cl_gui_alv_grid
                  is_layout  TYPE lvc_s_layo
                  it_exclude TYPE ui_functions
        CHANGING  ct_fcat    TYPE lvc_t_fcat
                  ct_outtab  TYPE ANY TABLE,
      refresh_alv
        IMPORTING io_grid TYPE REF TO cl_gui_alv_grid.


    METHODS :
      process_output  ABSTRACT,
      create_alv_grid ABSTRACT.

    METHODS :
      handle_hotspot_click_matched FOR EVENT hotspot_click OF cl_gui_alv_grid
        IMPORTING e_row_id e_column_id es_row_no,

      handle_hotspot_click_incorrect FOR EVENT hotspot_click OF cl_gui_alv_grid
        IMPORTING e_row_id e_column_id es_row_no.

ENDCLASS.                    "lcl_display DEFINITION


CLASS lcl_matched DEFINITION INHERITING FROM lcl_display.
  PUBLIC SECTION.
    METHODS :
      process_output REDEFINITION,
      create_alv_grid REDEFINITION.

ENDCLASS.                    "lcl_matched DEFINITION

CLASS lcl_matched IMPLEMENTATION.
  METHOD process_output.
    create_alv_grid( ).
  ENDMETHOD.                    "process_output

  METHOD create_alv_grid.
    CONSTANTS :
      lc_ccont   TYPE scrfname VALUE 'MATCHED_CONT',
      lc_strname TYPE strname  VALUE 'ZEM_S036',
      lc_dynnr   TYPE sydynnr  VALUE '0100'.

    DATA : lo_matched_grid TYPE REF TO cl_gui_alv_grid.
    DATA : lo_cont TYPE REF TO cl_gui_custom_container.

    DATA : lt_fcat    TYPE lvc_t_fcat,
           lt_exclude TYPE ui_functions,
           ls_layout  TYPE lvc_s_layo.

    CREATE OBJECT lo_cont
      EXPORTING
        container_name = lc_ccont
        dynnr          = lc_dynnr
        repid          = sy-repid.

    lt_fcat = create_fcat( lc_strname ).
    ls_layout = set_layout( ).
    lt_exclude = exclude_buttons( ).

    CREATE OBJECT lo_matched_grid
      EXPORTING
        i_parent = lo_cont.

    display_alv_grid(  EXPORTING io_grid    = lo_matched_grid
                                 is_layout  = ls_layout
                                 it_exclude = lt_exclude
                       CHANGING  ct_fcat    = lt_fcat
                                 ct_outtab  = go_main->mt_matched ).

    SET HANDLER handle_hotspot_click_matched FOR lo_matched_grid.
  ENDMETHOD.
ENDCLASS.                    "lcl_matched IMPLEMENTATION


CLASS lcl_missing DEFINITION INHERITING FROM lcl_display.
  PUBLIC SECTION.
    METHODS :
      process_output REDEFINITION,
      create_alv_grid REDEFINITION.
ENDCLASS.
*
CLASS lcl_missing IMPLEMENTATION.
  METHOD process_output.
    create_alv_grid( ).
  ENDMETHOD.                    "process_output

  METHOD create_alv_grid.
    CONSTANTS :
      lc_ccont   TYPE scrfname VALUE 'MISSING_CONT',
      lc_strname TYPE strname  VALUE 'ZEM_S038',
      lc_dynnr   TYPE sydynnr  VALUE '0100'.

    DATA : lo_missing_grid TYPE REF TO cl_gui_alv_grid.
    DATA : lo_cont TYPE REF TO cl_gui_custom_container.

    DATA : lt_fcat    TYPE lvc_t_fcat,
           lt_exclude TYPE ui_functions,
           ls_layout  TYPE lvc_s_layo.

    CREATE OBJECT lo_cont
      EXPORTING
        container_name = lc_ccont
        dynnr          = lc_dynnr
        repid          = sy-repid.

    lt_fcat = create_fcat( lc_strname ).
    ls_layout = set_layout( ).
    lt_exclude = exclude_buttons( ).

    CREATE OBJECT lo_missing_grid
      EXPORTING
        i_parent = lo_cont.

    display_alv_grid(  EXPORTING io_grid    = lo_missing_grid
                                 is_layout  = ls_layout
                                 it_exclude = lt_exclude
                       CHANGING  ct_fcat    = lt_fcat
                                 ct_outtab  = go_main->mt_missing ).

  ENDMETHOD.
ENDCLASS.



CLASS lcl_over DEFINITION INHERITING FROM lcl_display.
  PUBLIC SECTION.
    METHODS :
      process_output REDEFINITION,
      create_alv_grid REDEFINITION.
ENDCLASS.
*
CLASS lcl_over IMPLEMENTATION.
  METHOD process_output.
    create_alv_grid( ).
  ENDMETHOD.                    "process_output

  METHOD create_alv_grid.
    CONSTANTS :
      lc_ccont   TYPE scrfname VALUE 'OVER_CONT',
      lc_strname TYPE strname  VALUE 'ZEM_S038',
      lc_dynnr   TYPE sydynnr  VALUE '0100'.

    DATA : lo_over_grid TYPE REF TO cl_gui_alv_grid.
    DATA : lo_cont TYPE REF TO cl_gui_custom_container.

    DATA : lt_fcat    TYPE lvc_t_fcat,
           lt_exclude TYPE ui_functions,
           ls_layout  TYPE lvc_s_layo.

    CREATE OBJECT lo_cont
      EXPORTING
        container_name = lc_ccont
        dynnr          = lc_dynnr
        repid          = sy-repid.

    lt_fcat = create_fcat( lc_strname ).
    ls_layout = set_layout( ).
    lt_exclude = exclude_buttons( ).

    CREATE OBJECT lo_over_grid
      EXPORTING
        i_parent = lo_cont.

    display_alv_grid(  EXPORTING io_grid    = lo_over_grid
                                 is_layout  = ls_layout
                                 it_exclude = lt_exclude
                       CHANGING  ct_fcat    = lt_fcat
                                 ct_outtab  = go_main->mt_over ).

  ENDMETHOD.
ENDCLASS.


CLASS lcl_incorrect DEFINITION INHERITING FROM lcl_display.
  PUBLIC SECTION.
    METHODS :
      process_output REDEFINITION,
      create_alv_grid REDEFINITION.
ENDCLASS.
*
CLASS lcl_incorrect IMPLEMENTATION.
  METHOD process_output.
    create_alv_grid( ).
  ENDMETHOD.                    "process_output

  METHOD create_alv_grid.
    CONSTANTS :
      lc_ccont   TYPE scrfname VALUE 'INCORRECT_CONT',
      lc_strname TYPE strname  VALUE 'ZEM_S037',
      lc_dynnr   TYPE sydynnr  VALUE '0100'.

    DATA : lo_incorrect_grid TYPE REF TO cl_gui_alv_grid.
    DATA : lo_cont TYPE REF TO cl_gui_custom_container.

    DATA : lt_fcat    TYPE lvc_t_fcat,
           lt_exclude TYPE ui_functions,
           ls_layout  TYPE lvc_s_layo.

    CREATE OBJECT lo_cont
      EXPORTING
        container_name = lc_ccont
        dynnr          = lc_dynnr
        repid          = sy-repid.

    lt_fcat = create_fcat( lc_strname ).
    ls_layout = set_layout( ).
    lt_exclude = exclude_buttons( ).

    CREATE OBJECT lo_incorrect_grid
      EXPORTING
        i_parent = lo_cont.

    display_alv_grid(  EXPORTING io_grid    = lo_incorrect_grid
                                 is_layout  = ls_layout
                                 it_exclude = lt_exclude
                       CHANGING  ct_fcat    = lt_fcat
                                 ct_outtab  = go_main->mt_incorrect ).

    SET HANDLER handle_hotspot_click_incorrect FOR lo_incorrect_grid.
  ENDMETHOD.
ENDCLASS.

CLASS lcl_header DEFINITION INHERITING FROM lcl_display.
  PUBLIC SECTION.
    METHODS :
      process_output REDEFINITION,
      create_alv_grid REDEFINITION.

ENDCLASS.                    "lcl_matched DEFINITION
CLASS lcl_header IMPLEMENTATION.
  METHOD process_output.
    create_alv_grid( ).
  ENDMETHOD.                    "process_output
  METHOD create_alv_grid.

    DATA: lo_document TYPE REF TO cl_dd_document,
          lo_doctable TYPE REF TO cl_dd_table_element,
          lo_column1  TYPE REF TO cl_dd_area,
          lo_column2  TYPE REF TO cl_dd_area.
    DATA: lv_text TYPE sdydo_text_element.
    DATA: lv_begda TYPE char10.
    DATA: lv_endda TYPE char10.

    CREATE OBJECT lo_document.

    WRITE go_main->ms_param-budat_l TO lv_begda.
    WRITE go_main->ms_param-budat_h TO lv_endda.
    CONCATENATE go_main->ms_param-name1 '- Ekstre Karşılaştırma' '(' lv_begda '-' lv_endda ')'
           INTO lv_text SEPARATED BY space.
    CALL METHOD lo_document->add_text
      EXPORTING
        text      = lv_text
        sap_style = cl_dd_area=>heading.

    CALL METHOD lo_document->underline.

    CALL METHOD lo_document->add_table
      EXPORTING
        no_of_columns               = 2
        cell_background_transparent = ' '
      IMPORTING
        table                       = lo_doctable.

    CALL METHOD lo_doctable->add_column
      IMPORTING
        column = lo_column1.

    CALL METHOD lo_doctable->add_column
      IMPORTING
        column = lo_column2.

    CALL METHOD lo_column1->add_icon
      EXPORTING
        sap_icon = 'ICON_STATUS_BOOKED'.
    CALL METHOD lo_column1->add_text
      EXPORTING
        text         = 'Eşleşen Belgeler'
        sap_emphasis = cl_dd_area=>strong.

    lv_text = lines( go_main->mt_matched ).
    CALL METHOD lo_column2->add_text
      EXPORTING
        text = lv_text.

    CALL METHOD lo_doctable->new_row.

    CALL METHOD lo_column1->add_icon
      EXPORTING
        sap_icon = 'ICON_STATUS_OPEN'.
    CALL METHOD lo_column1->add_text
      EXPORTING
        text         = 'Eksik Belgeler'
        sap_emphasis = cl_dd_area=>strong.

    lv_text = lines( go_main->mt_missing ).

    CALL METHOD lo_column2->add_text
      EXPORTING
        text = lv_text.

    CALL METHOD lo_doctable->new_row.

    CALL METHOD lo_column1->add_icon
      EXPORTING
        sap_icon = 'ICON_STATUS_PARTLY_BOOKED'.
    CALL METHOD lo_column1->add_text
      EXPORTING
        text         = 'Fazla Belgeler'
        sap_emphasis = cl_dd_area=>strong.

    lv_text = lines( go_main->mt_over ).

    CALL METHOD lo_column2->add_text
      EXPORTING
        text = lv_text.

    CALL METHOD lo_doctable->new_row.

    CALL METHOD lo_column1->add_icon
      EXPORTING
        sap_icon = 'ICON_STATUS_REVERSE'.
    CALL METHOD lo_column1->add_text
      EXPORTING
        text         = 'Hatalı Belgeler'
        sap_emphasis = cl_dd_area=>strong.

    lv_text = lines( go_main->mt_incorrect ).

    CALL METHOD lo_column2->add_text
      EXPORTING
        text = lv_text.

    CALL METHOD lo_document->merge_document.

    CALL METHOD lo_document->display_document
      EXPORTING
        container = 'HEADER_CONT'.

  ENDMETHOD.
ENDCLASS.

CLASS lcl_display IMPLEMENTATION.
  METHOD factory.
    CASE iv_output_type.
      WHEN 'TAB_FC1'.
        IF lcl_display=>go_matched IS NOT BOUND.
          CREATE OBJECT lcl_display=>go_matched TYPE lcl_matched.
*          lcl_display=>go_matched = NEW lcl_matched( ).
        ENDIF.
        ro_obj = lcl_display=>go_matched.
      WHEN 'TAB_FC2'.
        IF lcl_display=>go_missing IS NOT BOUND.
          CREATE OBJECT lcl_display=>go_missing TYPE lcl_missing.
*          lcl_display=>go_missing = NEW lcl_missing( ).
        ENDIF.
        ro_obj = lcl_display=>go_missing.
      WHEN 'TAB_FC3'.
        IF lcl_display=>go_over IS NOT BOUND.
          CREATE OBJECT lcl_display=>go_over TYPE lcl_over.
*          lcl_display=>go_over = NEW lcl_over( ).
        ENDIF.
        ro_obj = lcl_display=>go_over.
      WHEN 'TAB_FC4'.
        IF lcl_display=>go_incorrect IS NOT BOUND.
          CREATE OBJECT lcl_display=>go_incorrect TYPE lcl_incorrect.
*          lcl_display=>go_incorrect = NEW lcl_incorrect( ).
        ENDIF.
        ro_obj = lcl_display=>go_incorrect.
      WHEN 'HEADER'.
        IF lcl_display=>go_header IS NOT BOUND.
          CREATE OBJECT lcl_display=>go_header TYPE lcl_header.
*          lcl_display=>go_header = NEW lcl_header( ).
        ENDIF.
        ro_obj = lcl_display=>go_header.
      WHEN OTHERS.
    ENDCASE.
  ENDMETHOD.                    "factory

  METHOD create_fcat.
    CALL FUNCTION 'LVC_FIELDCATALOG_MERGE'
      EXPORTING
        i_structure_name       = iv_strname
        i_client_never_display = abap_true
        i_bypassing_buffer     = abap_true
      CHANGING
        ct_fieldcat            = rt_fcat
      EXCEPTIONS
        inconsistent_interface = 1
        program_error          = 2
        OTHERS                 = 3.

    IF sy-subrc = 0.
      modify_fcat( CHANGING ct_fcat = rt_fcat  ).
      set_column_color( CHANGING ct_fcat = rt_fcat  ).
    ENDIF.
  ENDMETHOD.

  METHOD modify_fcat.
    FIELD-SYMBOLS : <ls_fcat> LIKE LINE OF ct_fcat.

    LOOP AT ct_fcat ASSIGNING <ls_fcat>.
      CASE <ls_fcat>-fieldname.
        WHEN 'DEBIT' OR 'DEBIT_L' OR 'DEBIT_R'.
          <ls_fcat>-reptext   =
          <ls_fcat>-scrtext_l =
          <ls_fcat>-scrtext_m =
          <ls_fcat>-scrtext_s = text-h03.
        WHEN 'CREDT' OR 'CREDT_L' OR 'CREDT_R'.
          <ls_fcat>-reptext   =
          <ls_fcat>-scrtext_l =
          <ls_fcat>-scrtext_m =
          <ls_fcat>-scrtext_s = text-h04.
        WHEN 'XBLNR' OR 'XBLNR_L' OR 'XBLNR_R' .
          <ls_fcat>-reptext   =
          <ls_fcat>-scrtext_l =
          <ls_fcat>-scrtext_m =
          <ls_fcat>-scrtext_s = text-h05.
        WHEN 'BTICON'.
          <ls_fcat>-reptext   =
          <ls_fcat>-scrtext_l =
          <ls_fcat>-scrtext_m =
          <ls_fcat>-scrtext_s = text-h06.
          <ls_fcat>-icon = abap_true.
          <ls_fcat>-fix_column = abap_true.
        WHEN 'FNICON'.
          <ls_fcat>-reptext   =
          <ls_fcat>-scrtext_l =
          <ls_fcat>-scrtext_m =
          <ls_fcat>-scrtext_s = text-h07.
          <ls_fcat>-icon = abap_true.
          <ls_fcat>-fix_column = abap_true.
        WHEN 'PBICON'.
          <ls_fcat>-reptext   =
          <ls_fcat>-scrtext_l =
          <ls_fcat>-scrtext_m =
          <ls_fcat>-scrtext_s = text-h08.
          <ls_fcat>-icon = abap_true.
          <ls_fcat>-fix_column = abap_true.
        WHEN 'TTICON'.
          <ls_fcat>-reptext   =
          <ls_fcat>-scrtext_l =
          <ls_fcat>-scrtext_m =
          <ls_fcat>-scrtext_s = text-h09.
          <ls_fcat>-icon = abap_true.
          <ls_fcat>-fix_column = abap_true.
        WHEN 'BELNR_R'.
          <ls_fcat>-hotspot = abap_true.
        WHEN OTHERS.
      ENDCASE.
    ENDLOOP.
  ENDMETHOD.

  METHOD set_column_color.
    FIELD-SYMBOLS : <ls_fcat> LIKE LINE OF ct_fcat.

    LOOP AT ct_fcat ASSIGNING <ls_fcat>.
      IF <ls_fcat>-fieldname CS '_L'.
        <ls_fcat>-emphasize = 'C200'.
      ELSEIF <ls_fcat>-fieldname CS '_R'.
        <ls_fcat>-emphasize = 'C300'.
      ELSE.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

  METHOD set_layout.
    rs_layout-sel_mode = 'A'.
    rs_layout-zebra = abap_true.
    rs_layout-grid_title = iv_title.
  ENDMETHOD.                    "set_layout

  METHOD exclude_buttons.
    APPEND :
      cl_gui_alv_grid=>mc_fc_graph             TO rt_exclude ,
      cl_gui_alv_grid=>mc_fc_info              TO rt_exclude ,
      cl_gui_alv_grid=>mc_fc_print_back        TO rt_exclude ,
      cl_gui_alv_grid=>mc_fc_loc_copy_row      TO rt_exclude ,
      cl_gui_alv_grid=>mc_fc_loc_copy          TO rt_exclude ,
      cl_gui_alv_grid=>mc_fc_loc_insert_row    TO rt_exclude ,
      cl_gui_alv_grid=>mc_fc_loc_append_row    TO rt_exclude ,
      cl_gui_alv_grid=>mc_fc_loc_delete_row    TO rt_exclude ,
      cl_gui_alv_grid=>mc_fc_loc_cut           TO rt_exclude ,
      cl_gui_alv_grid=>mc_fc_loc_paste         TO rt_exclude ,
      cl_gui_alv_grid=>mc_fc_loc_paste_new_row TO rt_exclude .
  ENDMETHOD.                    "exclude_buttons

  METHOD display_alv_grid.
    DATA : ls_var TYPE disvariant .
    ls_var-report = sy-repid.

    io_grid->set_table_for_first_display(
       EXPORTING
        is_layout                     = is_layout
        i_bypassing_buffer            = 'X'
        it_toolbar_excluding          = it_exclude
        i_save                        = 'A'
        is_variant                    = ls_var
      CHANGING
        it_outtab                     = ct_outtab
        it_fieldcatalog               = ct_fcat
      EXCEPTIONS
        invalid_parameter_combination = 1
        program_error                 = 2
        too_many_lines                = 3
        OTHERS                        = 4 ).
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.

  ENDMETHOD.                    "display_alv_grid

  METHOD refresh_alv.
    DATA ls_stable TYPE lvc_s_stbl.

    ls_stable-row = ls_stable-col = abap_true.

    IF io_grid IS BOUND.
      io_grid->refresh_table_display( is_stable = ls_stable ).
    ENDIF.
  ENDMETHOD.

  METHOD handle_hotspot_click_matched.
    FIELD-SYMBOLS : <ls_matched> LIKE LINE OF go_main->mt_matched.

    CASE e_column_id.
      WHEN 'BELNR_R'.
        READ TABLE go_main->mt_matched ASSIGNING <ls_matched> INDEX es_row_no-row_id.

        SET PARAMETER ID : 'BLN' FIELD <ls_matched>-belnr_r,
                           'BUK' FIELD go_main->ms_param-bukrs,
                           'GJR' FIELD <ls_matched>-bldat_r(4).

        CALL TRANSACTION 'FB03' AND SKIP FIRST SCREEN.
    ENDCASE.
  ENDMETHOD.

  METHOD handle_hotspot_click_incorrect.
    FIELD-SYMBOLS : <ls_incorrect> LIKE LINE OF go_main->mt_incorrect.

    CASE e_column_id.
      WHEN 'BELNR_R'.
        READ TABLE go_main->mt_incorrect ASSIGNING <ls_incorrect> INDEX es_row_no-row_id.

        SET PARAMETER ID : 'BLN' FIELD <ls_incorrect>-belnr_r,
                           'BUK' FIELD go_main->ms_param-bukrs,
                           'GJR' FIELD <ls_incorrect>-bldat_r(4).

        CALL TRANSACTION 'FB03' AND SKIP FIRST SCREEN.
    ENDCASE.
  ENDMETHOD.

ENDCLASS.                    "lcl_display IMPLEMENTATION
