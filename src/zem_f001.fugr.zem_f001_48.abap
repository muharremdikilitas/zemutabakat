function zem_f001_48.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_TXT) TYPE  STRING OPTIONAL
*"  EXPORTING
*"     REFERENCE(E_TXT) TYPE  STRING
*"----------------------------------------------------------------------


  data lv_txt type string.
  lv_txt = i_txt.
  replace all occurrences of '#'                                          in lv_txt  with space.
  replace all occurrences of '"'                                          in lv_txt  with space.
  replace all occurrences of ''''                                         in lv_txt  with space.
  replace all occurrences of regex cl_abap_char_utilities=>cr_lf          in lv_txt  with space.
  replace all occurrences of regex cl_abap_char_utilities=>horizontal_tab in lv_txt  with space.
  replace all occurrences of regex cl_abap_char_utilities=>newline        in lv_txt  with space.
  replace all occurrences of regex cl_abap_char_utilities=>backspace      in lv_txt  with space.
  e_txt = lv_txt.




endfunction.
