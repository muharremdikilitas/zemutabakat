function zem_f001_42.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_FORMN) TYPE  ZEM_DE_001
*"     REFERENCE(I_STATU) TYPE  ZEM_DE_023
*"     REFERENCE(I_REASN) TYPE  CHAR255
*"     REFERENCE(I_SEQNO) TYPE  SEQNO
*"  CHANGING
*"     REFERENCE(E_SUBRC) TYPE  SY-SUBRC
*"----------------------------------------------------------------------

  "data  : "ls_t010 type zem_t010.
  clear : zem_t003 , zem_t008 , zem_t010 , e_subrc .

  data : ls_t003 type zem_t003,
         lt_t003 type standard table of zem_t003,
         lv_parnr3 type zem_t010,
         lv_parnr4 type zem_t010.
"  data : lv_new_seqno type seqno.
*  frm control

  select * from zem_t008 up to 1 rows "#EC CI_ALL_FIELDS_NEEDED
                         where   formn eq i_formn
                           and   seqno eq i_seqno
*                           and   begda le sy-datum
*                           and   endda ge sy-datum
                           order by primary key.
  endselect.

  select mstat from zem_t003 into CORRESPONDING FIELDS OF zem_t003 up to 1 rows
                         where formn eq i_formn
                         and   seqno eq i_seqno
                         and   gsber eq zem_t008-gsber
                         order by primary key.
  endselect.

  select parnr from zem_t010 into lv_parnr3 up to 1 rows "#EC CI_ALL_FIELDS_NEEDED
                         where formn eq i_formn
                         and   seqno eq i_seqno
                         and   gsber eq zem_t008-gsber
                         order by primary key.
  endselect.

  select max( seqno ) into gv_seqno from zem_t003 where formn eq i_formn.

  if zem_t008 is initial .
    e_subrc = 1 .
  elseif zem_t010-parnr is initial .
    e_subrc = 3 .
  elseif i_seqno ne gv_seqno.
    e_subrc = 4 .
  elseif zem_t003-mstat ne '1'.
    e_subrc = 2 .
  endif .

*form save

  check e_subrc ne 1 .

  data: lv_mstat type zem_de_006.

  lv_mstat = i_statu.

  select * from zem_t003 into table lt_t003  where   formn = i_formn "#EC CI_ALL_FIELDS_NEEDED
                                              and    seqno = i_seqno.  "#EC CI_NOORDER

  check sy-subrc eq 0.
*  lv_new_seqno = i_seqno.
*
*  call function 'CONVERSION_EXIT_ALPHA_INPUT'
*    exporting
*      input  = lv_new_seqno
*    importing
*      output = lv_new_seqno.

  loop at lt_t003 into ls_t003.  "#EC CI_NESTED
    ls_t003-mstat = lv_mstat.
    ls_t003-seqno = '999'.
*    ls_t003-seqno = lv_new_seqno.
    ls_t003-erdat = sy-datum.
    ls_t003-ernam = sy-uname.
    ls_t003-erzet = sy-uzeit.
    modify zem_t003 from ls_t003.
  endloop.
  select * from zem_t010 up to 1 rows "#EC CI_ALL_FIELDS_NEEDED
                         where formn eq i_formn
                         and   seqno eq i_seqno
                         order by primary key.
  endselect.

  clear zem_t010-email .

  zem_t010-parnr = sy-uname .
  zem_t010-statu = '6' .
  zem_t010-appdt = sy-datum .
  zem_t010-appuz = sy-uzeit .
  zem_t010-reasn = i_reasn .
  zem_t010-seqno = '999' .
  select parnr from zem_t015 up to 1 rows into zem_t010-parnr
                         where accno eq sy-uname
                         and   btype eq 'U'
                         order by primary key.
  endselect.

  modify zem_t010 from zem_t010 .

  if sy-subrc eq 0. e_subrc = sy-subrc. endif.

  lv_parnr4 = lv_parnr3.
   lv_parnr3 = lv_parnr4.


endfunction.
