*&---------------------------------------------------------------------*
*&  include           zoct_p001_i04
*&---------------------------------------------------------------------*
*- Events Definitions


initialization.
*-
  create object go_report.
  create object go_check.
  go_report->initialization( ).

at selection-screen output.
*-
  go_report->set_first_status( ).

at selection-screen.
*-
  go_report->at_selection_screen( ).

start-of-selection.
*-
  gv_subrc = go_report->check_fields( ).

  check gv_subrc eq 0 .

  go_report->set_selection_value( ).
  gv_subrc = go_report->get_data( ).

  if gv_subrc eq 0 .
    go_report->progress_indicator( text-m02 ).
    check gv_subrc eq 0 .

    if p_c6 eq 'X'.
      go_report->auto_check( ).
    else.
      go_report->set_data( ).
      go_report->prepare_alv( ).
    endif.
  else .
    message text-m01 type 'S' display like 'E' .
  endif .

end-of-selection.
