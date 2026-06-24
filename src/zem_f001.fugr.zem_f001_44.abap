function zem_f001_44.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(T_FIELDS) TYPE  TIHTTPNVP
*"  EXPORTING
*"     REFERENCE(E_SUBRC) TYPE  CHAR1
*"----------------------------------------------------------------------

  data:"lt_fields type  tihttpnvp,
       ls_fields type ihttpnvp,
"       lv_seqno  type seqno,
      " lv_formn  type zem_de_001,
"       lv_name   type zem_t014-fname,
"       lv_size   type zem_t014-fleng,
"       lv_type   type zem_t014-ftype,
"       lv_base   type zem_t014-fcont,
       ls_t014   type zem_t014.
"       lv_subrc  type sy-subrc.

  loop at t_fields into ls_fields.

    case  ls_fields-name.
      when 'formn'.
        ls_t014-formn = ls_fields-value.
      when 'seqno'.

          select max( seqno ) from zem_t010 into ls_t014-seqno where formn eq ls_t014-formn.

      when 'name'.
        ls_t014-fname  = ls_fields-value.

      when 'size'.
        ls_t014-fleng = ls_fields-value.

      when 'type'.
        ls_t014-ftype = ls_fields-value.

      when 'base'.
        call function 'SCMS_STRING_TO_XSTRING'
          exporting
            text   = ls_fields-value " variable type string
          importing
            buffer = ls_t014-fcont
          exceptions
            others = 1. " variable type xstring
*        ls_t014-fcont = ls_fields-value.

    endcase.
    clear : ls_fields.
  endloop.



  data:    ld_ev_guid_16  type guid_16.



  try.
      ld_ev_guid_16 = cl_system_uuid=>create_uuid_x16_static( ).
    catch cx_uuid_error.
      clear ld_ev_guid_16.
  endtry.



  select parnr from zem_t015 up to 1 rows into ls_t014-parnr
                         where accno eq sy-uname
                         and   btype eq 'U'
                         order by primary key.
  endselect.
  ls_t014-fguid = ld_ev_guid_16.
  ls_t014-erdat = sy-datum.
  ls_t014-erzet = sy-uzeit.
  ls_t014-place = '3'.

  modify zem_t014 from ls_t014.
  e_subrc = sy-subrc.


endfunction.
