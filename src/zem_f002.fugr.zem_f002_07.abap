function zem_f002_07 .
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  EXPORTING
*"     VALUE(T_ATTACH) TYPE  ZEM_TT024
*"----------------------------------------------------------------------

  select * from zem_t014 into corresponding fields of table t_attach.

endfunction.
