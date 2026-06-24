*&---------------------------------------------------------------------*
*&  include           zem_p016n_i02
*&---------------------------------------------------------------------*
*-
selection-screen begin of block blk1 with frame title text-001.

parameters      : p_bukrs type bukrs obligatory.
select-options  : s_lifnr for  gv_dummy_lifnr .
select-options  : s_ktokk for  gv_dummy_ktokk no intervals  .
parameters      : p_datum type bldat obligatory .
select-options  : s_akont for  gv_dummy_akont .
selection-screen skip  .
parameters      : p_umskz as checkbox .
select-options  : s_umskz for  gv_dummy_umskz .
selection-screen skip  .
parameters      : p_custb as checkbox .
selection-screen end of block blk1.

selection-screen begin of block blk2 with frame title text-002.

selection-screen begin of line.
parameters p_loevm  type c as checkbox.
selection-screen comment 3(25)  for field p_loevm.
selection-screen position 35.
parameters p_bloevm type c as checkbox.
selection-screen comment 48(30)  for field p_bloevm.
selection-screen end of line.

selection-screen begin of line.
parameters p_sperr  type c as checkbox.
selection-screen comment 3(25)  for field p_sperr.
selection-screen position 35.
parameters p_bsperr type c as checkbox.
selection-screen comment 48(30)  for field p_bsperr.
selection-screen end of line.

selection-screen begin of line.
parameters p_nsend  type c as checkbox.
selection-screen comment 3(25)  for field p_nsend.
selection-screen position 35.
parameters p_odk type c as checkbox.
selection-screen comment 48(30)  for field p_odk.
selection-screen end of line.

selection-screen begin of line.

parameters p_mail type c as checkbox.
selection-screen comment 3(30)  for field p_mail.
selection-screen position 35.
parameters p_sent type c as checkbox.
selection-screen comment 48(30)  for field p_sent.
selection-screen end of line.

selection-screen end of block blk2.

selection-screen begin of block blk3 with frame title text-003.

select-options s_monat for gv_dummy_monat .

selection-screen skip  .

parameters : p_yearc as checkbox .

selection-screen skip  .

selection-screen begin of line.
parameters : p_perio radiobutton group rad1 .
selection-screen comment 3(23) for field p_perio.
selection-screen comment 30(79) text-i01.
selection-screen end of line.

selection-screen begin of line.
parameters p_zerob radiobutton group rad1.
selection-screen comment 3(23) for field p_zerob.
selection-screen comment 30(70) text-i02.
selection-screen end of line.

selection-screen begin of line.
parameters p_allpr radiobutton group rad1.
selection-screen comment 3(23) for field p_allpr.
selection-screen comment 30(71) text-i03.
selection-screen end of line.
selection-screen skip  .

parameters : p_auto type c as checkbox .

selection-screen end of block blk3.
