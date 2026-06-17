function zem_f001_19.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_ENAME) TYPE  EMNAM OPTIONAL
*"     VALUE(I_EMAIL) TYPE  AD_SMTPADR OPTIONAL
*"     VALUE(I_TELNO) TYPE  AD_TLNMBR1 OPTIONAL
*"     VALUE(I_FAXNO) TYPE  AD_FXNMBR1 OPTIONAL
*"     VALUE(I_BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(I_SPRAS) TYPE  ZEM_DE_181 OPTIONAL
*"  EXPORTING
*"     REFERENCE(E_SUBRC) TYPE  SY-SUBRC
*"----------------------------------------------------------------------

  update zem_t009 set email = i_email
                      ename = i_ename
                      telno = i_telno
                      faxno = i_faxno
                      SPRAS = i_spras
                where uname eq sy-uname
                  and bukrs eq i_bukrs.

  e_subrc = sy-subrc.

endfunction.
