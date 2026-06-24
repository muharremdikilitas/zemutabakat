function zem_f002_01.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_FORMN) TYPE  ZEM_DE_001 OPTIONAL
*"     VALUE(I_GUID) TYPE  SYSUUID_C OPTIONAL
*"     VALUE(I_PARNR) TYPE  PARNR OPTIONAL
*"     VALUE(I_SEQNO) TYPE  SEQNO OPTIONAL
*"  EXPORTING
*"     VALUE(E_NAVIGATION) TYPE  STRING
*"     VALUE(E_SUBRC) TYPE  SY-SUBRC
*"     VALUE(E_SENDERINFO) TYPE  ZEM_S008
*"     VALUE(E_RECEIVERINFO) TYPE  ZEM_S009
*"     VALUE(E_MINFO) TYPE  ZEM_S010
*"     VALUE(E_SPIMG) TYPE  ZEM_DE_008
*"     VALUE(E_LOGO) TYPE  ZEM_DE_008
*"     VALUE(E_RECDT) TYPE  ZEM_TT018
*"     VALUE(E_RECDT2) TYPE  ZEM_TT018
*"     VALUE(E_RECDT3) TYPE  ZEM_TT018
*"     VALUE(E_RECDT4) TYPE  ZEM_TT018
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
      i_formn = i_formn
      i_guuid = i_guid
      i_parnr = i_parnr
      i_seqno = i_seqno
    importing
      e_subrc = lv_subrc.

  check lv_subrc ne 1.

  select accno bukrs mstat into corresponding fields of ls_info
    from zem_t003 up to 1 rows
    where formn eq i_formn
      and seqno eq i_seqno
      order by primary key.
  endselect.

  if ls_info-mstat eq '1'.
    update zem_t003
       set mstat = '7'
     where formn eq i_formn
       and seqno eq i_seqno.

    update zem_t010
       set statu = '7'
           appdt = sy-datum
           appuz = sy-uzeit
     where formn eq i_formn
       and seqno eq i_seqno
       and parnr eq i_parnr.
  endif.

  move ls_info-bukrs to lv_bukrs.


  call function 'ZEM_F001_07'
    exporting
      i_formn        = i_formn
      i_guuid        = i_guid
      i_parnr        = i_parnr
      i_seqno        = i_seqno
      i_spras        = lv_spras
      i_bukrs        = lv_bukrs
    importing
      e_subrc        = e_subrc
      e_senderinfo   = e_senderinfo
      e_receiverinfo = e_receiverinfo
      e_minfo        = e_minfo
      e_recdt        = e_recdt
      e_recdt2       = e_recdt2
      e_recdt3       = e_recdt3
      e_recdt4       = e_recdt4.


  if e_subrc eq 1 or e_subrc eq 3.
    e_navigation = 'a004.htm?errorhandler=reconciliation' . exit .
  elseif e_subrc eq 4.
    e_navigation = 'a004.htm?errorhandler=oldseqno' . exit .
  endif.


* Kaşe ve İmza
  select BLOGO
SPIMG from zem_t005 into corresponding fields of ls_t005 up to 1 rows where bukrs eq lv_bukrs ORDER BY PRIMARY KEY.
    ENDSELECT.

  move ls_t005-spimg to e_spimg.
  move ls_t005-blogo to e_logo.



endfunction.
