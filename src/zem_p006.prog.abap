*&**********************************************************************
*&                         Medepia IT Consulting                       *
*&**********************************************************************
*&  Program : ZEM_P006                                                 *
*&  Version : 1.2                      Date  : 24.01.2017              *
*&  T.Code  : ZSENDMAIL                Owner : medepia IT Consulting   *
*&**********************************************************************
*&  Program Description: Write and send email with selected attachment *
*&                        to multiple receivers via multiple selection *
*&**********************************************************************
*&  Program - Changes                                                  *
*&  +-----------------------------------------------------------------+*
*&  | Programmer    | Title / Change                                  |*
*&  +-----------------------------------------------------------------+*
*&  | YORHAN        | NEW   /                                         |*
*&  +-----------------------------------------------------------------+*
************************************************************************

report  zem_p006.

***Datas...

data: gv_line_lv_length       type i value 120,
      go_editor_container  type ref to cl_gui_custom_container,
      go_gv_text_editor       type ref to cl_gui_textedit,
      gv_text              type string.



data :  gv_file          type string,
        gt_mailhex       type solix_tab,
        gr_recipient    type ref to if_recipient_bcs,
        gr_gv_sender       type ref to if_sender_bcs,
        gt_contents     type soli_tab,
        gv_attach_name  type c length 50,
        gv_subject       type c length 50,
        gr_document      type ref to cl_document_bcs,
        gr_send_request      type ref to cl_bcs,
"        gv_filename     type string,
        gv_result        type os_boolean,
        gv_attch           type string,
        gv_attch2          type string,
        gv_attch3          type string,
        gv_subj            type string,
        gv_sender          type string,
        gv_sender_addr     type ad_smtpadr,
        gv_ctrl_flag       like sy-subrc value 0,
        gv_err_msg(100)  type c .


data : begin of gt_recvr occurs 2,

        gv_mail type c length 241,

      end of gt_recvr.



data : gv_counter        type i      value 0 ,
     "  gv_count_gv_text     type string         ,
       gv_comm        like sy-ucomm       .



*data: "gr_send_exc type ref to cx_send_req_bcs,
*
*      gr_addr_exc type ref to cx_address_bcs.


selection-screen begin of screen 101 as subscreen.

selection-screen begin of block b1.

select-options: s_recv for gt_recvr-gv_mail no intervals.

selection-screen end of block b1.

selection-screen end of screen 101.


start-of-selection.

  call screen '100'.

end-of-selection.


**&---------------------------------------------------------------------
*
**&      Module  STATUS_0100  OUTPUT
**&---------------------------------------------------------------------
*
**       gv_text
**----------------------------------------------------------------------
*
module status_0100 output.

  "gv_count_gv_text = '2 Left'.

  set titlebar 'TITLE_0100'.

  set pf-status 'STATUS_0100'.

  if go_gv_text_editor is initial.

    create object go_editor_container
      exporting
        container_name              = 'gv_text_AREA'
      exceptions
        cntl_error                  = 1
        cntl_system_error           = 2
        create_error                = 3
        lifetime_error              = 4
        lifetime_dynpro_dynpro_link = 5.

    check sy-subrc = 0.

    create object go_gv_text_editor
      exporting
        parent                     = go_editor_container
        wordwrap_mode              = cl_gui_textedit=>wordwrap_at_fixed_position
        wordwrap_position          = gv_line_lv_length
        wordwrap_to_linebreak_mode = cl_gui_textedit=>true.


***Hide toolbar and status bar...

    call method go_gv_text_editor->set_toolbar_mode
      exporting
        toolbar_mode = cl_gui_textedit=>false.


    call method go_gv_text_editor->set_statusbar_mode
      exporting
        statusbar_mode = cl_gui_textedit=>false.

  endif.



  if gv_comm eq 'gv_attch'.

    loop at screen.

      if screen-name eq 'gv_attch2' and gv_counter ge 1.

        screen-input = 1.
        screen-invisible = 0.

        "gv_count_gv_text = '1 Left'.



      elseif screen-name eq 'gv_attch3' and gv_counter ge 2.

        screen-input = 1.
        screen-invisible = 0.

        "gv_count_gv_text = 'Not Left'.


      endif.

      modify screen.

    endloop.

  endif.

endmodule.                 " STATUS_0100  OUTPUT


*&---------------------------------------------------------------------*
*&      Module  F4_gv_attch  INPUT
*&---------------------------------------------------------------------*
*       gv_text
*----------------------------------------------------------------------*
module f4_gv_attch input.

***Use f4 help to get the path of the selected file...

  call function 'WS_FILENAME_GET'
    importing
      filename         = gv_attch
    exceptions
      inv_winsys       = 1
      no_batch         = 2
      selection_cancel = 3
      selection_error  = 4
      others           = 5.


endmodule.                  "f4_gv_attch INPUT


*&---------------------------------------------------------------------*
*&      Module  F4_gv_attch2  INPUT
*&---------------------------------------------------------------------*
*       gv_text
*----------------------------------------------------------------------*
module f4_gv_attch2 input.

