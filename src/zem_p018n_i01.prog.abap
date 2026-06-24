*&---------------------------------------------------------------------*
*&  include           zem_p016n_i01
*&---------------------------------------------------------------------*
type-pools : iconn .

"tables :  kna1, knb1 , bkpf , bseg .

class  : lcl_report definition deferred.



  types: BEGIN OF ty_char1_range,
    sign type c length 1,
    option type c length 2,
    low type c length 1,
    high type c length 1,
END OF ty_char1_range.

types tt_char1_range type STANDARD TABLE OF ty_char1_range WITH EMPTY KEY.


data   : go_report type ref to lcl_report.

data : gr_loevm    type tt_char1_range ,
         gr_bloevm type tt_char1_range ,
         gr_sperr  type tt_char1_range ,
         gr_bsperr type tt_char1_range .
"         gr_budat  for bkpf-budat .

data :gv_dummy_lifnr type lifnr,
      gv_dummy_ktokk type ktokk,
      gv_dummy_akont type akont,
      gv_dummy_umskz type umskz,
      gv_dummy_monat type monat.
