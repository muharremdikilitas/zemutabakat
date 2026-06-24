function zem_f001_43.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(T_FIELDS) TYPE  TIHTTPNVP
*"  EXPORTING
*"     REFERENCE(E_SUBRC) TYPE  CHAR1
*"----------------------------------------------------------------------
  data  :lt_fields     type  tihttpnvp,
         ls_fields     type ihttpnvp,
         lv_seqno      type seqno,
         ls_t010       type zem_t010,
         lv_count      type i value 0,
         lv_name(6)    type c value 'data[',
         ls_t003       type zem_t003,
"         ls_t008       type zem_t008,
         lv_subrc      type sy-subrc,
         lv_netbk      type char1,
         lv_formn       type zem_de_001,
      "   lv_mstat       type zem_de_023,
        " lv_cresn       type char255,
      "   lv_dresn       type char255,
"         lv_cnetw       type char20,
"         lv_dcoun       type zem_de_025,
"         lv_email       type ad_smtpadr,
         "lv_uname       type uname,
         ls_t039       type zem_t039,
         lv_webtr      type webtr,
         lv_webtr_txt  type char20,
"         lo_seqno       type zem_t003-seqno,
         lv_new_seqno  type zem_t003-seqno.
         "lv_conct       type zem_de_111.
"         ld_ev_guid_16 type guid_16,
"         ld_ev_guid_22 type guid_22.
"         ld_ev_guid_32 type guid_32.

  loop at t_fields into ls_fields.

    case  ls_fields-name.
      when 'formn'.
        lv_formn = ls_fields-value.
      when 'statu'.
      "  lv_mstat = ls_fields-value.
      when 'dreasn'.
      "  lv_dresn = ls_fields-value.
      when 'creasn'.
        "lv_cresn = ls_fields-value.
      when 'uname'.
      "  lv_uname = ls_fields-value.
      when 'contact'.
        "lv_conct = ls_fields-value.
    endcase.

  endloop.

  select max( seqno ) from zem_t003 into lv_seqno where formn eq lv_formn.


  lv_new_seqno = lv_seqno + 1.
  call function 'CONVERSION_EXIT_ALPHA_INPUT'
    exporting
      input  = lv_new_seqno
    importing
      output = lv_new_seqno.



  select single @abap_true into @data(lv_t008_exists) from zem_t008 where formn = @lv_formn
                                                                       and  seqno = @lv_seqno.
  select * into ls_t003 from zem_t003 up to 1 rows where formn = lv_formn "#EC CI_ALL_FIELDS_NEEDED
                                                  and  seqno = lv_seqno.  "#EC CI_NOORDER
  endselect.
  select * from zem_t010 into ls_t010 up to 1 rows  where formn = lv_formn "#EC CI_ALL_FIELDS_NEEDED
                                                    and   seqno = lv_seqno.  "#EC CI_NOORDER
  endselect.



  select  zfrmt into ls_t039-zfrmt from zem_t039  up to 1 rows where bukrs = zem_t003-bukrs
                                                         and mtype = zem_t003-mtype
                                                        order by PRIMARY KEY.
    ENDSELECT.



****  call function 'GUID_CREATE'
****    importing
****      ev_guid_16 = ld_ev_guid_16
****      ev_guid_22 = ld_ev_guid_22
****      ev_guid_32 = ld_ev_guid_32.
****
****  ls_t008-formn = lv_formn.
****  ls_t008-seqno = lv_new_seqno.
****  ls_t008-guuid = ld_ev_guid_32.
****  ls_t008-begda = sy-datum.
****  ls_t008-endda = '99991231'.
****  modify zem_t008 from zem_t008.



  lt_fields = t_fields.
  sort lt_fields by name.

  do.


    clear: ls_fields.

    data : lv_txt  type string,
           lv_txt1 type string.


    lv_txt1 = lv_count.
    concatenate lv_name lv_txt1 '][shtxt]' into lv_txt.
    condense  lv_txt no-gaps.
    read table lt_fields into ls_fields with key name = lv_txt binary search.
    if ls_fields is not initial.

