FUNCTION ZEM_F001_22.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_NAME1) TYPE  NAME1
*"     REFERENCE(I_NAMEV) TYPE  NAMEV
*"     REFERENCE(I_KUNNR) TYPE  KUNNR
*"     REFERENCE(I_LIFNR) TYPE  LIFNR
*"     REFERENCE(I_EMAIL) TYPE  AD_SMTPADR
*"     REFERENCE(I_TELNO) TYPE  AD_TLNMBR
*"     REFERENCE(I_TLEXT) TYPE  AD_TLXTNS
*"----------------------------------------------------------------------

"DATA: ls_sender TYPE bapi_sender.
DATA: ls_kna1 TYPE I_Customer.
DATA: lh_kunnr TYPE kunnr.
DATA: lt_knvk TYPE STANDARD TABLE OF fknvk.
DATA: ls_knvk TYPE fknvk.
"DATA: ls_new_contactid TYPE bapicontact_01-contact.
DATA: ls_ls_new_contactid_create TYPE bapi4003_1-objkey_p.
DATA: lt_bapiad3vl TYPE STANDARD TABLE OF bapiad3vl.
DATA: ls_bapiad3vl TYPE bapiad3vl.
DATA: lt_bapiadsmtp TYPE STANDARD TABLE OF bapiadsmtp.
DATA: ls_bapiadsmtp TYPE bapiadsmtp.
DATA: lt_bapiadtel TYPE STANDARD TABLE OF bapiadtel.
DATA: ls_bapiadtel TYPE bapiadtel.

DATA: lv_objid_cust LIKE bapi4002_1-objkey.
"DATA: ls_return TYPE bapiret2.
"DATA: lt_return TYPE STANDARD TABLE OF bapiret2.
"DATA: ls_commit_return TYPE bapiret2.
"DATA: lv_addr_no TYPE bapi4003_1-addr_no.
"DATA: lv_pers_no TYPE bapi4003_1-pers_no.

lh_kunnr = '1041050'.             "example customer code
CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
  EXPORTING
    input  = lh_kunnr
  IMPORTING
    output = lh_kunnr.

SELECT SINGLE *
  FROM I_Customer
  WHERE Customer = @lh_kunnr
  INTO CORRESPONDING FIELDS OF @ls_kna1.

ls_knvk-kunnr = lh_kunnr.
ls_knvk-name1 = 'oguzhan'.         "lastname
ls_knvk-namev = 'celikkaya'.        "firstname
ls_knvk-ernam = sy-uname.
ls_knvk-erdat = sy-datum.
APPEND ls_knvk TO lt_knvk.


CALL FUNCTION 'SD_CUSTOMER_MAINTAIN_ALL'
  EXPORTING
    i_kna1                     = ls_kna1
    i_maintain_address_by_kna1 = ' '
    pi_postflag                = 'X'
  TABLES
    t_xknvk                    = lt_knvk
  EXCEPTIONS
    client_error               = 1
    kna1_incomplete            = 2
    knb1_incomplete            = 3
    knb5_incomplete            = 4
    knvv_incomplete            = 5
    kunnr_not_unique           = 6
    sales_area_not_unique      = 7
    sales_area_not_valid       = 8
    insert_update_conflict     = 9
    number_assignment_error    = 10
    number_not_in_range        = 11
    number_range_not_extern    = 12
    number_range_not_intern    = 13
    account_group_not_valid    = 14
    parnr_invalid              = 15
    bank_address_invalid       = 16
    tax_data_not_valid         = 17
    no_authority               = 18
    company_code_not_unique    = 19
    dunning_data_not_valid     = 20
    knb1_reference_invalid     = 21
    cam_error                  = 22
    OTHERS                     = 23.


READ TABLE lt_knvk INDEX 1 INTO ls_knvk.
ls_ls_new_contactid_create = ls_knvk-parnr.
lv_objid_cust = lh_kunnr.

*common data
*lastname en firstname must be the same as passed to KNVK!
ls_bapiad3vl-lastname = 'Furkan'.       "lastname
ls_bapiad3vl-firstname = 'KELICI'.     "firstname
ls_bapiad3vl-pers_group = 'BP'.
ls_bapiad3vl-room_no_p = 'roomnumber'.
APPEND ls_bapiad3vl TO lt_bapiad3vl.

* email
ls_bapiadsmtp-e_mail = 'oguzhancelikkaya@borusan.com'.       "email
APPEND ls_bapiadsmtp TO lt_bapiadsmtp.

* telephone nr
ls_bapiadtel-telephone = '245 96 99'.        "telephone
ls_bapiadtel-extension = '0212'.       "telephone
APPEND ls_bapiadtel TO lt_bapiadtel.

CALL FUNCTION 'BAPI_ADDRCONTPART_SAVEREPLICA'
  EXPORTING
    obj_type_p       = 'BUS1006001'
    obj_id_p         = ls_ls_new_contactid_create
    obj_type_c       = 'KNA1'
    obj_id_c         = lv_objid_cust
    context          = '0005'
    iv_check_address = 'X'
*    importingreturn  = ls_return
*    address_number   = lv_addr_no
*    person_number    = lv_pers_no
  TABLES
    bapiad3vl        = lt_bapiad3vl
    bapiadtel        = lt_bapiadtel
    bapiadsmtp       = lt_bapiadsmtp
  EXCEPTIONS
    OTHERS           = 1.
CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
  EXPORTING
    wait   = 'X'
  EXCEPTIONS
    OTHERS = 1.

ENDFUNCTION.
