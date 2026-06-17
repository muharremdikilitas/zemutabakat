*&---------------------------------------------------------------------*
*&  Include           ZEM_P011_I05
*&---------------------------------------------------------------------*

*&SPWIZARD: OUTPUT MODULE FOR TS 'EKSTRE_TAB'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: SETS ACTIVE TAB
MODULE ekstre_tab_active_tab_set OUTPUT.
  ekstre_tab-activetab = g_ekstre_tab-pressed_tab.
  CASE g_ekstre_tab-pressed_tab.
    WHEN c_ekstre_tab-tab1.
      g_ekstre_tab-subscreen = '0101'.
    WHEN c_ekstre_tab-tab2.
      g_ekstre_tab-subscreen = '0102'.
    WHEN c_ekstre_tab-tab3.
      g_ekstre_tab-subscreen = '0103'.
    WHEN c_ekstre_tab-tab4.
      g_ekstre_tab-subscreen = '0104'.
    WHEN OTHERS.
*&SPWIZARD:      DO NOTHING
  ENDCASE.
ENDMODULE.

*&SPWIZARD: INPUT MODULE FOR TS 'EKSTRE_TAB'. DO NOT CHANGE THIS LINE!
*&SPWIZARD: GETS ACTIVE TAB
MODULE ekstre_tab_active_tab_get INPUT.
  ok_code = sy-ucomm.
  CASE ok_code.
    WHEN c_ekstre_tab-tab1.
      g_ekstre_tab-pressed_tab = c_ekstre_tab-tab1.
    WHEN c_ekstre_tab-tab2.
      g_ekstre_tab-pressed_tab = c_ekstre_tab-tab2.
    WHEN c_ekstre_tab-tab3.
      g_ekstre_tab-pressed_tab = c_ekstre_tab-tab3.
    WHEN c_ekstre_tab-tab4.
      g_ekstre_tab-pressed_tab = c_ekstre_tab-tab4.
    WHEN OTHERS.
*&SPWIZARD:      DO NOTHING
  ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_0100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_0100 INPUT.
  CASE sy-ucomm.
    WHEN 'BACK' OR 'EXIT' OR 'CANCEL'.
      LEAVE TO SCREEN 0.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  STATUS_0100  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0100 OUTPUT.
  DATA : lo_output TYPE REF TO lcl_display.

  SET PF-STATUS 'GUI'.

  lo_output = lcl_display=>factory( 'HEADER' ).
  lo_output->process_output( ).
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  STATUS_0101  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0101 OUTPUT.
  lo_output = lcl_display=>factory( c_ekstre_tab-tab1 ).
  lo_output->process_output( ).
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  STATUS_0102  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0102 OUTPUT.
  lo_output = lcl_display=>factory( c_ekstre_tab-tab2 ).
  lo_output->process_output( ).
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  status_0103  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0103 OUTPUT.
  lo_output = lcl_display=>factory( c_ekstre_tab-tab3 ).
  lo_output->process_output( ).
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  status_0104  OUTPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE status_0104 OUTPUT.
  lo_output = lcl_display=>factory( c_ekstre_tab-tab4 ).
  lo_output->process_output( ).
ENDMODULE.
