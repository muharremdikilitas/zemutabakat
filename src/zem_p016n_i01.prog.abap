*&---------------------------------------------------------------------*
*&  include           zem_p016n_i01
*&---------------------------------------------------------------------*
type-pools : iconn .

class  : lcl_report definition deferred.

data   : go_report type ref to lcl_report.

types: begin of ty_char1_range,
         sign   type c length 1,
         option type c length 2,
         low    type c length 1,
         high   type c length 1,
       end of ty_char1_range,
       tt_char1_range type standard table of ty_char1_range with empty key.

types: begin of ty_salv_layout_key,
         report type syrepid,
         handle type c length 4,
       end of ty_salv_layout_key.

data: gr_loevm       type tt_char1_range,
      gr_bloevm      type tt_char1_range,
      gr_sperr       type tt_char1_range,
      gr_bsperr      type tt_char1_range,
      p_dummy_kunnr  type kunnr,
      p_dummy_ktokd  type ktokd,
      p_dummy_akont  type saknr,
      p_dummy_umskz  type umskz,
      p_dummy_monat  type monat.
