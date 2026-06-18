*&---------------------------------------------------------------------*
*&  Include           ZFI_P192_I03
*&---------------------------------------------------------------------*

CLASS lcl_main DEFINITION.

  PUBLIC SECTION.
    TYPES : BEGIN OF ty_param,
              bukrs   TYPE bukrs,
              lifnr   TYPE lifnr,
              kunnr   TYPE kunnr,
              name1   TYPE name1,
              umskz   TYPE RANGE OF umskz,
              budat_l TYPE budat,
              budat_h TYPE budat,
              waers   TYPE waers,
              sitms   TYPE xfeld,
              oitms   TYPE xfeld,
              vitms   TYPE xfeld,
              citms   TYPE xfeld,
            END OF ty_param.

    TYPES : BEGIN OF ty_ekstre_hash,
              bldat   TYPE datum,
              xblnr   TYPE xblnr1,
              waers   TYPE waers,
              debit   TYPE netwr,
              credt   TYPE netwr,
              belnr   TYPE belnr_d,
              matched TYPE xfeld,
            END OF ty_ekstre_hash.
    DATA : ms_param TYPE ty_param.

    DATA : mv_koart TYPE koart.
    DATA : mt_ekstre TYPE zem_tt025,
           mt_xls    TYPE STANDARD TABLE OF zem_s032.

    DATA : mt_ekstre_hash TYPE HASHED TABLE OF ty_ekstre_hash
                          WITH UNIQUE KEY bldat xblnr waers debit credt belnr,
           mt_xls_hash    TYPE SORTED TABLE OF zem_s032
                          WITH NON-UNIQUE DEFAULT KEY.

    DATA : mt_matched   TYPE STANDARD TABLE OF zem_s036,
           mt_missing   TYPE STANDARD TABLE OF zem_s038,
           mt_over      TYPE STANDARD TABLE OF zem_s038,
           mt_incorrect TYPE STANDARD TABLE OF zem_s037.

    METHODS :
      set_init,
      get_file,
      sample_excel,
      screen_output,
      at_selection_screen,
      check_screen_values,
      get_excel_data RETURNING VALUE(rv_subrc) TYPE sy-subrc,
      get_ekstre_data,
      process_data,
      set_screen_parameters,
      progress_indicator IMPORTING iv_text TYPE any,
      prepare_report.

  PROTECTED SECTION.

  PRIVATE SECTION.

ENDCLASS.                    "lcl_main DEFINITION