*- ilk gönderen ezilmesin diye ..
***      ls_t003-erzet = sy-uzeit.
***      ls_t003-erdat = sy-datum.
***      ls_t003-ernam = sy-uname.
      ls_t003-seqno = lv_new_seqno.

      clear : ls_fields.
      concatenate lv_name lv_txt1 '][waers]' into lv_txt.
      condense  lv_txt no-gaps.
      read table lt_fields into ls_fields with key name = lv_txt binary search.
      ls_t003-waers = ls_fields-value.

      clear : ls_fields.
      lv_txt =  'statu' .
      condense  lv_txt no-gaps.
      read table lt_fields into ls_fields with key name = lv_txt binary search.

      ls_t003-mstat = ls_fields-value.


      clear : ls_fields.
      concatenate lv_name lv_txt1 '][netwr2]' into lv_txt.
      condense  lv_txt no-gaps.
      read table lt_fields into ls_fields with key name = lv_txt binary search.

      ls_t003-netwr = ls_fields-value.

      clear:lv_webtr,lv_webtr_txt.
      lv_webtr_txt = ls_t003-netwr.
      call function 'ZEM_F001_49'
        exporting
          i_webtr_txt = lv_webtr_txt
          i_frmt      = ls_t039-zfrmt
        importing
          e_webtr     = lv_webtr.

      ls_t003-netwr = lv_webtr.






      clear : ls_fields.
      concatenate lv_name lv_txt1 '][netwr]' into lv_txt.
      condense  lv_txt no-gaps.
      read table lt_fields into ls_fields with key name = lv_txt binary search.

      ls_t003-netwr2 = ls_fields-value.
      clear:lv_webtr,lv_webtr_txt.
      lv_webtr_txt = ls_t003-netwr2.
      call function 'ZEM_F001_49'
        exporting
          i_webtr_txt = lv_webtr_txt
          i_frmt      = ls_t039-zfrmt
        importing
          e_webtr     = lv_webtr.

      ls_t003-netwr2 = lv_webtr.


      clear : ls_fields.
      concatenate lv_name lv_txt1 '][nettr2]' into lv_txt.
      condense  lv_txt no-gaps.
      read table lt_fields into ls_fields with key name = lv_txt binary search.

      ls_t003-nettr = ls_fields-value.
      clear:lv_webtr,lv_webtr_txt.
      lv_webtr_txt = ls_t003-nettr.
      call function 'ZEM_F001_49'
        exporting
          i_webtr_txt = lv_webtr_txt
          i_frmt      = ls_t039-zfrmt
        importing
          e_webtr     = lv_webtr.

      ls_t003-nettr = lv_webtr.






      clear : ls_fields.
      concatenate lv_name lv_txt1 '][nettr]' into lv_txt.
      condense  lv_txt no-gaps.
      read table lt_fields into ls_fields with key name = lv_txt binary search.

      ls_t003-nettr2 = ls_fields-value.
      clear:lv_webtr,lv_webtr_txt.
      lv_webtr_txt = ls_t003-nettr2.
      call function 'ZEM_F001_49'
        exporting
          i_webtr_txt = lv_webtr_txt
          i_frmt      = ls_t039-zfrmt
        importing
          e_webtr     = lv_webtr.

      ls_t003-nettr2 = lv_webtr.






      clear:lv_netbk.
      clear : ls_fields.
      concatenate lv_name lv_txt1 '][netbk]' into lv_txt.
      condense  lv_txt no-gaps.
      read table lt_fields into ls_fields with key name = lv_txt binary search.
      lv_netbk = ls_fields-value.



      if  lv_netbk = 'X' .

        clear : ls_fields.
        concatenate lv_name lv_txt1 '][ctype]' into lv_txt.
        condense  lv_txt no-gaps.
        read table lt_fields into ls_fields with key name = lv_txt binary search.
        ls_t003-ctype = ls_fields-value.


        clear : ls_fields.
        concatenate lv_name lv_txt1 '][odktp]' into lv_txt.
        condense  lv_txt no-gaps.
        read table lt_fields into ls_fields with key name = lv_txt binary search.
        ls_t003-odktp = ls_fields-value.

        clear : ls_fields.
        concatenate lv_name lv_txt1 '][seqtr]' into lv_txt.
        condense  lv_txt no-gaps.
        read table lt_fields into ls_fields with key name = lv_txt binary search.
        ls_t003-seqtr = ls_fields-value.


        clear : ls_fields.
        concatenate lv_name lv_txt1 '][seqen]' into lv_txt.
        condense  lv_txt no-gaps.
        read table lt_fields into ls_fields with key name = lv_txt binary search.
        ls_t003-seqen = ls_fields-value.

      endif.


      if  ls_t003 is not initial.
        modify zem_t003 from ls_t003.
        lv_subrc = sy-subrc.
      endif.

      lv_count = lv_count + 1 .
    else.
      exit.
    endif.

  enddo.


  check lv_subrc eq 0.

  clear : ls_fields.
  lv_txt = 'contact'.
  condense  lv_txt no-gaps.
  read table lt_fields into ls_fields with key name = lv_txt binary search.
  ls_t010-conid = ls_fields-value.
  ls_t010-seqno = lv_new_seqno.
  clear : ls_fields.
  lv_txt =  'statu' .
  condense  lv_txt no-gaps.
  read table lt_fields into ls_fields with key name = lv_txt binary search.
  ls_t010-statu = ls_fields-value.
  ls_t010-appuz = sy-uzeit.
  ls_t010-appdt = sy-datum.


  clear : ls_fields.
  lv_txt = 'dreasn' .
  condense  lv_txt no-gaps.
  read table lt_fields into ls_fields with key name = lv_txt binary search.
  ls_t010-reasn = ls_fields-value.



  clear : ls_fields.

  lv_txt = 'creasn' .
  condense  lv_txt no-gaps.
  read table lt_fields into ls_fields with key name = lv_txt binary search.
  ls_t010-uresn = ls_fields-value.



  select parnr email from zem_t015 up to 1 rows into (ls_t010-parnr,ls_t010-email)
                         where accno eq sy-uname
                         and   btype eq 'U'
                         order by primary key.
  endselect.

  modify zem_t010 from ls_t010 .
  if sy-subrc eq space.
    move '0' to e_subrc.
  else.
    move '1' to e_subrc.
  endif.

endfunction.
