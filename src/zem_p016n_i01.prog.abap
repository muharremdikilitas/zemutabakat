*&---------------------------------------------------------------------*
*&  include           zem_p016n_i01
*&---------------------------------------------------------------------*
type-pools : iconn .

tables : kna1 , knb1 , bkpf , bseg .

class  : lcl_report definition deferred.

data   : go_report type ref to lcl_report.

ranges : gr_loevm  for kna1-loevm ,
         gr_bloevm for kna1-loevm ,
         gr_sperr  for kna1-sperr ,
         gr_bsperr for kna1-sperr .
"         gr_budat  for bkpf-budat .