*----------------------------------------------------------------------*
*       CLASS lcl_main IMPLEMENTATION
*----------------------------------------------------------------------*
CLASS lcl_main IMPLEMENTATION.

  METHOD set_init.
    DATA : lv_button TYPE smp_dyntxt.
    lv_button-icon_id = '@J2@'.
    lv_button-quickinfo = text-t01.
    sscrfields-functxt_01 = lv_button.
  ENDMETHOD.                    "set_init

  METHOD get_file.
    CALL FUNCTION 'KD_GET_FILENAME_ON_F4'
      EXPORTING
        program_name  = syst-repid
        dynpro_number = syst-dynnr
        static        = 'X'
      CHANGING
        file_name     = p_fname.
  ENDMETHOD.

  METHOD at_selection_screen.
    CASE sscrfields-ucomm.
      WHEN 'FC01'.
        me->sample_excel( ).
      WHEN 'ONLI'.
        me->check_screen_values( ).
      WHEN OTHERS.
    ENDCASE.
  ENDMETHOD.

  METHOD screen_output.
    LOOP AT SCREEN.
      IF screen-group1 = 'CUS'.
        IF rb_cust = abap_true.
          screen-active = 1.
        ELSE.
          screen-active = 0.
        ENDIF.
      ELSEIF screen-group1 = 'VEN'.
        IF rb_vend = abap_true.
          screen-active = 1.
        ELSE.
          screen-active = 0.
        ENDIF.
      ENDIF.
      MODIFY SCREEN.
    ENDLOOP.
  ENDMETHOD.

  METHOD check_screen_values.
    IF s_bukrs[] IS INITIAL.
      SET CURSOR FIELD 'S_BUKRS-LOW'. MESSAGE text-m04 TYPE 'E'.
      LEAVE LIST-PROCESSING.
    ENDIF.
    IF rb_cust = abap_true.
      IF s_kunnr[] IS INITIAL.
        SET CURSOR FIELD 'S_KUNNR-LOW'. MESSAGE text-m05 TYPE 'E'.
        LEAVE LIST-PROCESSING.
      ENDIF.
    ELSE.
      IF s_lifnr[] IS INITIAL.
        SET CURSOR FIELD 'S_LIFNR-LOW'. MESSAGE text-m06 TYPE 'E'.
        LEAVE LIST-PROCESSING.
      ENDIF.
    ENDIF.
    IF p_fname IS INITIAL.
      SET CURSOR FIELD 'P_FNAME'. MESSAGE text-m07 TYPE 'E'.
      LEAVE LIST-PROCESSING.
    ENDIF.
  ENDMETHOD.

  METHOD progress_indicator.
    CALL FUNCTION 'SAPGUI_PROGRESS_INDICATOR'
      EXPORTING
        percentage = 75
        text       = iv_text
      EXCEPTIONS
        OTHERS     = 1.
  ENDMETHOD.

  METHOD get_excel_data.
    DATA: lt_exceldata TYPE STANDARD TABLE OF alsmex_tabline.
    DATA: lv_begin TYPE i.
    DATA: lv_end   TYPE i.
    DATA: lv_max_rows  TYPE i VALUE 9999.
    DATA: lv_empty   TYPE c.
    DATA: lv_dummy   TYPE c.
    DATA: lv_d  TYPE char2,
          lv_dn TYPE numc2,
          lv_m  TYPE char2,
          lv_y  TYPE char4.
    DATA: lv_value TYPE char50.
    DATA: lv_text TYPE char100.
    DATA: lv_beginc TYPE char10.
    DATA: lv_endc   TYPE char10.

    FIELD-SYMBOLS : <ls_exceldata> LIKE LINE OF lt_exceldata,
                    <ls_xls>       LIKE LINE OF mt_xls,
                    <lv_val>       TYPE any.

    lv_begin =  1.
    lv_end   = lv_max_rows.
    WHILE lv_empty IS INITIAL.
      lv_beginc = lv_begin. CONDENSE lv_beginc NO-GAPS.
      lv_endc = lv_end. CONDENSE lv_endc NO-GAPS.
      CONCATENATE text-t02 lv_beginc '-' lv_endc
             INTO lv_text SEPARATED BY space.
*      lv_text = text-t02 && lv_begin && '-' && lv_end.
      progress_indicator( iv_text = lv_text ).

      CLEAR lt_exceldata.
      CALL FUNCTION 'ALSM_EXCEL_TO_INTERNAL_TABLE'
        EXPORTING
          filename                = p_fname
          i_begin_col             = 1
          i_begin_row             = lv_begin
          i_end_col               = 5
          i_end_row               = lv_end
        TABLES
          intern                  = lt_exceldata
        EXCEPTIONS
          inconsistent_parameters = 1
          upload_ole              = 2
          OTHERS                  = 3.
      IF sy-subrc <> 0.
        lv_empty = 'X'.
        CONTINUE.
      ENDIF.

      IF lt_exceldata IS INITIAL.
        lv_empty = 'X'.
        CONTINUE.
      ENDIF.

      IF lv_begin = 1 AND cb_head = abap_true.
        SORT lt_exceldata BY row.
        DELETE lt_exceldata WHERE row = 0001.
      ENDIF.

      lv_begin = lv_end + 1.
      lv_end   = lv_begin + lv_max_rows.

      LOOP AT lt_exceldata ASSIGNING <ls_exceldata>.
        AT NEW row.
          APPEND INITIAL LINE TO mt_xls ASSIGNING <ls_xls>.
        ENDAT.

        ASSIGN COMPONENT <ls_exceldata>-col OF STRUCTURE <ls_xls> TO <lv_val>.
        IF sy-subrc EQ 0.
          lv_value = <ls_exceldata>-value.

          CASE <ls_exceldata>-col.
            WHEN '0001'.
              TRANSLATE lv_value USING '/.'.
              SPLIT lv_value AT '.' INTO lv_d lv_m lv_y.
              lv_dn = lv_d.
              CONCATENATE lv_y lv_m lv_dn INTO lv_value.
