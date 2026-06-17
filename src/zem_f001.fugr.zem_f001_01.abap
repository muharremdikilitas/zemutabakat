function zem_f001_01 .
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_ACCDATA) TYPE  ZEM_S006
*"     REFERENCE(I_MDATA) TYPE  ZEM_S007
*"     VALUE(I_NAME) TYPE  CHAR12 OPTIONAL
*"  EXPORTING
*"     REFERENCE(E_SUBRC) TYPE  SY-SUBRC
*"----------------------------------------------------------------------
*
  perform : get_accdata using    i_accdata i_mdata changing e_subrc ,
            create_form using    i_accdata i_mdata ,
            modify_log  using    i_accdata i_mdata i_name,
            set_mail    using    i_accdata i_mdata
                        changing e_subrc.

endfunction.
