function zem_f001_57.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_START) TYPE  INT1 OPTIONAL
*"     VALUE(I_END) TYPE  INT1 OPTIONAL
*"  CHANGING
*"     REFERENCE(TEXT) TYPE  CHAR100
*"----------------------------------------------------------------------

  data: lv_ofst1 type i.
  lv_ofst1 = 0.

  do.

    if lv_ofst1 = i_end.
      exit.
    endif.
    if lv_ofst1 >= i_start.
      text+lv_ofst1(1) = '*'.
    endif.
    lv_ofst1 = lv_ofst1 + 1.

  enddo.

endfunction.