*              lv_value = lv_y && lv_m && lv_dn.
            WHEN '0002' OR '0003'.
              TRANSLATE lv_value TO UPPER CASE.
            WHEN '0004' OR '0005'.
              TRANSLATE lv_value USING '. '.
              CONDENSE lv_value NO-GAPS.
              TRANSLATE lv_value USING ',.'.
*              SPLIT lv_value AT ',' INTO lv_value lv_dummy.
            WHEN OTHERS.
          ENDCASE.

          TRY.
              <lv_val> = lv_value.
            CATCH cx_root.
          ENDTRY.
        ENDIF.
      ENDLOOP.

    ENDWHILE.

    IF mt_xls IS INITIAL.
      rv_subrc = 4.
    ENDIF.

  ENDMETHOD.                    "get_data

  METHOD prepare_report.
    DATA : lv_subrc TYPE sy-subrc.

* Excel dosyası okunuyor..
    lv_subrc = me->get_excel_data( ).
    IF lv_subrc <> 0.
      LEAVE LIST-PROCESSING.
    ENDIF.

* Seçim değerlerini topla..
    me->set_screen_parameters( ).

* Ekstre verisi okunuyor..
    me->get_ekstre_data( ).

* Ekstre karşılaştır..
    me->process_data( ).

  ENDMETHOD.

  METHOD set_screen_parameters.

    IF rb_cust = abap_true.
      mv_koart = 'D'. "Müşteri
    ELSE.
      mv_koart = 'K'. "Satıcı
    ENDIF.

    ms_param-bukrs   = s_bukrs-low.
    ms_param-lifnr   = s_lifnr-low.
    ms_param-kunnr   = s_kunnr-low.
    ms_param-umskz   = s_umskz[].
    ms_param-budat_l = s_budat-low.
    ms_param-budat_h = s_budat-high.
    ms_param-waers   = s_waers-low.
    ms_param-sitms   = cb_sitms.
    ms_param-oitms   = cb_oitms.
    ms_param-vitms   = cb_vitms.
    ms_param-citms   = cb_citms.

    IF ms_param-budat_l IS INITIAL.
      ms_param-budat_l = '19000101'.
    ENDIF.
    IF ms_param-budat_h IS INITIAL.
      ms_param-budat_h = '99991231'.
    ENDIF.

    CASE mv_koart.
      WHEN 'D'.
        select single customername
          from i_customer
          where customer = @ms_param-kunnr
          into @ms_param-name1.
      WHEN 'K'.
        select single suppliername
          from i_supplier
          where supplier = @ms_param-lifnr
          into @ms_param-name1.
    ENDCASE.

  ENDMETHOD.

  METHOD get_ekstre_data.

    progress_indicator( iv_text = text-t03 ).
    CASE mv_koart.
      WHEN 'D'. "Müşteri
        CALL FUNCTION 'ZEM_F001_30'
          EXPORTING
            i_bukrs    = ms_param-bukrs
            i_kunnr    = ms_param-kunnr
            i_umskz    = ms_param-umskz
            i_datefrom = ms_param-budat_l
            i_dateto   = ms_param-budat_h
            i_waers    = ms_param-waers
*           i_umscs    = gs_mumskz-umscs
*           i_extrx    = lv_extrx
            i_sitms    = ms_param-sitms
            i_oitms    = ms_param-oitms
            i_satitems = ms_param-vitms
          IMPORTING
            t_items    = mt_ekstre
*            e_detail   = ls_exdtl
          EXCEPTIONS
            OTHERS     = 1.
      WHEN 'K'. "Satıcı
        CALL FUNCTION 'ZEM_F001_29'
          EXPORTING
            i_bukrs    = ms_param-bukrs
            i_lifnr    = ms_param-lifnr
            i_umskz    = ms_param-umskz
            i_datefrom = ms_param-budat_l
            i_dateto   = ms_param-budat_h
            i_waers    = ms_param-waers
*           i_umscs    = gs_mumskz-umscs
*           i_extrx    = lv_extrx
            i_sitms    = ms_param-sitms
            i_oitms    = ms_param-oitms
            i_musitems = ms_param-citms
          IMPORTING
            t_items    = mt_ekstre
