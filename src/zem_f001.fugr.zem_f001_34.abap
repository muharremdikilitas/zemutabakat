function zem_f001_34.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_FORMN) TYPE  ZEM_DE_001
*"     REFERENCE(I_MSTAT) TYPE  ZEM_DE_023
*"     REFERENCE(I_CRESN) TYPE  CHAR255
*"     REFERENCE(I_DRESN) TYPE  CHAR255
*"     REFERENCE(I_CNETW) TYPE  CHAR20
*"     REFERENCE(I_DCOUN) TYPE  ZEM_DE_025
*"     REFERENCE(I_EMAIL) TYPE  AD_SMTPADR
*"     REFERENCE(I_UNAME) TYPE  UNAME
*"     REFERENCE(T_FIELDS) TYPE  TIHTTPNVP
*"  EXPORTING
*"     REFERENCE(E_SUBRC) TYPE  CHAR1
*"----------------------------------------------------------------------
  data  :lt_fields type  tihttpnvp,
         ls_fields type ihttpnvp.
  data : lv_txt type string.
"  data : lv_txt1 type string.
  data: lv_seqno     type seqno,
        lv_new_seqno type seqno,
        ls_t010      type zem_t010.
        "lv_accno     type zem_de_005.
  data : ls_t003 type zem_t003.
        " ls_t01  type zem_t010.

  "hana deleted begin meozdemir 11.06.2018.
*select single accno from zem_t010 into lv_accno where formn eq i_formn.
  "hana deleted end meozdemir 11.06.2018.

  "hana added begin meozdemir 11.06.2018.
*  select accno into lv_accno from zem_t010 up to 1 rows
*                             where formn eq i_formn
*               order by primary key.
*  endselect.
  "hana added end meozdemir 11.06.2018.


  select max( seqno ) from zem_t010 into lv_seqno where formn eq i_formn.

  lv_new_seqno = lv_seqno + 1.

  call function 'CONVERSION_EXIT_ALPHA_INPUT'
    exporting
      input  = lv_new_seqno
    importing
      output = lv_new_seqno.

*  select * into ls_t008 from zem_t008 up to 1 rows where formn = i_formn "#EC CI_ALL_FIELDS_NEEDED
*                                                    and  seqno = lv_seqno.
*  endselect.
*  data:
*    ld_ev_guid_16  type guid_16,
*    ld_ev_guid_32  type guid_32.
*
*  call function 'GUID_CREATE'
*    importing
*      ev_guid_16 = ld_ev_guid_16
*      ev_guid_32 = ld_ev_guid_32
*    .  "  GUID_CREATE

*  ls_t008-seqno = lv_new_seqno.
*  ls_t008-guuid = ld_ev_guid_32.
*  ls_t008-begda = sy-datum.
*  ls_t008-endda = '99991231'.
  modify zem_t008 from zem_t008.

  select * into ls_t003 from zem_t003 up to 1 rows where formn = i_formn "#EC CI_ALL_FIELDS_NEEDED
                                                    and  seqno = lv_seqno.  "#EC CI_NOORDER
  endselect.
  select * from zem_t010 into ls_t010 up to 1 rows  where formn = i_formn "#EC CI_ALL_FIELDS_NEEDED
                                                    and   seqno = lv_seqno.  "#EC CI_NOORDER
  endselect.

  ls_t003-seqno = lv_new_seqno.
  ls_t003-mstat = i_mstat.

  ls_t003-erdat = sy-datum.
  ls_t003-erzet = sy-uzeit.
  ls_t003-ernam = sy-uname.

  modify zem_t003 from  ls_t003.


  check sy-subrc eq 0.

 lt_fields = t_fields.
sort lt_fields by name.

clear ls_fields.
lv_txt = 'contact'.
condense lv_txt no-gaps.

read table lt_fields into ls_fields
     with key name = lv_txt
     binary search.

if sy-subrc = 0.
  ls_t010-conid = ls_fields-value.
endif.


  ls_t010-statu = i_mstat  .
  ls_t010-netwr = i_cnetw  .
  ls_t010-waers = 'TRY'    .
  ls_t010-reasn = i_dresn  .
  ls_t010-uresn = i_cresn  .
  ls_t010-dcoun = i_dcoun  .
  ls_t010-appdt = sy-datum .
  ls_t010-appuz = sy-uzeit .
  ls_t010-email = i_email  .
  ls_t010-uname = i_uname  .
  ls_t010-seqno = lv_new_seqno  .

  select parnr from zem_t015 up to 1 rows into ls_t010-parnr
                         where accno eq sy-uname
                         and   btype eq 'U'
                         order by primary key.
  endselect.
  modify zem_t010 from ls_t010.

  if sy-subrc eq space.
    move '0' to e_subrc.
  else.
    move '1' to e_subrc.
  endif.




endfunction.
