function zem_f002_06 .
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_FORMN) TYPE  ZEM_DE_001 OPTIONAL
*"     VALUE(I_SEQNO) TYPE  SEQNO OPTIONAL
*"     VALUE(I_PARNR) TYPE  PARNR OPTIONAL
*"  EXPORTING
*"     VALUE(E_ATTACH) TYPE  ZEM_TT024
*"----------------------------------------------------------------------

  select * from zem_t014 into corresponding fields of table e_attach
          where formn eq i_formn
            and seqno eq i_seqno
            and parnr eq i_parnr.  "#EC CI_NOORDER

endfunction.