*            e_detail   = ls_exdtl
          EXCEPTIONS
            OTHERS     = 1.
      WHEN OTHERS.
    ENDCASE.

  ENDMETHOD.

  METHOD process_data.
    DATA : lv_credit TYPE netwr,
           lv_debit  TYPE netwr.
    DATA : lv_not_over TYPE xfeld.
    DATA : ls_icon TYPE zem_s035.

    TYPES : BEGIN OF ty_check,
              bt TYPE xfeld,
              fn TYPE xfeld,
              pb TYPE xfeld,
              tt TYPE xfeld,
            END OF ty_check.
    DATA : ls_check TYPE ty_check.
    DATA : ls_ekstre LIKE LINE OF mt_ekstre_hash.

    FIELD-SYMBOLS : <ls_xls>       LIKE LINE OF mt_xls,
                    <ls_ekst>      LIKE LINE OF mt_ekstre,
                    <ls_ekstre>    LIKE LINE OF mt_ekstre_hash,
                    <ls_matched>   LIKE LINE OF mt_matched,
                    <ls_incorrect> LIKE LINE OF mt_incorrect,
                    <ls_over>      LIKE LINE OF mt_over,
                    <ls_missing>   LIKE LINE OF mt_missing.

    progress_indicator( text-t04 ).

    SORT mt_ekstre BY bldat belnr xblnr debit credt waers.
    DELETE ADJACENT DUPLICATES FROM mt_ekstre COMPARING bldat belnr xblnr waers debit credt .
