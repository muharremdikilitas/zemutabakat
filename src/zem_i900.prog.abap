*&---------------------------------------------------------------------*
*&  include           zem_i900
*&---------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*&      form  user_exit_find_account
**&---------------------------------------------------------------------*
*form user_exit_find_account  tables  if_bseg  structure gt_bseg
*                                     if_kstcd structure gt_kstcd
*                                     if_lstcd structure gt_lstcd
*                            using    if_bkpf like gt_bkpf
*                            changing if_t050 type zem_t050 .
*
*endform.                    " user_exit_find_account

*&---------------------------------------------------------------------*
*&      form  user_exit_before_update
*&---------------------------------------------------------------------*
*form user_exit_before_update  changing if_t050  type zem_t050.
*
*endform.                    " user_exit_before_update

*&---------------------------------------------------------------------*
*&      form  user_exit_account_name
*&---------------------------------------------------------------------*
form user_exit_account_name using iv_type
                            iv_accno
                             changing cv_aname .

  data lv_str type string .

  if iv_type is not INITIAL or iv_accno is NOT INITIAL.
    endif.

  lv_str = cv_aname .
  call function 'ZEM_F001_48'
    exporting
      i_txt = lv_str
    importing
      e_txt = lv_str.

  cv_aname = lv_str .

endform.                    " user_exit_before_update

*&---------------------------------------------------------------------*
*&      form  user_exit_determine_blart
*&---------------------------------------------------------------------*
*form user_exit_determine_blart  changing if_t050  type zem_t050.
*
*endform.                    " user_exit_determine_blart

*&---------------------------------------------------------------------*
*&      form  user_exit_update_vend_data
**&---------------------------------------------------------------------*
*form user_exit_update_vend_data "tables "t_items  type zem_tt020
*                                     " t_kdacc  type zem_tt017.
*"                                       t_toplam type zem_tt032
*.
*endform.                    " user_exit_update_vend_data

*&---------------------------------------------------------------------*
*&      form  user_exit_update_cust_data
*&---------------------------------------------------------------------*
*form user_exit_update_cust_data
*
*                                using if_bukrs  .
*
*
*endform .                   " user_exit_update_cust_data
*&---------------------------------------------------------------------*
*&      form  user_exit_zreport_data
*&---------------------------------------------------------------------*
*& Submit Z BA/BS Report ..
*&
*&---------------------------------------------------------------------*
*form user_exit_zreport_data tables s_belnr  s_kunnr  s_lifnr
*                            using  if_bukrs if_gjahr if_perio .
*
*endform.                    " user_exit_zreport_data

*&---------------------------------------------------------------------*
*&      form  user_exit_vendor_extre_data
*&---------------------------------------------------------------------*
*form user_exit_vendor_extre_data
*                                  using
*
*                                           if_odk.
*endform.                    " user_exit_vendor_extre_data

*&---------------------------------------------------------------------*
*&      form  user_exit_customer_extre_data
*&---------------------------------------------------------------------*
*form user_exit_customer_extre_data  .
*
*endform.                    " user_exit_customer_extre_data

*&---------------------------------------------------------------------*
*&      form  user_exit_transfer_balance
*&---------------------------------------------------------------------*

*
*form user_exit_transfer_balance
*                               " using  if_bukrs
*"                                       if_accno
*                                     " if_subitem.
*                                       "if_waers.
*"                                       if_odk
*"                                       if_datum
*"                                       if_koart
*"                                       if_otpos.
*.
*endform.                    " user_exit_transfer_balance

*&---------------------------------------------------------------------*
*&      form  user_exit_saptr_data_change
*&---------------------------------------------------------------------*
*form user_exit_saptr_data_change tables
*                                 if_itabbsd type /saptr/ty_vatbbsd
*                                 if_itabbad type /saptr/ty_vatbbad .
*
*endform .

*&---------------------------------------------------------------------*
*&      form  user_exit_additional_data
*&---------------------------------------------------------------------*
*form user_exit_additional_data "tables "t"_data structure zem_s001
*                              " using  if_kunnr .
*.
*
*endform . " user_exit_additional_data

*&---------------------------------------------------------------------*
*&      form  user_exit_change_vendor_items
*&---------------------------------------------------------------------*
*form user_exit_change_vendor_items .
*endform . " user_exit_change_vendor_items

*&---------------------------------------------------------------------*
*&      form  user_exit_change_customer_items
*&---------------------------------------------------------------------*
*form user_exit_change_cust_items tables t_items STRUCTURE bapi3007_2." structure bapi3007_2.
*
*endform . " user_exit_change_cust_items

*&---------------------------------------------------------------------*
*&      form  user_exit_subscriber_items
*&---------------------------------------------------------------------*
*form user_exit_subscriber_items  "using  "iv_key_date type sydats
*"                                        it_gpart    type zem_tt038
*"                                        it_tcvkn    type zem_tt037
*"                                        it_hvorg    type zem_tt039
*"                                        it_tvorg    type zem_tt040
*"                                        iv_augst    type flag
*"                                        iv_type     type char2
*"                                        iv_sirkod   type bukrs
*
*
*
*                                   .
*RETURN.
*endform . " user_exit_subscriber_items

*&---------------------------------------------------------------------*
*& form user_exit_approve_screen
*&---------------------------------------------------------------------*
*form user_exit_approve_screen  .
*
*endform. " user_exit_approve_screen
