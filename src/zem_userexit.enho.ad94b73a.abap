"Name: \PR:ZEM_P000\FO:USER_EXIT_ACCOUNT_NAME\SE:BEGIN\EI
ENHANCEMENT 0 ZEM_USEREXIT.
*
  data lv_gpart type gpart_kk .
  data lv_dest type zem_t005-rdest .
  data : begin of ls_info ,
           gpart  type  gpart_kk ,
           name1  type  text80,
           stcd1  type  text60,
           stcd2  type  stcd2  ,
         end of ls_info .

  if iv_type eq 'A' or ( cv_aname is initial and iv_type eq 'D' ) .
    select single httph from zem_t004 into lv_dest .
    lv_gpart = iv_accno .
    call function 'ZFI_FG_EMUTABAKAT_02' destination lv_dest
      exporting
        i_gpart = lv_gpart
      importing
        e_info =  ls_info .
     move :  ls_info-name1 to cv_aname .
  endif .

ENDENHANCEMENT.
