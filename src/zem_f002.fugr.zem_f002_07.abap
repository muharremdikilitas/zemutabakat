function zem_f002_07 .
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  EXPORTING
*"     VALUE(T_ATTACH) TYPE  ZEM_TT024
*"----------------------------------------------------------------------

 select *
  from zem_t014
  where fguid is not initial
  order by primary key
  into corresponding fields of table @t_attach. "#EC CI_ALL_FIELDS_NEEDED

endfunction.