*    MOVE-CORRESPONDING mt_ekstre TO mt_ekstre_hash. "düzenlenecek
*    MOVE mt_xls TO mt_xls_hash.                     "düzenlenecek
    LOOP AT mt_ekstre ASSIGNING <ls_ekst>.
      CLEAR ls_ekstre.
      MOVE-CORRESPONDING <ls_ekst> TO ls_ekstre.
      INSERT ls_ekstre INTO TABLE mt_ekstre_hash.
    ENDLOOP.
    mt_xls_hash = mt_xls.


    LOOP AT mt_xls_hash ASSIGNING <ls_xls> WHERE xblnr <> space.

      LOOP AT mt_ekstre_hash ASSIGNING <ls_ekstre>
        WHERE xblnr = <ls_xls>-xblnr
          AND matched = abap_false.

        CLEAR ls_check .

        "Fatura no
        ls_check-fn = abap_true.

        "Belge tarihi
        IF <ls_xls>-bldat = <ls_ekstre>-bldat.
          ls_check-bt = abap_true.
        ELSE.
          ls_check-bt = abap_false.
        ENDIF.

        "Tutar
        lv_credit = trunc( <ls_ekstre>-credt ).
        lv_debit  = trunc( <ls_ekstre>-debit ).

        IF ( lv_credit = <ls_xls>-credt AND lv_debit = <ls_xls>-debit ) OR
           ( lv_credit = <ls_xls>-debit AND lv_debit = <ls_xls>-credt ).
          ls_check-tt = abap_true.
        ELSE.
          ls_check-tt = abap_false.
        ENDIF.

        "Para birimi
        IF <ls_xls>-waers = <ls_ekstre>-waers.
          ls_check-pb = abap_true.
        ELSE.
          ls_check-pb = abap_false.
        ENDIF.

        IF ls_check-fn = abap_true AND
           ls_check-bt = abap_true AND
           ls_check-tt = abap_true AND
           ls_check-pb = abap_true.

          <ls_ekstre>-matched = abap_true.
          "Eşleşen belge.
          APPEND INITIAL LINE TO mt_matched ASSIGNING <ls_matched>.
          <ls_matched>-xls = <ls_xls>.
          <ls_matched>-sap = <ls_ekstre>.
          <ls_matched>-belnr_r = <ls_ekstre>-belnr.
        ELSE.
          IF ls_check-bt = abap_true. ls_icon-bticon = icon_checked. ELSE. ls_icon-bticon = icon_cancel. ENDIF.
          IF ls_check-fn = abap_true. ls_icon-fnicon = icon_checked. ELSE. ls_icon-fnicon = icon_cancel. ENDIF.
          IF ls_check-pb = abap_true. ls_icon-pbicon = icon_checked. ELSE. ls_icon-pbicon = icon_cancel. ENDIF.
          IF ls_check-tt = abap_true. ls_icon-tticon = icon_checked. ELSE. ls_icon-tticon = icon_cancel. ENDIF.

          <ls_ekstre>-matched = abap_true.
          "Hatalı Belge.
          APPEND INITIAL LINE TO mt_incorrect ASSIGNING <ls_incorrect>.
          <ls_incorrect>-icon = ls_icon.
          <ls_incorrect>-xls = <ls_xls>.
          <ls_incorrect>-sap = <ls_ekstre>.

        ENDIF.
      ENDLOOP.
      IF sy-subrc <> 0. "Fatura numarasına ait bir eşleşme yoksa.
        LOOP AT mt_ekstre_hash ASSIGNING <ls_ekstre>
            WHERE bldat = <ls_xls>-bldat
              AND waers = <ls_xls>-waers
              AND xblnr <> space.

          CLEAR : ls_icon, ls_check.

          ls_check-bt = abap_true.
          ls_check-pb = abap_true.

          "Tutar
          lv_credit = trunc( <ls_ekstre>-credt ).
          lv_debit  = trunc( <ls_ekstre>-debit ).

          IF ( lv_credit = <ls_xls>-credt AND lv_debit = <ls_xls>-debit ) OR
             ( lv_credit = <ls_xls>-debit AND lv_debit = <ls_xls>-credt ).
            ls_check-tt = abap_true.
          ELSE.
            ls_check-tt = abap_false.
          ENDIF.

          IF ls_check-bt = abap_true AND
             ls_check-tt = abap_true AND
             ls_check-pb = abap_true.

            IF ls_check-bt = abap_true. ls_icon-bticon = icon_checked. ELSE. ls_icon-bticon = icon_cancel. ENDIF.
            IF ls_check-fn = abap_true. ls_icon-fnicon = icon_checked. ELSE. ls_icon-fnicon = icon_cancel. ENDIF.
            IF ls_check-pb = abap_true. ls_icon-pbicon = icon_checked. ELSE. ls_icon-pbicon = icon_cancel. ENDIF.
            IF ls_check-tt = abap_true. ls_icon-tticon = icon_checked. ELSE. ls_icon-tticon = icon_cancel. ENDIF.

            <ls_ekstre>-matched = abap_true.

            "Hatalı Belge.
            APPEND INITIAL LINE TO mt_incorrect ASSIGNING <ls_incorrect>.
            <ls_incorrect>-icon = ls_icon.
            <ls_incorrect>-xls = <ls_xls>.
            <ls_incorrect>-sap = <ls_ekstre>.

            EXIT.
          ENDIF.
        ENDLOOP.
        IF sy-subrc <> 0. "Fazla
          "Fazla belge.
          APPEND INITIAL LINE TO mt_over ASSIGNING <ls_over>.
          MOVE-CORRESPONDING <ls_xls> TO <ls_over>.
        ENDIF.

      ENDIF.

    ENDLOOP.

    LOOP AT mt_xls_hash ASSIGNING <ls_xls> WHERE xblnr IS INITIAL.

      CLEAR lv_not_over.
      LOOP AT mt_ekstre_hash ASSIGNING <ls_ekstre>
        WHERE xblnr = space
          AND matched = abap_false.

        CLEAR ls_check.

        "Belge tarihi
        IF <ls_xls>-bldat = <ls_ekstre>-bldat.
          ls_check-bt = abap_true.
        ELSE.
          ls_check-bt = abap_false.
        ENDIF.

        "Tutar
        lv_credit = trunc( <ls_ekstre>-credt ).
        lv_debit  = trunc( <ls_ekstre>-debit ).

        IF ( lv_credit = <ls_xls>-credt AND lv_debit = <ls_xls>-debit ) OR
           ( lv_credit = <ls_xls>-debit AND lv_debit = <ls_xls>-credt ).
          ls_check-tt = abap_true.
        ELSE.
          ls_check-tt = abap_false.
        ENDIF.

        "Para birimi
        IF <ls_xls>-waers = <ls_ekstre>-waers.
          ls_check-pb = abap_true.
        ELSE.
          ls_check-pb = abap_false.
        ENDIF.

        IF ls_check-bt = abap_true AND
           ls_check-tt = abap_true AND
           ls_check-pb = abap_true.

          lv_not_over = abap_true.
          <ls_ekstre>-matched = abap_true.
          "Eşleşen belge.
          APPEND INITIAL LINE TO mt_matched ASSIGNING <ls_matched>.
          <ls_matched>-xls = <ls_xls>.
          <ls_matched>-sap = <ls_ekstre>.
          <ls_matched>-belnr_r = <ls_ekstre>-belnr.
          EXIT.
        ENDIF.
      ENDLOOP.

      IF lv_not_over <> abap_true.
        "Fazla belge.
        APPEND INITIAL LINE TO mt_over ASSIGNING <ls_over>.
        MOVE-CORRESPONDING <ls_xls> TO <ls_over>.
      ENDIF.
    ENDLOOP.

    "Eksik belgeler
    LOOP AT mt_ekstre_hash ASSIGNING <ls_ekstre> WHERE matched = abap_false.
      READ TABLE mt_xls_hash TRANSPORTING NO FIELDS
          WITH KEY bldat = <ls_ekstre>-bldat
                   xblnr = <ls_ekstre>-xblnr
                   waers = <ls_ekstre>-waers.
      IF sy-subrc <> 0.
        APPEND INITIAL LINE TO mt_missing ASSIGNING <ls_missing>.
        MOVE-CORRESPONDING <ls_ekstre> TO <ls_missing>.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

  METHOD sample_excel.
    DATA : lt_mime TYPE STANDARD TABLE OF w3mime.
    DATA : ls_key  TYPE wwwdatatab.
    DATA : lv_file TYPE fpfile.
    DATA : lv_sep  TYPE c.

    ls_key-relid = 'MI'.
    ls_key-objid = 'ZEM_EKSTRE_XLS'.

    CALL FUNCTION 'WWWDATA_IMPORT'
      EXPORTING
        key               = ls_key
      TABLES
        mime              = lt_mime
      EXCEPTIONS
        wrong_object_type = 1
        import_error      = 2
        OTHERS            = 3.
    IF sy-subrc <> 0.
      RETURN.
    ENDIF.

    CALL METHOD cl_gui_frontend_services=>get_temp_directory
      CHANGING
        temp_dir             = lv_file
      EXCEPTIONS
        cntl_error           = 1
        error_no_gui         = 2
        not_supported_by_gui = 3
        OTHERS               = 4.
    IF sy-subrc <> 0.
      RETURN.
    ENDIF.

    CALL METHOD cl_gui_cfw=>flush
      EXCEPTIONS
        cntl_system_error = 1
        cntl_error        = 2
        OTHERS            = 3.
    IF sy-subrc <> 0.
      RETURN.
    ENDIF.

    CALL METHOD cl_gui_frontend_services=>get_file_separator
      CHANGING
        file_separator       = lv_sep
      EXCEPTIONS
        cntl_error           = 1
        error_no_gui         = 2
        not_supported_by_gui = 3
        OTHERS               = 4.
    IF sy-subrc <> 0.
      RETURN.
    ENDIF.

    CONCATENATE lv_file lv_sep 'Ekstre.xls' INTO lv_file.

    CALL METHOD cl_gui_frontend_services=>gui_download
      EXPORTING
        filename                = lv_file
        filetype                = 'BIN'
      CHANGING
        data_tab                = lt_mime
      EXCEPTIONS
        file_write_error        = 1
        no_batch                = 2
        gui_refuse_filetransfer = 3
        invalid_type            = 4
        no_authority            = 5
        unknown_error           = 6
        header_not_allowed      = 7
        separator_not_allowed   = 8
        filesize_not_allowed    = 9
        header_too_long         = 10
        dp_error_create         = 11
        dp_error_send           = 12
        dp_error_write          = 13
        unknown_dp_error        = 14
        access_denied           = 15
        dp_out_of_memory        = 16
        disk_full               = 17
        dp_timeout              = 18
        file_not_found          = 19
        dataprovider_exception  = 20
        control_flush_error     = 21
        not_supported_by_gui    = 22
        error_no_gui            = 23
        OTHERS                  = 24.
    IF sy-subrc <> 0.
      RETURN.
    ENDIF.

    CALL METHOD cl_gui_frontend_services=>execute
      EXPORTING
        document               = lv_file
        synchronous            = 'X'
      EXCEPTIONS
        cntl_error             = 1
        error_no_gui           = 2
        bad_parameter          = 3
        file_not_found         = 4
        path_not_found         = 5
        file_extension_unknown = 6
        error_execute_failed   = 7
        synchronous_failed     = 8
        not_supported_by_gui   = 9
        OTHERS                 = 10.

  ENDMETHOD.
ENDCLASS. "lcl_main IMPLEMENTATION
