function zem_f001_47_2.
***"----------------------------------------------------------------------
***"*"Local Interface:
***"  IMPORTING
***"     VALUE(IS_HEADER) TYPE  ZEM_S048_2 OPTIONAL
***"     VALUE(IT_PDF) TYPE  ZEM_TT048_2 OPTIONAL
***"----------------------------------------------------------------------
**  data: fm_name      type rs38l_fnam.
**
**  data: lt_lines    type table of tline,
**        lt_otf      like table of itcoo,
**        lt_doctab   like table of docs,
**        lv_bin_size type i.
**
**  data: ls_output_options     type ssfcompop,
**        ls_control_parameters type ssfctrlop,
**        ls_output             type ssfcrescl,
**        l_devtype             type rspoptype.
**
**  if is_header is initial.
**    is_header-s1  = 'Belge başlığı metni'.
**    is_header-s2  = 'Belge numarası'.
**    is_header-s3  = 'Belge türü'.
**    is_header-s4  = 'Müşteri'.
**    is_header-s5  = 'Belge tarihi'.
**    is_header-s6  = 'Net vade tarihi'.
**    is_header-s7  = 'Belge PB cinsinden tutar'.
**    is_header-s8  = 'Belge para birimi'.
**    is_header-s9  = 'UP cinsinden tutar'.
**    is_header-s10 = 'Ulusal para birimi'.
**  endif.
**
**  if it_pdf is initial.
**    select *
**      from zegs_table_01
**      into corresponding fields of table it_pdf.
**  endif.
**
**  call function 'SSF_FUNCTION_MODULE_NAME'
**    exporting
**      formname           = 'ZEM_SF_001'
**    importing
**      fm_name            = fm_name
**    exceptions
**      no_form            = 1
**      no_function_module = 2
**      others             = 3.
**
**  if sy-subrc eq 0.
**    try.
**        call function 'SSF_GET_DEVICE_TYPE'
**          exporting
**            i_language             = 'E'
**          importing
**            e_devtype              = l_devtype
**          exceptions
**            no_language            = 1
**            language_not_installed = 2
**            no_devtype_found       = 3
**            system_error           = 4
**            others                 = 5.
**
**        ls_output_options-tdprinter = l_devtype.
**        ls_control_parameters-langu = 'E'.
**        ls_control_parameters-no_dialog = 'X'.
**        ls_control_parameters-getotf = 'X'.
**
**        call function fm_name
**          exporting
**            control_parameters = ls_control_parameters
**            output_options     = ls_output_options
**            user_settings      = space
**            is_header          = is_header
**            it_pdf             = it_pdf
**            iv_s7              = '17.950,92'
**            iv_s8              = 'USD'
**            iv_s9              = '139.410,43'
**            iv_s10             = 'TRY'
**          importing
**            job_output_info    = ls_output
**          exceptions
**            formatting_error   = 1
**            internal_error     = 2
**            send_error         = 3
**            user_canceled      = 4
**            others             = 5.
**
**        lt_otf = ls_output-otfdata.
**
**        if lt_otf is not initial.
**          call function 'CONVERT_OTF_2_PDF'
**            importing
**              bin_filesize           = lv_bin_size
**            tables
**              otf                    = lt_otf
**              doctab_archive         = lt_doctab
**              lines                  = lt_lines
**            exceptions
**              err_conv_not_possible  = 1
**              err_otf_mc_noendmarker = 2
**              others                 = 3.
**        endif.
**
**      catch cx_root.
**    endtry.
**  endif.
  return.
endfunction.
