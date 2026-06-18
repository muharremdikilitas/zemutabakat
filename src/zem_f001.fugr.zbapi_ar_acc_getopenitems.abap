function zbapi_ar_acc_getopenitems.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(COMPANYCODE) LIKE  BAPI3007_1-COMP_CODE
*"     VALUE(CUSTOMER) LIKE  BAPI3007_1-CUSTOMER OPTIONAL
*"     VALUE(KEYDATE) LIKE  BAPI3007-KEY_DATE
*"     VALUE(NOTEDITEMS) LIKE  BAPI3007-NTDITMS_RQ DEFAULT SPACE
*"     VALUE(SECINDEX) LIKE  BAPI3007-SINDEX_RQ DEFAULT SPACE
*"     VALUE(STCD2) LIKE  c length 11 OPTIONAL
*"  EXPORTING
*"     VALUE(RETURN) LIKE  BAPIRETURN STRUCTURE  BAPIRETURN
*"  TABLES
*"      LINEITEMS STRUCTURE  BAPI3007_2
*"----------------------------------------------------------------------
*-
  types: BEGIN OF tt_kna1_sel,
    kunnr type kunnr,
    END OF tt_kna1_sel.
  data lt_kna1 type table of tt_kna1_sel .
  data ls_kna1 type tt_kna1_sel.
  data lineitems_tmp type table of bapi3007_2 .

  select customer as kunnr
    from i_customer
    where taxnumber2 eq @stcd2
    into table @lt_kna1.

*-
  loop at lt_kna1 into ls_kna1  .
    call function 'BAPI_AR_ACC_GETOPENITEMS'
      exporting
        companycode = companycode
        customer    = ls_kna1-kunnr
        keydate     = keydate
        noteditems  = noteditems
      importing
        return      = return
      tables
        lineitems   = lineitems_tmp.

    append lines of lineitems_tmp to lineitems .
  endloop .

endfunction.
