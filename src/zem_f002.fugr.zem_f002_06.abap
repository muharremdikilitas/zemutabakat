function zem_f002_06 .
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(FORMN) TYPE  ZEM_DE_001 OPTIONAL
*"     VALUE(SEQNO) TYPE  SEQNO OPTIONAL
*"     VALUE(PARNR) TYPE  PARNR OPTIONAL
*"  EXPORTING
*"     VALUE(T_ATTACH) TYPE  ZEM_TT024
*"----------------------------------------------------------------------

  select * from zem_t014 into corresponding fields of table t_attach
          where formn eq formn
            and seqno eq seqno
            and parnr eq parnr.

endfunction.
