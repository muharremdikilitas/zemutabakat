*&---------------------------------------------------------------------*
*&  include           zem_p016n_i01
*&---------------------------------------------------------------------*
type-pools : iconn .

tables : lfa1 , lfb1 , bkpf , bseg .

class  : lcl_report definition deferred.

data   : go_report type ref to lcl_report.

ranges : gr_loevm  for lfa1-loevm ,
         gr_bloevm for lfa1-loevm ,
         gr_sperr  for lfa1-sperr ,
         gr_bsperr for lfa1-sperr .
"         gr_budat  for bkpf-budat .
