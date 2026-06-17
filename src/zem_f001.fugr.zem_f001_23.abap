function zem_f001_23.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_FORMN) TYPE  ZEM_DE_001 OPTIONAL
*"     VALUE(I_GUUID) TYPE  SYSUUID_C OPTIONAL
*"     VALUE(I_PARNR) TYPE  PARNR OPTIONAL
*"     VALUE(I_SEQNO) TYPE  SEQNO OPTIONAL
*"  EXPORTING
*"     VALUE(E_SUBRC) TYPE  SY-SUBRC
*"----------------------------------------------------------------------

  perform control_form using    i_formn i_guuid i_parnr i_seqno
                       changing e_subrc .



endfunction.
