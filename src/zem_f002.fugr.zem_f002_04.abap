function zem_f002_04 .
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(FORMN) TYPE  ZEM_DE_001 OPTIONAL
*"     VALUE(GUUID) TYPE  SYSUUID_C OPTIONAL
*"     VALUE(PARNR) TYPE  PARNR OPTIONAL
*"     VALUE(SEQNO) TYPE  SEQNO OPTIONAL
*"  EXPORTING
*"     VALUE(T_ATTACH2) TYPE  ZEM_TT024
*"----------------------------------------------------------------------
*
  select * from zem_t014 into corresponding fields of table t_attach2 "#EC CI_ALL_FIELDS_NEEDED
          where formn eq formn
            and seqno eq seqno
            and parnr eq parnr.

endfunction.
