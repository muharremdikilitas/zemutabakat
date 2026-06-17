function zem_f001_15.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_GJAHR) TYPE  GJAHR
*"     REFERENCE(I_MTYPE) TYPE  ZEM_DE_002
*"     REFERENCE(I_BUKRS) TYPE  BUKRS
*"     REFERENCE(I_SUSER) TYPE  UNAME
*"     REFERENCE(I_GTYPE) TYPE  ZEM_DE_106
*"     REFERENCE(I_GMTYP) TYPE  ZEM_DE_107
*"  EXPORTING
*"     REFERENCE(E_PRFD) TYPE  STRING
*"----------------------------------------------------------------------

  if i_gtype = 1.
    perform get_performance_data using i_gjahr i_mtype i_bukrs i_suser
                               changing e_prfd.
  elseif i_gtype = 2.
    perform get_numeric_performance_data using i_gjahr i_mtype i_bukrs i_suser i_gmtyp
                              changing e_prfd.

  endif.




endfunction.