***Use f4 help to get the path of the selected file...

  call function 'WS_FILENAME_GET'
    importing
      filename         = gv_attch2
    exceptions
      inv_winsys       = 1
      no_batch         = 2
      selection_cancel = 3
      selection_error  = 4
      others           = 5.

endmodule.                  "f4_gv_attch2 INPUT


*&---------------------------------------------------------------------*
*&      Module  F4_gv_attch3  INPUT
*&---------------------------------------------------------------------*
*       gv_text
*----------------------------------------------------------------------*
module f4_gv_attch3 input.

***Use f4 help to get the path of the selected file...

  call function 'WS_FILENAME_GET'
    importing
      filename         = gv_attch3
    exceptions
      inv_winsys       = 1
      no_batch         = 2
      selection_cancel = 3
      selection_error  = 4
      others           = 5.

endmodule.                  "f4_gv_attch3 INPUT


*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       gv_text
*----------------------------------------------------------------------*
module user_command_0100 input.

  gv_subject = gv_subj.

  case sy-ucomm.

    when 'EXIT'.

      leave program.

    when 'SENDMAIL'.

***Get the gv_text from the gv_text area to use it in body of the mail...
      call method go_gv_text_editor->get_textstream
*       EXPORTING
*         ONLY_WHEN_MODIFIED     = CL_GUI_gv_textEDIT=>TRUE

      importing
        text                   = gv_text
*         IS_MODIFIED            =

      exceptions
        error_cntl_call_method = 1
        not_supported_by_gui   = 2
        others                 = 3.

      if sy-subrc <> 0.

        message id sy-msgid type sy-msgty number sy-msgno
        with sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.

      endif.



      call method cl_gui_cfw=>flush
        exceptions
          cntl_system_error = 1
          cntl_error        = 2
          others            = 3.

      check sy-subrc = 0.


      perform : create_doc.


      if gv_attch is not initial.

        perform get_file using gv_attch.


        if gv_ctrl_flag eq 0. "Check if the attachment file uploaded successfully...

          perform add_gv_attch_to_doc using gv_attch.

        else.

          gv_err_msg = 'Attachment could not be added to the mail!!! '.

          concatenate gv_err_msg 'Check the attachment and try again'
          into gv_err_msg.

          message gv_err_msg type 'I' display like 'W'.


        endif.


      endif.


      if gv_attch2 is not initial.

        perform get_file using gv_attch2.

        if gv_ctrl_flag eq 0.

          perform add_gv_attch_to_doc using gv_attch2.

        else.

          gv_err_msg = '2nd attachment could not be added to the mail!!!'.

          concatenate gv_err_msg 'Check the attachment and try again'
          into gv_err_msg.

          message gv_err_msg type 'I' display like 'W'.


        endif.

      endif.

      if gv_attch3 is not initial.

        perform get_file using gv_attch3.

        if gv_ctrl_flag eq 0.

          perform add_gv_attch_to_doc using gv_attch3.

        else.

          gv_err_msg = '3rd Attachment could not be added to the mail!!!'.

          concatenate gv_err_msg 'Check the attachment and try again'
          into gv_err_msg.

          message gv_err_msg type 'I' display like 'W'.


        endif.

      endif.


      if gv_ctrl_flag eq 0.

        if s_recv is not initial.

          if gv_sender is not initial.
****Get the recevivers from the select option field to internal table...
            loop at s_recv.

              gt_recvr-gv_mail = s_recv-low.

              append gt_recvr.

            endloop.


            perform send_mail.

          else.

            refresh gt_contents[].

            gv_err_msg = 'Please write an e-mail address'.

            concatenate gv_err_msg  ' to gv_sender field !!!'
            into gv_err_msg.

            message gv_err_msg type 'I' display like 'W'.

          endif.

        else.

          refresh gt_contents[].

          gv_err_msg = 'Please write at least one e-mail address'.

          concatenate gv_err_msg  ' to receiver field !!!'
          into gv_err_msg.

          message gv_err_msg type 'I' display like 'W'.

        endif.

      endif.


    when 'gv_attch'.

      gv_counter = gv_counter + 1.

      gv_comm = sy-ucomm.


    when others.

      "do nothing...

  endcase.

endmodule.                    "user_command_0100 INPUT

***

form create_doc.
try.

***Convert gv_text to soli_tab for the body of the mail...
  call function 'SO_STRING_TO_TAB'
    exporting
      content_str = gv_text
    tables
      content_tab = gt_contents.



***Create the document with contents...
  create object gr_document.

  gr_document   = cl_document_bcs=>create_document(
  i_type       = 'TXT'
  i_subject    = gv_subject
  i_length     = '10000'
  i_language   = sy-langu
  i_importance = '1'
  i_text       = gt_contents ).

  catch cx_root into data(lv_data).
    message lv_data->GET_text( ) type 'S' DISPLAY LIKE 'E'.
    ENDTRY.

endform.                              "form create_doc

***

form get_file using i_gv_attch type string.

  move i_gv_attch to gv_file.

