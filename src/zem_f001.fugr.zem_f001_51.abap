function zem_f001_51.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(T_FIELDS) TYPE  TIHTTPNVP OPTIONAL
*"  EXPORTING
*"     VALUE(E_SUBRC) TYPE  CHAR1
*"     VALUE(I_GUID) TYPE  GUID_32
*"----------------------------------------------------------------------



  data : "lt_fields   type tihttpnvp,
         ls_fields   type ihttpnvp,
"         lv_seqno    type seqno,
"         lv_formn    type zem_de_001,
         lv_name     type string,
"         lv_size     type zem_t014-fleng,
"         lv_type     type zem_t014-ftype,
"         lv_base     type zem_t014-fcont,
         ls_t003     type zem_t003,
         ls_t014     type zem_t014,
"         ls_t026     type zem_t026,
         ls_t026_01  type zem_t026_01,
         lt_split    type standard table of string,
         ls_split    type string,
         lv_attachcount type i.
"         lv_subrc    type sy-subrc.

  data : lv_excel1(8),
         lv_pdf(7),
         lv_dosya_excel1(8),
         lv_dosya_pdf(7).

  lv_pdf    = 'JVBERi0'.
  lv_excel1 = 'UEsDBBQA'.

  clear:ls_t014.
  loop at t_fields into ls_fields.

    case  ls_fields-name.
      when 'name'.

        ls_t014-fname  = ls_fields-value.
        lv_name = ls_t014-fname.
        condense lv_name no-gaps.
        split lv_name at '.' into table lt_split.

      when 'type'.
        ls_t014-ftype = ls_fields-value.
      when 'formn'.
        ls_t014-formn = ls_fields-value.
      when 'seqno'.
        select max( seqno ) from zem_t010 into ls_t014-seqno where formn eq ls_t014-formn.
    endcase.

  endloop.

  if lt_split is initial.

  else.

    data lv_uzanti type string.
    loop at lt_split into ls_split.  "#EC CI_NESTED
      lv_uzanti = ls_split.
    endloop.
    translate lv_uzanti to lower case.
    if   lv_uzanti eq 'pdf'
      or lv_uzanti eq 'csv'
      or lv_uzanti eq 'csv'
      or lv_uzanti eq 'xlsx'.

      select bukrs mtype from  zem_t003 into (ls_t003-bukrs ,ls_t003-mtype   ) where formn eq ls_t014-formn.  "#EC CI_NOORDER
      endselect.

      translate  ls_t014-ftype  to upper case.
      select single @abap_true into @data(lv_t026_exists) from zem_t026 where bukrs = @ls_t003-bukrs and ftype = @ls_t014-ftype .
    endif.

    if lv_t026_exists = abap_true.

      select single limit from zem_t026_01 into ls_t026_01-limit where bukrs = ls_t003-bukrs.

      if ls_t026_01-limit is initial.
        ls_t026_01-limit = '4'.
      endif.

      select count( * ) from zem_t014 into lv_attachcount where  formn eq ls_t014-formn
                                                          and seqno eq ls_t014-seqno.

      if ls_t026_01-limit > lv_attachcount.

        select bukrs mtype from  zem_t003 into (ls_t003-bukrs ,ls_t003-mtype   ) where formn eq ls_t014-formn.  "#EC CI_NOORDER
        endselect.

        clear : ls_fields.
        loop at t_fields into ls_fields.  "#EC CI_NESTED
          case  ls_fields-name.
            when 'name'.
              ls_t014-fname  = ls_fields-value.
            when 'size'.
              ls_t014-fleng = ls_fields-value.
            when 'parnr'.
              ls_t014-parnr = ls_fields-value.
            when 'type'.
              ls_t014-ftype = ls_fields-value.
            when 'base'.

              data : lv_base64       type string,
                     lv_base64_first type string,
                     lv_base64_sec   type string.

              lv_base64 = ls_fields-value.

              split lv_base64 at '=' into: lv_base64_first lv_base64_sec..

              do.
                replace space with '+' into lv_base64_first.
                if sy-subrc ne 0.
                  exit.
                endif.
              enddo.

              lv_dosya_excel1 = lv_base64_first(8).
              lv_dosya_pdf    = lv_base64_first(7).

              call function 'ZEM_F001_33'
                changing
                  c_utf8 = lv_base64_first.

              condense lv_base64_first no-gaps.

              call function 'SCMS_STRING_TO_XSTRING'
                exporting
                  text   = lv_base64_first " variable type string
                importing
                  buffer = ls_t014-fcont. " variable type xstring
          endcase.

          clear : ls_fields.

        endloop.

        if lv_dosya_excel1 = lv_excel1 or lv_dosya_pdf = lv_pdf.

          data: ld_ev_guid_32 type guid_32.

          try.
              ld_ev_guid_32 = cl_system_uuid=>create_uuid_c32_static( ).
            catch cx_uuid_error.
              clear ld_ev_guid_32.
          endtry.

          commit work and wait.


          ls_t014-fguid = ld_ev_guid_32.
          ls_t014-erdat = sy-datum.
          ls_t014-erzet = sy-uzeit.
          ls_t014-place = '3'.

          modify zem_t014 from ls_t014.

          e_subrc = ''.
          if sy-subrc = 0 .
            e_subrc = 'S'.
          endif.

          i_guid = ld_ev_guid_