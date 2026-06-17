"Name: \PR:ZEM_P000\FO:USER_EXIT_ZREPORT_DATA\SE:BEGIN\EI
ENHANCEMENT 0 ZEM_USEREXIT.
*
*
  ranges lr_bldat for bkpf-bldat .
  ranges lr_budat for bkpf-budat .
  ranges gr_bukrs for bkpf-bukrs .
  ranges lr_gjahr for bkpf-gjahr .
  ranges lr_mwskz for bseg-mwskz .
  ranges lr_ktokk for lfa1-ktokk .
  ranges lr_blart for bkpf-blart .
  ranges lr_ktosl for zem_t019-ktosl .
*
  data itabbsd  type /saptr/ty_vatbbsd with header line .
  data itabbad  type /saptr/ty_vatbbad with header line .
  data itabbsh  type /saptr/ty_vatbbsh with header line .
  data itabbah  type /saptr/ty_vatbbah with header line .
*
  data lv_id type char10 .
  data gv_firstdayofmonth type sy-datum .
  data gv_lastdayofmonth  type sy-datum .
  data zem_t004 type zem_t004 .

* Company Code ..
  gr_bukrs-sign   = 'I' .
  gr_bukrs-option = 'EQ' .
  gr_bukrs-low    = p_bukrs .

  append gr_bukrs .

* Fiscal Year ..
  lr_gjahr-sign = 'I' .
  lr_gjahr-option = 'EQ' .
  lr_gjahr-low = p_gjahr .

  append lr_gjahr .

* Period ..
  concatenate p_gjahr p_perio '01' into gv_firstdayofmonth.

  call function 'RP_LAST_DAY_OF_MONTHS'
    exporting
      day_in            = gv_firstdayofmonth
    importing
      last_day_of_month = gv_lastdayofmonth
    exceptions
      day_in_no_date    = 1
      others            = 2.

  lr_bldat-sign   = 'I' .
  lr_bldat-option = 'BT' .
  lr_bldat-low    = gv_firstdayofmonth .
  lr_bldat-high   = gv_lastdayofmonth .

  append lr_bldat .

*
  select * from : zem_t016 into table gt_t016 where bukrs eq p_bukrs ,
                  zem_t019 into table gt_t019 where bukrs eq p_bukrs .

* Transaction Type ..
  lr_ktosl-sign   = 'I'  .
  lr_ktosl-option = 'EQ' .

  loop at gt_t019 .
    lr_ktosl-low = gt_t019-ktosl .
    append lr_ktosl .
  endloop .

* Tax indicator
  lr_mwskz-sign   = 'I'  .
  lr_mwskz-option = 'EQ' .

  loop at gt_t016 .
    lr_mwskz-low = gt_t016-mwskz .
    append lr_mwskz .
  endloop .

* document type
  lr_blart-sign = 'E' .
  lr_blart-option = 'EQ' .
  lr_blart-low = 'IZ' . append lr_blart .
  lr_blart-low = 'FH' . append lr_blart .

* account group
  lr_ktokk-sign = 'E' .
  lr_ktokk-option = 'EQ' .
  lr_ktokk-low = 'ICRA' . append lr_ktokk .
  lr_ktokk-low = 'PERS' . append lr_ktokk .
  lr_ktokk-low = 'BELD' . append lr_ktokk .

  lv_id = 'ZEM_P001' .
  export lv_id to memory id 'ZEM_P001' .

  select single * from zem_t004 into zem_t004 .

* Submit Z B Report ..
  submit zbfi_rp_kdv_raporu with s_bukrs  in gr_bukrs
                            with s_gjahr  in lr_gjahr
                            with s_belnr  in t_belnr
                            with p_mnbvol eq zem_t004-netwr
                            with s_bldat  in lr_bldat
                            with s_budat  in lr_budat
                            with s_blart  in lr_blart
                            with s_ktokk  in lr_ktokk
                            with s_lifnr  in t_lifnr
                            with s_kunnr  in t_kunnr
                            with s_ktosl  in lr_ktosl
                            with s_mwskz  in lr_mwskz
                            with p_inptx  eq 'X'
                            with p_outtx  eq space
                            and return .

ENDENHANCEMENT.
