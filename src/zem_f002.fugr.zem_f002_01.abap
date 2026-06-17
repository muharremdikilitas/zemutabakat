function zem_f002_01.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(FORMN) TYPE  ZEM_DE_001 OPTIONAL
*"     VALUE(GUID) TYPE  SYSUUID_C OPTIONAL
*"     VALUE(PARNR) TYPE  PARNR OPTIONAL
*"     VALUE(SEQNO) TYPE  SEQNO OPTIONAL
*"  EXPORTING
*"     VALUE(NAVIGATION) TYPE  STRING
*"     VALUE(SUBRC) TYPE  SY-SUBRC
*"     VALUE(SENDERINFO) TYPE  ZEM_S008
*"     VALUE(RECEIVERINFO) TYPE  ZEM_S009
*"     VALUE(MINFO) TYPE  ZEM_S010
*"     VALUE(SPIMG) TYPE  ZEM_DE_008
*"     VALUE(LOGO) TYPE  ZEM_DE_008
*"     VALUE(RECDT) TYPE  ZEM_TT018
*"     VALUE(RECDT2) TYPE  ZEM_TT018
*"     VALUE(RECDT3) TYPE  ZEM_TT018
*"     VALUE(RECDT4) TYPE  ZEM_TT018
*"----------------------------------------------------------------------

  data: lv_spras type langu value 'T',
        lv_bukrs type bukrs,
        ls_t005  type zem_t005,
        lv_subrc type sy-subrc.

  data : begin of ls_info,
           accno type zem_de_005,
           bukrs type bukrs,
           mstat type zem_de_006,
         end of ls_info.

  call function 'ZEM_F001_23'
    exporting
      i_formn = formn
      i_guuid = guid
      i_parnr = parnr
      i_seqno = seqno
    importing
      e_subrc = lv_subrc.

  check lv_subrc ne 1.

  select accno bukrs mstat into corresponding fields of ls_info
    from zem_t003 up to 1 rows
    where formn eq formn
      and seqno eq seqno
      order by primary key.
  endselect.

  if ls_info-mstat eq '1'.
    update zem_t003
       set mstat = '7'
     where formn eq formn
       and seqno eq seqno.

    update zem_t010
       set statu = '7'
           appdt = sy-datum
           appuz = sy-uzeit
     where formn eq formn
       and seqno eq seqno
       and parnr eq parnr.
  endif.

  move ls_info-bukrs to lv_bukrs.


  call function 'ZEM_F001_07'
    exporting
      i_formn        = formn
      i_guuid        = guid
      i_parnr        = parnr
      i_seqno        = seqno
      i_spras        = lv_spras
      i_bukrs        = lv_bukrs
    importing
      e_subrc        = subrc
      e_senderinfo   = senderinfo
      e_receiverinfo = receiverinfo
      e_minfo        = minfo
      e_recdt        = recdt
      e_recdt2       = recdt2
      e_recdt3       = recdt3
      e_recdt4       = recdt4.


  if subrc eq 1 or subrc eq 3.
    navigation = 'a004.htm?errorhandler=reconciliation' . exit .
  elseif subrc eq 4.
    navigation = 'a004.htm?errorhandler=oldseqno' . exit .
  endif.


* Kaşe ve İmza
  select BLOGO
SPIMG from zem_t005 into corresponding fields of ls_t005 up to 1 rows where bukrs eq lv_bukrs ORDER BY PRIMARY KEY.
    ENDSELECT.

  move ls_t005-spimg to spimg.
  move ls_t005-blogo to logo.



endfunction.
