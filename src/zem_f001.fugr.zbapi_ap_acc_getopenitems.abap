function zbapi_ap_acc_getopenitems.
*"----------------------------------------------------------------------
**"*"Local Interface:
**"  IMPORTING
**"     VALUE(COMPANYCODE) LIKE  BAPI3008_1-COMP_CODE
**"     VALUE(VENDOR) LIKE  BAPI3008_1-VENDOR OPTIONAL
**"     VALUE(KEYDATE) LIKE  BAPI3008-KEY_DATE
**"     VALUE(NOTEDITEMS) LIKE  BAPI3008-NTDITMS_RQ DEFAULT SPACE
**"     VALUE(STCD2) LIKE  c length 11 OPTIONAL
**"  EXPORTING
**"     VALUE(RETURN) LIKE  BAPIRETURN STRUCTURE  BAPIRETURN
**"  TABLES
**"      LINEITEMS STRUCTURE  BAPI3008_2
**"----------------------------------------------------------------------
**-
*  data lt_lfa1 type table of lfa1 with header line .
*  data lineitems_tmp type table of bapi3008_2 .
*
*  select * from lfa1 into table lt_lfa1 where stcd2 eq stcd2 .  "#EC CI_ALL_FIELDS_NEEDED
*
**-
*  loop at lt_lfa1 .
*    call function 'BAPI_AP_ACC_GETOPENITEMS'
*      exporting
*        companycode = companycode
*        vendor      = lt_lfa1-lifnr
*        keydate     = keydate
*        noteditems  = noteditems
*      importing
*        return      = return
*      tables
*        lineitems   = lineitems_tmp.
*
*    append lines of lineitems_tmp to lineitems .
*  endloop .
  RETURN.

endfunction.
