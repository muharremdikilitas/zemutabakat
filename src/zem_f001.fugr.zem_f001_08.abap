function zem_f001_08.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_FORMN) TYPE  ZEM_DE_001
*"     REFERENCE(I_GUUID) TYPE  SYSUUID_C
*"     REFERENCE(I_PARNR) TYPE  PARNR
*"     REFERENCE(I_STATU) TYPE  ZEM_DE_023
*"     REFERENCE(I_NETWR) TYPE  CHAR20
*"     REFERENCE(I_REASN) TYPE  CHAR255
*"     REFERENCE(I_SEQNO) TYPE  SEQNO
*"     REFERENCE(I_DCOUN) TYPE  ZEM_DE_025
*"     REFERENCE(I_WAERS) TYPE  WAERS
*"     REFERENCE(I_IPADR) TYPE  IPADDRESS
*"     VALUE(I_RPLYN) TYPE  ZEM_T010-RPLYN OPTIONAL
*"     VALUE(I_DENETIM) TYPE  CHAR1 OPTIONAL
*"     VALUE(T_FIELDS) TYPE  TIHTTPNVP OPTIONAL
*"  EXPORTING
*"     REFERENCE(E_SUBRC) TYPE  SY-SUBRC
*"----------------------------------------------------------------------
****
****  perform control_form using    i_formn i_guuid i_parnr i_seqno
****                       changing e_subrc .
****
****  check e_subrc ne 1 .
****
****
****
****  perform set_status  using    i_formn i_parnr i_statu i_netwr i_waers i_reasn i_seqno i_dcoun i_ipadr i_rplyn i_denetim t_fields
****                      changing e_subrc.



  clear : zem_t003 , zem_t008 , zem_t010 , e_subrc .

  select * from zem_t008 up to 1 rows where guuid eq i_guuid "#EC CI_ALL_FIELDS_NEEDED
                                        and formn eq i_formn
                                        and seqno eq i_seqno
                                        and begda le sy-datum
                                        and endda ge sy-datum order by primary key.
  endselect.


  if zem_t008 is not initial.


    gv_gsber = zem_t008-gsber .
    select max( seqno ) into gv_seqno from zem_t003 where formn eq i_formn.

    select mstat from zem_t003 into CORRESPONDING FIELDS OF zem_t003 up to 1 rows where formn eq i_formn
                                        and   seqno eq i_seqno.  "#EC CI_NOORDER
    endselect.

    select parnr from zem_t010 into CORRESPONDING FIELDS OF zem_t010  up to 1 rows  where formn eq i_formn
                                          and  seqno eq i_seqno
                                          and  parnr eq i_parnr
                                          and  gsber eq zem_t008-gsber order by primary key.
    endselect.

  endif.



  if zem_t008 is initial .           " Guid Control ve tarih kontrolu
    e_subrc = 1 .
  endif.

  if zem_t010-parnr is initial . " İlgili Kişi Uyuşmuyor ..
    e_subrc = 3 .
  endif.

  if i_seqno ne gv_seqno.
    e_subrc = 4 .

  endif.

  if zem_t003-mstat ne '1' and zem_t003-mstat ne 7.      " Statü
    e_subrc = 2 .
  endif .


  check e_subrc eq 0.


  perform set_status  using i_formn
                                    i_parnr
                                    i_statu
                                    i_netwr
                                    i_waers
                                    i_reasn
                                    i_seqno
                                    i_dcoun
                                    i_ipadr
                                    i_rplyn
                                    i_denetim
                                    t_fields
                           changing e_subrc.

endfunction.