***Upload the file in binary format...
  call function 'GUI_UPLOAD'
    exporting
      filename                = gv_file
      filetype                = 'BIN'
    tables
      data_tab                = gt_mailhex
    exceptions
      file_open_error         = 1
      file_read_error         = 2
      no_batch                = 3
      gui_refuse_filetransfer = 4
      invalid_type            = 5
      no_authority            = 6
      unknown_error           = 7
      bad_data_format         = 8
      header_not_allowed      = 9
      separator_not_allowed   = 10
      header_too_long         = 11
      unknown_dp_error        = 12
      access_denied           = 13
      dp_out_of_memory        = 14
      disk_full               = 15
      dp_timeout              = 16
      others                  = 17.


  gv_ctrl_flag = sy-subrc.


  if sy-subrc <> 0.

    refresh gt_contents[]. "If attachment file cannot be uploaded then refresh the mail gv_text

    message id sy-msgid type 'I'  number sy-msgno
    with sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 display like 'W'.

  endif.

endform.                              "form get_file

***

form add_gv_attch_to_doc using i_gv_attch type string.


  perform split_file_name using    i_gv_attch
                          changing gv_attach_name.

  try.
***Attach the file in binary format so it can be used any format of file
  "as attachment...
  call method gr_document->add_attachment
    exporting
      i_attachment_type    = 'BIN'
      i_attachment_subject = gv_attach_name
      i_att_content_hex    = gt_mailhex.

    catch cx_root into data(lv_data).
      message lv_data->GET_text( ) type 'S' DISPLAY LIKE 'E'.
      ENDTRY.


endform.                             "form add_gv_attch_to_doc

***

form split_file_name using    i_full_name type string
                     changing c_file_name type c.


  data :  lv_index  type i,
          lv_length type i,
          lv_tmp_i  type i,
          lv_char   type c,
          lv_tmp_fl type string.


  lv_length = strlen( i_full_name ).

  lv_index = lv_length - 1.


  while lv_index >= 0 and lv_char ne '\'.

    lv_char = i_full_name+lv_index(1).

    if lv_char ne '\'.

      add -1 to lv_index.

    endif.

  endwhile.


  lv_tmp_i = lv_length - lv_index.


  if lv_tmp_i > 50.

    lv_index = lv_length - 50.

  endif.


  add 1 to lv_index.


  while lv_index < lv_length.

    concatenate lv_tmp_fl i_full_name+lv_index(1) into lv_tmp_fl.

    add 1 to lv_index.

  endwhile.

  c_file_name = lv_tmp_fl.

endform.                          "form split_file_name

***

form send_mail.

  data: lv_answr(1) type c.


***Get confirmation from the user to send mail without a gv_subject...
  if gv_subj is initial.

    call function 'POPUP_TO_CONFIRM'        "#EC ARGCHECKED
      exporting
        titlebar              = 'Send Without gv_subject'
      text_question         = 'Are you sure for sending mail without gv_subject?'
       text_button_1         = 'YES'
        text_button_2         = 'NO'
        display_cancel_button = 'X'
      importing
        answer                = lv_answr.

  endif.

  if lv_answr eq '1' or gv_subj is not initial.


  try.
***Create persistent object to set the document in the mail...
    gr_send_request = cl_bcs=>create_persistent( ).

    call method gr_send_request->set_document( gr_document ).

*    call method gr_send_request->set_send_immediately( ABAP_TRUE ).

    sort gt_recvr.

    delete adjacent duplicates from gt_recvr.

    catch CX_SEND_REQ_BCS.
      return.

    catch cx_address_bcs.
      RETURN.
      ENDTRY.


    loop at gt_recvr.

      try.

          gr_recipient  = cl_cam_address_bcs=>create_internet_address(
          gt_recvr-gv_mail ).


***Add receiver to send request...

          call method gr_send_request->add_recipient
            exporting
              i_recipient  = gr_recipient
              i_express    = 'X'
              i_blind_copy = 'X'.

      catch cx_root into data(lo_error).
                  MESSAGE lo_error->GET_TEXT( ) type 'E'.

      endtry.

    endloop.

    move gv_sender to gv_sender_addr.
    try.
***Set gv_sender of the document...
    gr_gv_sender = cl_cam_address_bcs=>create_internet_address(
          gv_sender_addr ).

    call method gr_send_request->set_sender
      exporting
        i_sender = gr_gv_sender.

***Send the mail...
    call method gr_send_request->send(
    exporting
      i_with_error_screen = 'X'

      receiving
      result              = gv_result ).

       catch cx_root into data(lv_data) .
              message lv_data->GET_text( ) type 'S' DISPLAY LIKE 'E'.
              endtry.



    if gv_result = 'X'.

      commit work.

***Push mail out from SAP outbox...
      submit rsconn01 with mode = 'INT' and return.

      message 'Mail has been sent' type 'S'.


    else.

      rollback work.
      message 'Mail could not sent' type 'W'.

    endif.

    refresh gt_contents[].


  else.

    refresh gt_contents[].

  endif.

endform.                            "form send_mail.
