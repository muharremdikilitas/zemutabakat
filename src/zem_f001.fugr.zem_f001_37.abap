function zem_f001_37.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  TABLES
*"      ITABBSD TYPE  /SAPTR/TY_VATBBSD OPTIONAL
*"      ITABBAD TYPE  /SAPTR/TY_VATBBAD OPTIONAL
*"      ITABBSH TYPE  /SAPTR/TY_VATBBSH OPTIONAL
*"      ITABBAH TYPE  /SAPTR/TY_VATBBAH OPTIONAL
*"----------------------------------------------------------------------
*
  export itabbsd itabbad itabbsh itabbah to memory id '/SAPTR/IF_EX_VAT_B~MODIFY_FORMS' .

endfunction.
