function zem_f001_46.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_DATE) TYPE  SYDATS DEFAULT SY-DATUM
*"     VALUE(I_GPART) TYPE  ZEM_TT038 OPTIONAL
*"     VALUE(I_TCVKN) TYPE  ZEM_TT037 OPTIONAL
*"     VALUE(I_HVORG) TYPE  ZEM_TT039 OPTIONAL
*"     VALUE(I_TVORG) TYPE  ZEM_TT040 OPTIONAL
*"     VALUE(I_AUGST) TYPE  FLAG OPTIONAL
*"     VALUE(I_TYPE) TYPE  CHAR2 OPTIONAL
*"     VALUE(I_SIRKOD) TYPE  BUKRS OPTIONAL
*"  EXPORTING
*"     REFERENCE(LI_ITEMS)
*"  CHANGING
*"     REFERENCE(TT_KACC) TYPE  ZEM_TT017 OPTIONAL
*"     REFERENCE(LT_ITEMS) TYPE  ZEM_TT042 OPTIONAL
*"----------------------------------------------------------------------

*
*  perform user_exit_subscriber_items(zem_p000) using    i_date    i_gpart   i_tcvkn   "#EC PF_NUM_ARG
*                                                        i_hvorg   i_tvorg   i_augst
*                                                        i_type    i_sirkod
*                                               changing tt_kacc   lt_items.
*
*
return.
endfunction.
