function zem_f002_04 .
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_FORMN) TYPE  ZEM_DE_001 OPTIONAL
*"     VALUE(I_GUUID) TYPE  SYSUUID_C OPTIONAL
*"     VALUE(I_PARNR) TYPE  PARNR OPTIONAL
*"     VALUE(I_SEQNO) TYPE  SEQNO OPTIONAL
*"  EXPORTING
*"     VALUE(E_ATTACH2) TYPE  ZEM_TT024
*"----------------------------------------------------------------------
*
  select * from zem_t014 into corresponding fields of table e_attach2 "#EC CI_ALL_FIELDS_NEEDED
          where formn eq i_formn
            and seqno eq i_seqno
            and parnr eq i_parnr.  "#EC CI_NOORDER

endfunction.
