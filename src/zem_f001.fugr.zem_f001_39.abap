FUNCTION ZEM_F001_39.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_ACCNO) TYPE  KUNNR
*"  EXPORTING
*"     REFERENCE(E_ACCNO) TYPE  KUNNR
*"----------------------------------------------------------------------
  data: begin of lt_znot occurs 0,
        len type int4,
        str type char255,
        end of lt_znot.

  data: lv_note      type string.

  move i_accno to lv_note.

  clear e_accno.

  call function 'SWA_STRING_SPLIT'
    exporting
      input_string                       = lv_note
      max_component_length               = 1
    tables
      string_components                  = lt_znot.

   loop at lt_znot.
     translate lt_znot-str TO UPPER CASE.
     concatenate e_accno lt_znot-str into e_accno.
   endloop.

ENDFUNCTION.
