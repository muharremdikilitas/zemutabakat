function zem_f001_37.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  TABLES
*"      ITABBSD TYPE  ZTY_VATBBSD OPTIONAL
*"      ITABBAD TYPE  ZTY_VATBBAD OPTIONAL
*"      ITABBSH TYPE  ZTY_VATBBSH OPTIONAL
*"      ITABBAH TYPE  ZTY_VATBBAH OPTIONAL
*"----------------------------------------------------------------------
*
  export itabbsd itabbad itabbsh itabbah to memory id '/SAPTR/IF_EX_VAT_B~MODIFY_FORMS' .

endfunction.
