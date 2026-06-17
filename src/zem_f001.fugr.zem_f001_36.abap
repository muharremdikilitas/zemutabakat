function zem_f001_36.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  EXPORTING
*"     REFERENCE(SUBRC) TYPE  SY-SUBRC
*"----------------------------------------------------------------------

  data lv_id type char10 . "#EC NEEDED
  import lv_id from memory id 'ZEM_P001' .

  subrc = sy-subrc .

endfunction.
