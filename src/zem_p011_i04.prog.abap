*&---------------------------------------------------------------------*
*&  Include           ZEM_P011_I04
*&---------------------------------------------------------------------*

INITIALIZATION.
  CREATE OBJECT go_main.
  go_main->set_init( ).

AT SELECTION-SCREEN OUTPUT.
  go_main->screen_output( ).

AT SELECTION-SCREEN.
  go_main->at_selection_screen( ).

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_fname .
  go_main->get_file( ).

START-OF-SELECTION.
  go_main->prepare_report( ).

END-OF-SELECTION.
  CALL SCREEN 0100.
