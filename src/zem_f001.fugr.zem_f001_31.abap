function zem_f001_31.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_ACCNO) TYPE  ZEM_DE_020 OPTIONAL
*"     VALUE(I_ACTYP) TYPE  STRING OPTIONAL
*"     VALUE(I_BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(I_NAME1) TYPE  TEXT100 OPTIONAL
*"     VALUE(I_NAMEV) TYPE  TEXT100 OPTIONAL
*"     VALUE(I_EMAIL) TYPE  AD_SMTPADR OPTIONAL
*"     VALUE(I_TELNR) TYPE  AD_TELNRLG OPTIONAL
*"     VALUE(I_FAXNR) TYPE  AD_FXNRLNG OPTIONAL
*"     VALUE(I_PAFKT) TYPE  PAFKT OPTIONAL
*"     VALUE(I_CASE) TYPE  CHAR1 OPTIONAL
*"     VALUE(I_PARNR) TYPE  PARNR OPTIONAL
*"     VALUE(I_STCD2) TYPE  STCD2 OPTIONAL
*"     VALUE(I_EIMZA) TYPE  CHAR1 OPTIONAL
*"  EXPORTING
*"     VALUE(E_SUBRC) TYPE  SY-SUBRC
*"     VALUE(E_PARNR) TYPE  PARNR
*"----------------------------------------------------------------------

  data: lv_accno type zem_de_005,
        lv_count type i.

  call function 'CONVERSION_EXIT_ALPHA_INPUT'
    exporting
      input  = i_accno
    importing
      output = lv_accno.

  if i_case eq 'I'.

    call function 'NUMBER_GET_NEXT'
      exporting
        nr_range_nr = '01'
        object      = 'ZEM_N002'
      importing
        number      = zem_t015-parnr.

    move zem_t015-parnr to e_parnr.

    move: lv_accno to zem_t015-accno,
          i_bukrs  to zem_t015-bukrs,
          i_name1  to zem_t015-name1,
          i_namev  to zem_t015-namev,
          i_email  to zem_t015-email,
          i_telnr  to zem_t015-telnr,
          i_faxnr  to zem_t015-faxnr,
          i_pafkt  to zem_t015-pafkt.

    if i_actyp eq 'kunnr'.
      move 'D' to zem_t015-btype.
    elseif i_actyp eq 'lifnr'.
      move 'K' to zem_t015-btype.
    elseif i_actyp eq 'partner' .
      move 'A' to zem_t015-btype.
    elseif i_actyp eq 'BPID' .
      move 'B' to zem_t015-btype.
    endif.

    select count( * ) from zem_t015 into lv_count
                                   where accno eq lv_accno
                                     and bukrs eq i_bukrs
                                     and btype eq zem_t015-btype
                                     and email eq i_email
                                     and pafkt eq zem_t015-pafkt.

    if lv_count eq 0.
      modify zem_t015.
    else.
      clear zem_t015.
    endif.

    move sy-subrc to e_subrc.
    clear lv_count.

    if i_eimza = 'X' and lv_count eq 0.

      move-corresponding zem_t015 to zem_t015_eimza.
      move i_stcd2 to zem_t015_eimza.
      modify zem_t015_eimza.

    endif.


  elseif i_case eq 'U'.

    select single * from zem_t015 where parnr eq i_parnr. "#EC CI_ALL_FIELDS_NEEDED

    move: lv_accno to zem_t015-accno,
          i_bukrs  to zem_t015-bukrs,
          i_name1  to zem_t015-name1,
          i_namev  to zem_t015-namev,
          i_email  to zem_t015-email,
          i_telnr  to zem_t015-telnr,
          i_faxnr  to zem_t015-faxnr,
          i_pafkt  to zem_t015-pafkt.

    modify zem_t015.
    move sy-subrc to e_subrc.

    if  sy-subrc = 0.


      data : lt_t010 type standard table of zem_t010,
             ls_t010 type  zem_t010,
             lt_t003 type standard table of zem_t003,
             ls_t003 type  zem_t003,
"             lt_t008 type standard table of zem_t008,
             ls_t008 type  zem_t008,
             lv_seq  type  zem_t010-seqno.


      select * from zem_t010 into table lt_t010 "#EC CI_ALL_FIELDS_NEEDED
        where accno = lv_accno
          and statu = 4
          and seqno = ( select max( seqno ) from zem_t010  where accno = lv_accno and statu = 4 ).


      loop at lt_t010 into ls_t010.  "#EC CI_NESTED

        select * from zem_t003 into table lt_t003 where formn = ls_t010-formn and seqno = ls_t010-seqno. "#EC CI_ALL_FIELDS_NEEDED

        select * from zem_t008 up to 1 rows into ls_t008 where formn = ls_t010-formn and seqno = ls_t010-seqno. "#EC CI_ALL_FIELDS_NEEDED
        endselect.  "#EC CI_NOORDER

        lv_seq = ls_t010-seqno + 1.
        call function 'CONVERSION_EXIT_ALPHA_INPUT'
          exporting
            input  = lv_seq
          importing
            output = lv_seq.

        loop at  lt_t003 into ls_t003.  "#EC CI_NESTED

          ls_t003-seqno = lv_seq.
          ls_t003-mstat = '9'.
          ls_t003-erdat = sy-datum.
          ls_t003-erzet = sy-uzeit.
          modify zem_t003 from ls_t003.
        endloop.

        data:
          ld_ev_guid_32	type guid_32.

        try.
            ld_ev_guid_32 = cl_system_uuid=>create_uuid_c32_static( ).
          catch cx_uuid_error.
            clear ld_ev_guid_32.
        endtry.

        ls_t008-seqno = lv_seq.
        ls_t008-guuid = ld_ev_guid_32.
        ls_t008-begda = sy-datum.
        modify zem_t008 from ls_t008.


        ls_t010-seqno = lv_seq.
        ls_t010-statu = '9'.
        ls_t010-appuz = sy-uzeit.
        ls_t010-appdt = sy-datum.
        select parnr from zem_t015 up to 1 rows into ls_t010-parnr
                               where accno eq sy-uname
                               and   btype eq 'U' order by primary key.
        endselect.

        modify zem_t010 from ls_t010.

      endloop.

      if i_eimza = 'X'.
        select single * from zem_t015_eimza where parnr eq i_parnr. "#EC CI_ALL_FIELDS_NEEDED

        move: lv_accno to zem_t015_eimza-accno,
              i_bukrs  to zem_t015_eimza-bukrs,
              i_name1  to zem_t015_eimza-name1,
              i_namev  to zem_t015_eimza-namev,
              i_email  to zem_t015_eimza-email,
              i_telnr  to zem_t015_eimza-telnr,
              i_faxnr  to zem_t015_eimza-faxnr,
              i_stcd2  to zem_t015_eimza-stcd2,
              i_pafkt  to zem_t015_eimza-pafkt.

        modify zem_t015_eimza.
      endif.


    endif.

  elseif i_case eq 'D'.

    delete from zem_t015 where parnr eq i_parnr.

    move sy-subrc to e_subrc.
    if i_eimza = 'X'.
      delete from zem_t