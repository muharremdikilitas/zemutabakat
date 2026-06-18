function zem_f001_47.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_FIELDS) TYPE  TIHTTPNVP OPTIONAL
*"     VALUE(I_PROCESS) TYPE  CHAR1 OPTIONAL
*"  EXPORTING
*"     VALUE(E_LIST) TYPE  ZEM_TT043
*"     VALUE(NAME1) TYPE  TEXT100
*"     REFERENCE(EV_MAIL_SONUC) TYPE  CHAR1
*"----------------------------------------------------------------------
  types : begin of ty_mail ,
            mail type string,
          end of ty_mail.

  types: begin of ty_tline,
           tdformat type c length 2,
           tdline   type c length 132,
         end of ty_tline.


*toplam.
  types  : begin of t_c ,
             lv_waers type waers,
             wrbtr type p length 12 decimals 2,
             lwaer type waers,
             dmbtr type p length 12 decimals 2,
           end of t_c .

  data ls_t_c type t_c.
  data lt_c type standard table of t_c.
  data lv_try type p decimals 2.

  data: begin of ls_mumskz,
          mumsk type zem_de_037,
          umscs type xfeld,
          sitms type zem_de_040,
          oitms type zem_de_041,
          kitms type zem_de_063,
          litms type zem_de_064,
        end of ls_mumskz,

        begin of lt_paytab occurs 0 ,
          bukrs type bukrs,
          belnr type belnr_d,
          gjahr type gjahr,
          vadat type datum,
        end of lt_paytab ,

        lt_excel           type standard table of zem_s048,
        ls_excel           type  zem_s048,
"        lvty_mail_list       type string,
        ls_seqno              type seqno,
        ls_formn              type zem_de_001,
        lvty_mail_body       type string,
        ls_fields          type ihttpnvp,
        ls_sirkod             type bukrs,
        ls_t005            type zem_t005,
        ls_odkkod             type umskz,
        ls_s016            type zem_s016,
        lt_s016            type zem_tt016,
        ls_odkkodlast         type umskz,
        lv_dnetnc(16)      type c,
      "  lv_dnetwr(16)      type c,
        lt_split           type table of string,
        ls_split           type string,
        ls_odkkodmultiple     type string,
        lv_umscs           type xfeld,
        lv_spras           type langu value 'T',
        ls_extretransfered    type string,
        lv_satitems        type xfeld,
        lv_musitems        type xfeld,
        lv_dork            type char1,
        lv_oitems          type xfeld,
        ls_exdtl           type zem_s027,
        lv_sitems          type xfeld,
        lv_gsber           type gsber,
"        lv_shkzxt(1)       type c,
"        lv_shtxt           type string,
        lv_kdate(10)       type c,
        lt_titems          type zem_tt025,
        lt_titems_bpid_ven type zem_tt025,
        lt_keyblnc         type zem_tt047,
        lt_keyblnc_bpid    type zem_tt047,
        ls_keyblnc_bpid    type bapi3008_3,
        lt_check_bpid      type standard table of zem_s031,
        lv_etext_bpid      type text255,
        ls_titems          type zem_s026,
        lv_shkzgx(3)       type c,
        lv_tabix           type i,
        lv_kdate1(10)      type c,
        lv_frmdt           type bapi3008-from_date,
        lv_tdate           type bapi3008-to_date,
        lv_kdate2(10)      type c,
        ls_umskzcase          type string,
        ltty_maillist        type standard table of ty_mail,
        lv_extrx           type xfeld,
        lsty_maillist        type ty_mail,
        ls_muskod             type kunnr,
        lv_waers              type waers,
        lv_shkzx(1)        type c,
        ls_satkod             type lifnr,
        lv_etext           type text255,
        lv_begda           type begda,
        lv_endda           type endda,
        lt_check           type standard table of zem_s031,
        lt_senet_bpid      type standard table of zem_s031,
        ls_check           type zem_s031,
        lt_senet           type standard table of zem_s031,
        lt_toplam_bpid     type standard table of ty_tline,
        ls_senet           type zem_s031,
        lt_toplam          type standard table of ty_tline,
"        lt_titems_bpid     type zem_tt025,
        lv_parnr              type zem_t015-parnr,
"        lv_check           type string,
"        lv_senet           type string,
        lvty_mail_durum      type char1,
        lv_table_row       type i,
"        lv_toplam          type string,
        l_line             type string,
        lv_datum           type char10,
        ls_accdtl           type zem_s022,
        ld_day             type char2,    "field to store day 'DD'
        ld_month           type char2, "field to store month 'MM'
        ld_year            type char4,  "field to store year 'YYYY'
        lv_etime           type zem_t005-etime,
        lv_bpid            type char1,
        lv_filetype        type char3,
        lv_i_toplam        type char1,
        ls_bpidkod            type kunnr,
        lt_fields          type tihttpnvp,
        lv_upb_typ         type waers,
        ls_exdtl_bpid      type zem_s027,
      "  ls_s001            type zem_s001,
        lv_lpix            type sy-tabix,
        ls_rtitems         type zem_s026,
        lt_t023            type table of zem_t023 ,
        ls_t023             type zem_t023.
        CONSTANTS lc_zero like ls_titems-debnc value 0.

  types :begin of ty_bpid_cari,
           kunnr type kunnr,
           lifnr type lifnr,
           stcd2 type stcd2,
         end of ty_bpid_cari.

  types :begin of ty_bpid_accno,
           accno type kunnr,
           stcd2 type stcd2,
         end of ty_bpid_accno.

  field-symbols : <pdf> type zem_s048 .

  data : lt_kunnr      type standard table of ty_bpid_cari,
         ls_kunnr      type ty_bpid_cari,
         lt_lifnr      type standard table of ty_bpid_cari,
         ls_lifnr      type ty_bpid_cari,
         lt_bpid_accno type standard table of ty_bpid_accno,
         ls_bpid_accno type ty_bpid_accno..

  ranges: "lr_umskz for umskz     ,
         " lr_lv_waers for waers     ,
          lr_t023  for zem_t023-blart .

  select mandt blart from zem_t023 into table lt_t023
    where blart is not initial
    order by primary key.

    if LV_KDATE1 is not INITIAL.
      endif.

  loop at lt_t023 into ls_t023 .
    lr_t023-sign = 'I' .
    lr_t023-option = 'EQ' .
    lr_t023-low = ls_t023-blart .
    append lr_t023 .
  endloop .

  lv_i_toplam = 'X'.


  constants: c_tab type c value cl_bcs_convert=>gc_tab,
             c_cr  type c value cl_bcs_convert=>gc_crlf.
    "         c_ext type soodk-objtp value 'XLS'.
   "          c_x   type c value 'X'.
  sort i_fields by name.
  read table i_fields into ls_fields with  key name = 'mailbody' binary search.         lvty_mail_body    = ls_fields-value.

  call function 'ZEM_F001_33'
    changing
      c_utf8 = lvty_mail_body.


  read table i_fields into ls_fields with  key name = 'ls_sirkod' binary search.           ls_sirkod          = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'ls_odkkod' binary search.           ls_odkkod          = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'ls_odkkodlast' binary search.       ls_odkkodlast      = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'ls_odkkodmultiple' binary search.   ls_odkkodmultiple  = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'oitems' binary search.           lv_oitems       = ls_fields-value.clear ls_fields.

  read table i_fields into ls_fields with  key name = 'antar' binary search.            lv_kdate        = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'antar1' binary search.           lv_kdate1       = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'antar2' binary search.           lv_kdate2       = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'ls_extretransfered' binary search.  ls_extretransfered = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'dork' binary search.             lv_dork         = ls_fields-value.clear ls_fields.

  read table i_fields into ls_fields with  key name = 'ls_muskod' binary search.           ls_muskod          = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'ls_satkod' binary search.           ls_satkod          = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'gsber' binary search.            lv_gsber        = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'satitems' binary search.         lv_satitems     = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'sitems' binary search.           lv_sitems       = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'lv_waers' binary search.            lv_waers           = ls_fields-value.translate lv_waers to upper case.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'spras' binary search.            lv_spras        = ls_fields-value.clear ls_fields.

  read table i_fields into ls_fields with  key name = 'satitems' binary search.         lv_satitems     = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'musitems' binary search.         lv_musitems     = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'ls_umskzcase' binary search.        ls_umskzcase       = ls_fields-value.clear ls_fields.

  read table i_fields into ls_fields with  key name = 'ls_seqno' binary search.            ls_seqno           = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'ls_formn' binary search.            ls_formn           = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'lv_parnr' binary search.            lv_parnr           = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'ls_bpidkod' binary search.          ls_bpidkod         = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'bpid' binary search.             lv_bpid         = ls_fields-value.clear ls_fields.
  read table i_fields into ls_fields with  key name = 'filetype' binary search.         lv_filetype     = ls_fields-value.clear ls_fields.


  lt_fields = i_fields.






  if ls_sirkod is not initial.
    if lv_upb_typ is initial.
      select currency from i_companycode into lv_upb_typ up to 1 rows where companycode = ls_sirkod.
      endselect.

      if lv_upb_typ is initial.
        lv_upb_typ = 'TRY'.
      endif.
    endif.
  endif.





  lvty_mail_durum = ''.
  loop at i_fields into ls_fields where name = 'maillist[]' and value ne space. "#EC CI_STDSEQ
    lsty_maillist-mail = ls_fields-value.
    append lsty_maillist to ltty_maillist.
    lvty_mail_durum = 'X'.
    clear : lsty_maillist .
  endloop.

  if lv_bpid = 1.
    lv_dork = 'd'.
    clear: lv_satitems.
  endif.

  if lv_bpid = 1.
    ls_muskod    =  ls_bpidkod.
    ls_satkod    =  ls_bpidkod.
  endif.

  if lvty_mail_durum = 'X' or i_process is not initial.

    select sendr from zem_t005 up to 1 rows into corresponding fields of ls_t005  where bukrs eq ls_sirkod.
endselect.

    if    ls_odkkod     is not initial
        and ls_odkkodlast is not initial .

      ls_s016-sign = 'I'.
      ls_s016-option = 'BT'.
      ls_s016-low = ls_odkkod.
      ls_s016-high = ls_odkkodlast.
      append ls_s016 to lt_s016.

    elseif  ls_odkkod     is not initial
       and  ls_odkkodlast is     initial .

      ls_s016-sign = 'I'.
      ls_s016-option = 'EQ'.
      ls_s016-low = ls_odkkod.
      append ls_s016 to lt_s016  .
    endif.
    clear: ls_s016,
           lt_split.
    if ls_odkkodmultiple is not initial  .

      split ls_odkkodmultiple  at ','  into table lt_split.

      loop at  lt_split into ls_split .
        ls_s016-sign = 'I'.
        ls_s016-option = 'EQ'.
        ls_s016-low = ls_split.
        append ls_s016 to lt_s016  .
      endloop.
      clear ls_s016.
    endif.

    if lv_oitems eq 'X' .
      case ls_umskzcase.
        when 'in'.
          lv_umscs = 'X'.
        when 'out'.
          lv_umscs = ''.
        when others.
          lv_umscs = ''.
      endcase.
    else .
      lv_umscs = ''.
    endif .

    if lv_kdate is not initial.
      concatenate lv_kdate+6(4) lv_kdate+3(2) lv_kdate+0(2) into lv_frmdt.
    else.
      lv_frmdt = '19700101'.
    endif.

    if lv_kdate2 is not initial.
      concatenate lv_kdate2+6(4) lv_kdate2+3(2) lv_kdate2+0(2) into lv_tdate.
    else.
      lv_tdate = '99990101'.
    endif.
    "devir bakiyesi
    if ls_extretransfered eq 'true'.
      lv_extrx = 'X'.
    else.
      lv_extrx = ''.
    endif.

    move: lv_frmdt to lv_begda,
          lv_tdate to lv_endda.


    if ls_seqno is not initial or ls_formn is not initial.


      if i_process = '8'.

        update zem_t003
           set mstat = '7'
         where formn eq ls_formn
           and seqno eq ls_seqno
           and mstat eq '1'.

        update zem_t010
           set statu = '7'
               appdt = sy-datum
               appuz = sy-uzeit
         where formn eq ls_formn
           and seqno eq ls_seqno
           and parnr eq lv_parnr
           and statu eq '1'.

      endif.


      data : ls_exbudat  type char10,
             ls_exlv_waers  type waers.
      "       ls_exbudat2 type char10.

      select * from zem_t003 into corresponding fields of  ls_accdtl  up to 1 rows "#EC CI_ALL_FIELDS_NEEDED
                       where seqno eq ls_seqno
                         and formn eq ls_formn.
      endselect.


      select  * from zem_t003 into corresponding fields of ls_mumskz  up to 1 rows
                   where formn eq ls_formn
                     and seqno eq ls_seqno.
      endselect.

      if ls_accdtl-bukrs is not initial.
        if lv_upb_typ is initial.
          select currency from i_companycode into lv_upb_typ up to 1 rows where companycode = ls_accdtl-bukrs.
          endselect.

          if lv_upb_typ is initial.
            lv_upb_typ = 'TRY'.
          endif.
        endif.
      endif.




      clear: ls_s016,
             lt_split.
      if ls_mumskz-mumsk is not initial  .

        split ls_mumskz-mumsk  at '|-|'  into table lt_split.

        loop at  lt_split into ls_split .
          ls_s016-sign = 'I'.
          ls_s016-option = ls_split+1(2).
          ls_s016-low = ls_split+0(1).
          if ls_s016-option eq 'bt'.
            ls_s016-high = ls_split+3(1).
          endif.
          append ls_s016 to lt_s016  .
        endloop.
        clear ls_s016.
      endif.

      lv_extrx = 'X'.

      if ls_accdtl-kdat1 is initial.

        select  budat from zem_t003 into ls_exbudat  up to 1 rows where formn = ls_formn and seqno = ls_seqno.endselect.
        clear : lv_etime.
        select  etime from zem_t005 into  lv_etime  up to 1 rows where bukrs = ls_accdtl-bukrs .endselect.
        if lv_etime is initial or lv_etime eq 0 or lv_etime > 12 .
          lv_etime = 12.
        endif.

        if ls_exbudat is not initial.
          concatenate ls_exbudat+6(4) ls_exbudat+3(2) ls_exbudat+0(2) into lv_frmdt.

          lv_tdate = lv_frmdt.

          call function 'RP_CALC_DATE_IN_INTERVAL'
            exporting
              date      = lv_tdate
              days      = 0
              months    = lv_etime
              signum    = '-'
              years     = 0
            importing
              calc_date = lv_frmdt.

        endif.
      else.
*        ls_accdtl-kdat1  = ls_accdtl-kdat1.
      endif.
      if ls_accdtl-mtype eq '01'.

        ls_sirkod = ls_accdtl-bukrs.

        call function 'ZEM_F001_30'   "#EC ARGCHECKED
          exporting
            i_bukrs    = ls_accdtl-bukrs
            i_kunnr    = ls_accdtl-accno
            i_umskz    = lt_s016
            i_datefrom = lv_frmdt
            i_dateto   = lv_tdate
            i_lv_waers    = ls_exlv_waers
            i_umscs    = ls_mumskz-umscs
            i_extrx    = lv_extrx
            i_sitms    = ls_mumskz-sitms
            i_oitms    = ls_mumskz-oitms
            i_satitems = ls_mumskz-litms
            i_ls_formn    = ls_formn
            i_ls_seqno    = ls_seqno
          importing
            t_items    = lt_titems
            e_detail   = ls_exdtl.

        name1 = ls_exdtl-name1 .
        call function 'ZEM_F001_38'
          exporting
            i_bukrs = ls_accdtl-bukrs
            i_kunnr = ls_accdtl-accno
            i_begda = lv_frmdt
            i_endda = lv_tdate
          importing
            e_text  = lv_etext
          tables
            t_cek   = lt_check
            t_senet = lt_senet.

        call function 'CONVERSION_EXIT_ALPHA_INPUT'
          exporting
            input  = ls_muskod
          importing
            output = ls_muskod.


        call function 'CONVERSION_EXIT_ALPHA_INPUT'
          exporting
            input  = ls_accdtl-accno
          importing
            output = ls_accdtl-accno.

        select single language from i_customer where customer eq @ls_accdtl-accno into @lv_spras.

      elseif ls_accdtl-mtype eq '02'.

        call function 'ZEM_F001_29'   "#EC ARGCHECKED
          exporting
            i_bukrs    = ls_accdtl-bukrs
            i_lifnr    = ls_accdtl-accno
            i_umskz    = lt_s016
            i_datefrom = lv_frmdt
            i_dateto   = lv_tdate
            i_lv_waers    = ls_exlv_waers
            i_umscs    = ls_mumskz-umscs
            i_extrx    = lv_extrx
            i_sitms    = ls_mumskz-sitms
            i_oitms    = ls_mumskz-oitms
            i_musitems = ls_mumskz-kitms
          importing
            t_items    = lt_titems
            e_detail   = ls_exdtl.

        name1 = ls_exdtl-name1 .
        call function 'ZEM_F001_38'
          exporting
            i_bukrs = ls_accdtl-bukrs
            i_kunnr = ls_accdtl-accno
            i_begda = lv_frmdt
            i_endda = lv_tdate
          importing
            e_text  = lv_etext
          tables
            t_cek   = lt_check
            t_senet = lt_senet.

        call function 'CONVERSION_EXIT_ALPHA_INPUT'
          exporting
            input  = ls_satkod
          importing
            output = ls_satkod.


        call function 'CONVERSION_EXIT_ALPHA_INPUT'
          exporting
            input  = ls_accdtl-accno
          importing
            output = ls_accdtl-accno.

        select single supplierLanguage from i_supplier where supplier eq @ls_accdtl-accno into @lv_spras.

      elseif  ls_accdtl-mtype eq '08'.

        if ls_accdtl-accno is  initial .
          select customer as kunnr,
                 supplier as lifnr,
                 taxnumber2 as stcd2
            from i_customer
            appending corresponding fields of table @lt_kunnr
            where taxnumber2 eq @ls_accdtl-stcd2.
          select customer as kunnr,
                 supplier as lifnr,
                 taxnumber2 as stcd2
            from i_supplier
            appending corresponding fields of table @lt_lifnr
            where taxnumber2 eq @ls_accdtl-stcd2.
        else.
          select customer as kunnr,
                 supplier as lifnr,
                 taxnumber2 as stcd2
            from i_customer
            appending corresponding fields of table @lt_kunnr
            where customer eq @ls_accdtl-accno.
          select customer as kunnr,
                 supplier as lifnr,
                 taxnumber2 as stcd2
            from i_supplier
            appending corresponding fields of table @lt_lifnr
            where supplier eq @ls_accdtl-accno.
        endif.

        sort lt_kunnr ascending by kunnr.
        delete adjacent duplicates from lt_kunnr .
        sort lt_lifnr ascending by lifnr.
        delete adjacent duplicates from lt_lifnr .


        loop at lt_kunnr into ls_kunnr.
          clear : ls_lifnr.
          ls_lifnr-lifnr = ls_kunnr-kunnr.
          ls_lifnr-stcd2 = ls_kunnr-stcd2.
          append ls_lifnr to lt_lifnr.
        endloop.


        loop at lt_lifnr into ls_lifnr.
          clear : ls_kunnr.
          ls_kunnr-kunnr = ls_lifnr-lifnr.
          ls_kunnr-stcd2 = ls_lifnr-stcd2.
          append ls_kunnr to lt_kunnr.
        endloop.
*    endif.

        sort lt_lifnr ascending by lifnr.
        sort lt_kunnr ascending by kunnr.
        delete adjacent duplicates from lt_lifnr comparing lifnr.
        delete adjacent duplicates from lt_kunnr comparing kunnr.

        loop at lt_kunnr into ls_kunnr.


          call function 'CONVERSION_EXIT_ALPHA_INPUT'
            exporting
              input  = ls_kunnr-kunnr
            importing
              output = ls_kunnr-kunnr.

          clear: ls_bpid_accno.

          ls_bpid_accno-accno = ls_kunnr-kunnr.
          append ls_bpid_accno to lt_bpid_accno.


        endloop.
        loop at lt_lifnr into ls_lifnr.

          call function 'CONVERSION_EXIT_ALPHA_INPUT'
            exporting
              input  = ls_lifnr-lifnr
            importing
              output = ls_lifnr-lifnr.

          clear: ls_bpid_accno.

          ls_bpid_accno-accno = ls_lifnr-lifnr.
          append ls_bpid_accno to lt_bpid_accno.


        endloop.


        sort lt_bpid_accno ascending by accno.
        delete adjacent duplicates from lt_bpid_accno comparing accno.

        ls_sirkod = ls_accdtl-bukrs.


        loop at lt_bpid_accno into ls_bpid_accno.

          ls_accdtl-accno = ls_bpid_accno-accno.

          call function 'ZEM_F001_30'   "#EC ARGCHECKED
            exporting
              i_bukrs    = ls_accdtl-bukrs
              i_kunnr    = ls_accdtl-accno
              i_umskz    = lt_s016
              i_datefrom = lv_frmdt
              i_dateto   = lv_tdate
              i_lv_waers    = ls_exlv_waers
              i_umscs    = ls_mumskz-umscs
              i_extrx    = lv_extrx
              i_sitms    = ls_mumskz-sitms
              i_oitms    = ls_mumskz-oitms
              i_satitems = ls_mumskz-litms
              i_ls_formn    = ls_formn
              i_ls_seqno    = ls_seqno
            importing
              t_items    = lt_titems
              e_detail   = ls_exdtl.

          name1 = ls_exdtl-name1 .

          call function 'ZEM_F001_38'
            exporting
              i_bukrs = ls_accdtl-bukrs
              i_kunnr = ls_accdtl-accno
              i_begda = lv_frmdt
              i_endda = lv_tdate
            importing
              e_text  = lv_etext
            tables
              t_cek   = lt_check
              t_senet = lt_senet.

          append lines of lt_titems  to lt_titems_bpid_ven.
          append lines of lt_check   to lt_check_bpid.
          append lines of lt_senet   to lt_senet_bpid.
          append lines of lt_toplam  to lt_toplam_bpid.
          append lines of lt_keyblnc to lt_keyblnc_bpid.


          if ls_exdtl-name1 is not initial.

            ls_exdtl_bpid-name1 = ls_exdtl-name1 .
            ls_exdtl_bpid-stcd1 = ls_exdtl-stcd1 .
            ls_exdtl_bpid-accno = ls_exdtl-accno .
            ls_exdtl_bpid-stcd2 = ls_exdtl-stcd2 .
            ls_exdtl_bpid-land1 = ls_exdtl-land1 .

          endif.

          ls_exdtl_bpid-dntwr =  ls_exdtl-dntwr + ls_exdtl_bpid-dntwr.
          ls_exdtl_bpid-dntnc =  ls_exdtl-dntnc + ls_exdtl_bpid-dntnc.

          lv_etext_bpid  =  lv_etext.

          if lv_etext_bpid is not INITIAL.
            endif.


          clear :   lt_titems,
                    ls_exdtl,
                    lv_etext,
                    lt_check ,
                    lt_senet,
                    lt_toplam.


          call function 'ZEM_F001_29'   "#EC ARGCHECKED
            exporting
              i_bukrs    = ls_accdtl-bukrs
              i_lifnr    = ls_accdtl-accno
              i_umskz    = lt_s016
              i_datefrom = lv_frmdt
              i_dateto   = lv_tdate
              i_lv_waers    = ls_exlv_waers
              i_umscs    = ls_mumskz-umscs
              i_extrx    = lv_extrx
              i_sitms    = ls_mumskz-sitms
              i_oitms    = ls_mumskz-oitms
              i_musitems = ls_mumskz-kitms
            importing
              t_items    = lt_titems
              e_detail   = ls_exdtl.

          name1 = ls_exdtl-name1 .
          call function 'ZEM_F001_38'
            exporting
              i_bukrs = ls_accdtl-bukrs
              i_kunnr = ls_accdtl-accno
              i_begda = lv_frmdt
              i_endda = lv_tdate
            importing
              e_text  = lv_etext
            tables
              t_cek   = lt_check
              t_senet = lt_senet.


          if ls_exdtl-name1 is not initial.

            ls_exdtl_bpid-name1 = ls_exdtl-name1.
            ls_exdtl_bpid-stcd1 = ls_exdtl-stcd1.
            ls_exdtl_bpid-accno = ls_exdtl-accno.
            ls_exdtl_bpid-stcd2 = ls_exdtl-stcd2.
            ls_exdtl_bpid-land1 = ls_exdtl-land1.

          endif.

          ls_exdtl_bpid-dntwr =  ls_exdtl-dntwr +  ls_exdtl_bpid-dntwr.
          ls_exdtl_bpid-dntnc =  ls_exdtl-dntnc +  ls_exdtl_bpid-dntnc.

          append lines of lt_titems  to lt_titems_bpid_ven.
          append lines of lt_check   to lt_check_bpid.
          append lines of lt_senet   to lt_senet_bpid.
          append lines of lt_toplam  to lt_toplam_bpid.
          append lines of lt_keyblnc to lt_keyblnc_bpid.


        endloop.

        clear:lv_lpix,ls_rtitems.

        sort lt_titems_bpid_ven ascending by budat.
        ls_exdtl = ls_exdtl_bpid.

        loop at lt_titems_bpid_ven into ls_titems.

          clear :ls_titems-netwr.
          clear :ls_titems-netnc.

          add 1 to lv_lpix.
          if lv_lpix eq 1 and lv_extrx eq 'X'.

            ls_rtitems-netwr = ls_exdtl-dntwr.
            ls_rtitems-netnc = ls_exdtl-dntnc.

          endif.
          if ls_titems-db_cr_ind eq 'H'.

            read table lt_titems into ls_rtitems index lv_tabix.
*

            ls_titems-netwr = ls_rtitems-netwr + ( ls_titems-credt * ( -1 )  ).
            ls_titems-netnc = ls_rtitems-netnc + ( ls_titems-crenc * ( -1 )  ).

          elseif ls_titems-db_cr_ind eq 'S'.

            read table lt_titems into ls_rtitems index lv_tabix.

            ls_titems-netwr = ls_rtitems-netwr + ls_titems-debit.
            ls_titems-netnc = ls_rtitems-netnc + ls_titems-debnc.

          endif.

          if ls_titems-netwr lt 0.
            move 'H' to ls_titems-shkzg.
          elseif ls_titems-netwr gt 0.
            move 'S' to ls_titems-shkzg.
          endif.
*
*
          append ls_titems to lt_titems.
          add 1 to lv_tabix.
        endloop.


        data ls_check_bpid type zem_s031.
        loop at lt_check_bpid into ls_check_bpid.
          append ls_check_bpid to lt_check.
        endloop.


        loop at lt_senet_bpid into ls_check_bpid.
          append ls_check_bpid to lt_senet.
        endloop.


        data: begin of ls_tline,
                tdformat type c length 2,
                tdline   type c length 132,
              end of ls_tline.
        loop at lt_toplam_bpid into ls_tline.
          append ls_tline to lt_toplam.
        endloop.

        loop at lt_titems into ls_titems .

          move : ls_titems-waers   to ls_t_c-lv_waers ,
                 'TRY'             to ls_t_c-lwaer ,
                 ls_titems-debnc   to ls_t_c-dmbtr ,
                 ls_titems-debit   to ls_t_c-wrbtr .

          if ls_titems-credt ne 0 .
            ls_titems-credt = ls_titems-credt * -1 .
            move ls_titems-credt   to ls_t_c-wrbtr .
          endif .

          if ls_titems-crenc ne 0 .
            ls_titems-crenc  = ls_titems-crenc  * -1 .
            move ls_titems-crenc   to ls_t_c-dmbtr .
          endif .

          collect ls_t_c into lt_c  . clear ls_t_c .


        endloop .

        if lv_oitems ne 'X' .
          delete lt_keyblnc_bpid where sp_gl_ind ne space . "#EC CI_STDSEQ
        else .
          delete lt_keyblnc_bpid where sp_gl_ind not in lt_s016  and sp_gl_ind ne space . "#EC CI_STDSEQ
        endif .

        loop at lt_keyblnc_bpid into ls_keyblnc_bpid.

          move :  ls_keyblnc_bpid-currency     to ls_t_c-lv_waers ,
                  ls_keyblnc_bpid-t_curr_bal   to ls_t_c-wrbtr ,
                  'TRY'                        to ls_t_c-lwaer ,
                  ls_keyblnc_bpid-lc_bal       to ls_t_c-dmbtr .

          collect ls_t_c into lt_c  . clear ls_t_c .

        endloop .


        loop at lt_c into ls_t_c .
          clear ls_titems .

          move : '10000101' to ls_titems-bldat ,
                 '10000101' to ls_titems-budat ,
               ls_t_c-lv_waers to ls_titems-waers ,
               ls_t_c-wrbtr to ls_titems-netwr ,
               ls_t_c-dmbtr to ls_titems-netnc .

          if ls_t_c-wrbtr gt 0 .
            ls_titems-debit = ls_t_c-wrbtr  .
          else .
            ls_titems-credt = ls_t_c-wrbtr * -1 .
          endif .

          if ls_t_c-dmbtr gt 0 .
            ls_titems-debnc = ls_t_c-dmbtr  .
          else .
            ls_titems-crenc = ls_t_c-dmbtr * -1 .
          endif .

          concatenate 'Toplam(' ls_t_c-lv_waers ')' into ls_titems-text .
          if lv_spras <> 'TR' and lv_spras ne space .
            concatenate 'Total(' ls_t_c-lv_waers ')' into ls_titems-text .
          endif.
          append ls_titems to lt_titems .

          lv_try = lv_try + ls_t_c-dmbtr .

        endloop .

        if lv_try is not initial .

          clear : ls_titems-netwr , ls_titems-debit ,
          ls_titems-credt , ls_titems-waers ,
          ls_titems-crenc .

          ls_titems-text  = 'Toplam(TRY**)' .
          if lv_spras <> 'TR' and lv_spras ne space .
            ls_titems-text  = 'Total(TRY**)' .
          endif.
          ls_titems-netnc = lv_try .
          append ls_titems to lt_titems .

        endif .

      endif.

    else.

      if lv_dork eq 'd'.

        call function 'ZEM_F001_39'
          exporting
            i_accno = ls_muskod
          importing
            e_accno = ls_muskod.

        lv_i_toplam = 'X'.
        if lv_bpid = 1.
          clear :lv_i_toplam.
        endif.


        if ls_sirkod is not initial.
          if lv_upb_typ is initial.
            select currency from i_companycode into lv_upb_typ up to 1 rows where companycode = ls_sirkod.
            endselect.

            if lv_upb_typ is initial.
              lv_upb_typ = 'TRY'.
            endif.
          endif.
        endif.

        call function 'ZEM_F001_30'   "#EC ARGCHECKED
          exporting
            i_bukrs     = ls_sirkod
            i_kunnr     = ls_muskod
            i_umskz     = lt_s016
            i_datefrom  = lv_frmdt
            i_dateto    = lv_tdate
            i_lv_waers     = lv_waers
            i_umscs     = lv_umscs
            i_extrx     = lv_extrx
            i_sitms     = lv_sitems
            i_oitms     = lv_oitems
            i_satitems  = lv_satitems
            i_gsber     = lv_gsber
            i_toplam    = lv_i_toplam
            t_fields    = lt_fields[]
          importing
            t_items     = lt_titems
            e_keybl_cus = lt_keyblnc
            e_detail    = ls_exdtl.

        call function 'ZEM_F001_38'
          exporting
            i_bukrs  = ls_sirkod
            i_kunnr  = ls_muskod
            i_begda  = lv_begda
            i_endda  = lv_endda
          importing
            e_text   = lv_etext
          tables
            t_cek    = lt_check
            t_senet  = lt_senet
            t_toplam = lt_toplam.

        if name1 is initial.
          name1 = ls_exdtl-name1.
        endif.

        if lv_bpid = 1.

          lt_titems_bpid_ven =  lt_titems.
          ls_exdtl_bpid      =  ls_exdtl.
          lv_etext_bpid      =  lv_etext.
          lt_check_bpid      =  lt_check .
          lt_senet_bpid      =  lt_senet.
          lt_toplam_bpid     =  lt_toplam.
          lt_keyblnc_bpid    =  lt_keyblnc.

          clear :   lt_titems,
                    ls_exdtl,
                    lv_etext,
                    lt_check ,
                    lt_senet,
                    lt_toplam.

        endif.

        if lv_bpid = 1.
          lv_dork = 'k'.
          clear:lv_musitems.
        endif.

        call function 'CONVERSION_EXIT_ALPHA_INPUT'
          exporting
            input  = ls_muskod
          importing
            output = ls_muskod.

        select single language from i_customer where customer eq @ls_muskod  into @lv_spras.
      endif.



      if lv_dork eq 'k'.

        if ls_sirkod is not initial.
          if lv_upb_typ is initial.
            select currency from i_companycode into lv_upb_typ up to 1 rows where companycode = ls_sirkod.
            endselect.

            if lv_upb_typ is initial.
              lv_upb_typ = 'TRY'.
            endif.
          endif.
        endif.

        call function 'ZEM_F001_39'
          exporting
            i_accno = ls_satkod
          importing
            e_accno = ls_satkod.

        lv_i_toplam = 'X'.
        if lv_bpid = 1.
          clear :lv_i_toplam.
        endif.

        call function 'ZEM_F001_29'   "#EC ARGCHECKED
          exporting
            i_bukrs     = ls_sirkod
            i_lifnr     = ls_satkod
            i_umskz     = lt_s016
            i_datefrom  = lv_frmdt
            i_dateto    = lv_tdate
            i_lv_waers     = lv_waers
            i_umscs     = lv_umscs
            i_extrx     = lv_extrx
            i_sitms     = lv_sitems
            i_oitms     = lv_oitems
            i_musitems  = lv_musitems
            i_gsber     = lv_gsber
            i_toplam    = lv_i_toplam
            t_fields    = lt_fields[]
          importing
            t_items     = lt_titems
            e_keybl_ven = lt_keyblnc
            e_detail    = ls_exdtl.
        if name1 is initial.
          name1 = ls_exdtl-name1.
        endif.

        call function 'ZEM_F001_38'
          exporting
            i_bukrs  = ls_sirkod
            i_kunnr  = ls_satkod
            i_begda  = lv_begda
            i_endda  = lv_endda
          importing
            e_text   = lv_etext
          tables
            t_cek    = lt_check
            t_senet  = lt_senet
            t_toplam = lt_toplam.

        call function 'CONVERSION_EXIT_ALPHA_INPUT'
          exporting
            input  = ls_satkod
          importing
            output = ls_satkod.

        select single supplierLanguage from i_supplier where supplier eq @ls_satkod into @lv_spras.


        if lv_bpid = 1.

          if ls_exdtl-name1 is initial.

            ls_exdtl-name1 = ls_exdtl_bpid-name1 .
            ls_exdtl-stcd1 = ls_exdtl_bpid-stcd1 .
            ls_exdtl-accno = ls_exdtl_bpid-accno .
            ls_exdtl-stcd2 = ls_exdtl_bpid-stcd2 .
            ls_exdtl-land1 = ls_exdtl_bpid-land1 .

          endif.


          ls_exdtl-dntwr =  ls_exdtl-dntwr +  ls_exdtl_bpid-dntwr.
          ls_exdtl-dntnc =  ls_exdtl-dntnc +  ls_exdtl_bpid-dntnc.





          append lines of lt_titems  to lt_titems_bpid_ven.
          append lines of lt_keyblnc to lt_keyblnc_bpid.

          clear:lt_titems.
          sort lt_titems_bpid_ven ascending by bldat.
          clear:lv_lpix,ls_rtitems.


          loop at lt_titems_bpid_ven into ls_titems.

            clear :ls_titems-netwr.
            clear :ls_titems-netnc.

            add 1 to lv_lpix.
            if lv_lpix eq 1 and lv_extrx eq 'X'.

              ls_rtitems-netwr = ls_exdtl-dntwr.
              ls_rtitems-netnc = ls_exdtl-dntnc.

            endif.
            if ls_titems-db_cr_ind eq 'H'.

              read table lt_titems into ls_rtitems index lv_tabix.
*

              ls_titems-netwr = ls_rtitems-netwr + ( ls_titems-credt * ( -1 )  ).
              ls_titems-netnc = ls_rtitems-netnc + ( ls_titems-crenc * ( -1 )  ).

            elseif ls_titems-db_cr_ind eq 'S'.

              read table lt_titems into ls_rtitems index lv_tabix.

              ls_titems-netwr = ls_rtitems-netwr + ls_titems-debit.
              ls_titems-netnc = ls_rtitems-netnc + ls_titems-debnc.

            endif.

            if ls_titems-netwr lt 0.
              move 'H' to ls_titems-shkzg.
            elseif ls_titems-netwr gt 0.
              move 'S' to ls_titems-shkzg.
            endif.
*
*
            append ls_titems to lt_titems.
            add 1 to lv_tabix.
          endloop.


          clear: ls_check_bpid.
          loop at lt_check_bpid into ls_check_bpid.
            append ls_check_bpid to lt_check.
          endloop.


          loop at lt_senet_bpid into ls_check_bpid.
            append ls_check_bpid to lt_senet.
          endloop.


          clear ls_tline.
          loop at lt_toplam_bpid into ls_tline.
            append ls_tline to lt_toplam.
          endloop.



          loop at lt_titems into ls_titems .

            move : ls_titems-waers  to ls_t_c-lv_waers ,
                  lv_upb_typ        to ls_t_c-lwaer ,
                  ls_titems-debnc   to ls_t_c-dmbtr ,
                  ls_titems-debit   to ls_t_c-wrbtr .

            if ls_titems-credt ne 0 .
              ls_titems-credt = ls_titems-credt * -1 .
              move ls_titems-credt   to ls_t_c-wrbtr .
            endif .

            if ls_titems-crenc ne 0 .
              ls_titems-crenc  = ls_titems-crenc  * -1 .
              move ls_titems-crenc   to ls_t_c-dmbtr .
            endif .

            collect ls_t_c into lt_c  . clear ls_t_c .


          endloop .

          if lv_oitems ne 'X' .
            delete lt_keyblnc_bpid where sp_gl_ind ne space . "#EC CI_STDSEQ
          else .
            delete lt_keyblnc_bpid where sp_gl_ind not in lt_s016  and sp_gl_ind ne space .   "#EC CI_STDSEQ
          endif .

          loop at lt_keyblnc_bpid into ls_keyblnc_bpid.

            move :  ls_keyblnc_bpid-currency     to ls_t_c-lv_waers ,
                    ls_keyblnc_bpid-t_curr_bal   to ls_t_c-wrbtr ,
                    lv_upb_typ                   to ls_t_c-lwaer ,
                    ls_keyblnc_bpid-lc_bal       to ls_t_c-dmbtr .

            collect ls_t_c into lt_c  . clear ls_t_c .

          endloop .

        endif .
        loop at lt_c into ls_t_c .
          clear ls_titems .

          move : '10000101'   to ls_titems-bldat ,
                 '10000101'   to ls_titems-budat ,
                 ls_t_c-lv_waers to ls_titems-waers ,
                 ls_t_c-wrbtr to ls_titems-netwr ,
                 ls_t_c-dmbtr to ls_titems-netnc .

          if ls_t_c-wrbtr gt 0 .
            ls_titems-debit = ls_t_c-wrbtr  .
          else .
            ls_titems-credt = ls_t_c-wrbtr * -1 .
          endif .

          if ls_t_c-dmbtr gt 0 .
            ls_titems-debnc = ls_t_c-dmbtr  .
          else .
            ls_titems-crenc = ls_t_c-dmbtr * -1 .
          endif .

          concatenate 'Toplam(' ls_t_c-lv_waers ')' into ls_titems-text .
          if lv_upb_typ <> 'TRY'.
            concatenate 'Total(' ls_t_c-lv_waers ')' into ls_titems-text .
          endif.
          append ls_titems to lt_titems .

          lv_try = lv_try + ls_t_c-dmbtr .

        endloop .

* Dip toplam TRY ..
        if lv_try is not initial .

          clear : ls_titems-netwr , ls_titems-debit ,
          ls_titems-credt , ls_titems-waers ,
          ls_titems-crenc .

          concatenate 'Toplam( ' lv_upb_typ '**)'  into  ls_titems-text.
          if lv_upb_typ <> 'TRY'.
            concatenate 'Total( ' lv_upb_typ '**)' into  ls_titems-text.
          endif.

          ls_titems-netnc = lv_try .
          append ls_titems to lt_titems .


*toplam.
        endif.
      endif.


      if ls_muskod is not initial.
        ls_exdtl-accno = ls_muskod.
      elseif ls_satkod is not initial.
        ls_exdtl-accno = ls_satkod.
      endif.
      if lr_t023[] is not initial .
        sort lt_paytab by bukrs belnr gjahr.

        data lv_belnr like belnr_d.

        loop at lt_titems into ls_titems where blart in lr_t023 . "#EC CI_STDSEQ
          lv_belnr = ls_titems-belnr.
          read table lt_paytab with key bukrs = ls_sirkod
                                        belnr = lv_belnr
                                        gjahr = ls_titems-budat+0(4) binary search .
          if sy-subrc eq 0 .
            write lt_paytab-vadat to ls_titems-pmdat dd/mm/yyyy .
            modify lt_titems from ls_titems .
          endif .

        endloop .
      endif .
    endif.



    data : ls_t031 type zem_t031,
           ls_t039 type zem_t039.
    if ls_muskod is not initial.

      ls_exdtl-accno = ls_muskod.

      select zterm from zem_t031 up to 1 rows into ls_t031 where bukrs = ls_sirkod and mtype = '01'.
        endselect.
      select zfrmt from zem_t039 into ls_t039 up to 1 rows where bukrs = ls_sirkod and mtype = '01'.
        endselect.
    elseif ls_satkod is not initial.

      ls_exdtl-accno = ls_satkod.

      select zterm from zem_t031  up to 1 rows into ls_t031 where bukrs = ls_sirkod and mtype = '02'.
        endselect.
      select zfrmt from zem_t039 into ls_t039 up to 1 rows where bukrs = ls_sirkod and mtype = '02'.
        endselect.
    endif.







    clear:ls_excel , lt_excel.
*EXCEL HAZIRLAMA
    lv_table_row = 0.
    describe table ltty_maillist  lines lv_table_row.
    if lv_table_row > 0 or i_process is not initial..
      ls_excel-s1  = 'Cari Ünvanı :'.
      ls_excel-s2  = ls_exdtl-name1 .
      ls_excel-s3  = 'Cari Kodu : '.
      ls_excel-s21  = ls_exdtl-accno .
      ls_excel-s4  = 'Vergi Dairesi: '.
      ls_excel-s5  = ls_exdtl-stcd1 .
      ls_excel-s6  = 'Vergi Numarası : '.
      ls_excel-s7  = ls_exdtl-stcd2 .

      if lv_spras ne 'T' and lv_spras is not initial.
        ls_excel-s1  = 'Full Name : '.
        ls_excel-s3  = 'Number : '.
        ls_excel-s4  = 'Tax Office: '.
        ls_excel-s6  = 'Tax Number : '.
      endif.

      append ls_excel to lt_excel.clear:ls_excel.
      ls_excel-s1  = 'Belge Tarihi'.
      ls_excel-s2  = 'Kayıt Tarihi'.
      ls_excel-s3  = 'Belge Numarası'.
      ls_excel-s4  = 'ÖDK'.
      ls_excel-s5  = 'ÖDK Açıklama'.

      if ls_t031-zterm = 'X'.
        ls_excel-s22  = 'Ödeme Koşulu'.
      endif.


      ls_excel-s6  = 'Belge Türü'.
      ls_excel-s7  = 'Belge Türü Açıklaması'.
      ls_excel-s8  = 'Fatura No'.
      ls_excel-s9  = 'Belge Başlık Metni'.
      ls_excel-s10 = 'Vade Tarihi'.
      ls_excel-s11 = 'Açıklama'.
      ls_excel-s12 = 'Borç'.
      ls_excel-s13 = 'Alacak'.
      ls_excel-s14 = 'Bakiye'.
      ls_excel-s15 = 'PB'.
      ls_excel-s16 = 'Borç (UPB)'.
      ls_excel-s17 = 'Alacak (UPB)'.
      ls_excel-s18 = 'Bakiye (UPB)'.
      ls_excel-s19 = 'UPB'.
      ls_excel-s20 = 'B/A'.
      ls_excel-s21 = 'Ana Hesap'.


      if  lv_spras ne 'T' and lv_spras is not initial.
        ls_excel-s1  = 'Document History'.
        ls_excel-s2  = 'Date of Registration.'.
        ls_excel-s3  = 'Document Number'.
        ls_excel-s4  = 'ODK'.
        ls_excel-s5  = 'ODK Description'.

        if ls_t031-zterm = 'X'.
          ls_excel-s22  = 'Payment Condition'.
        endif.

        ls_excel-s6  = 'Document Type'.
        ls_excel-s7  = 'Document Type Description'.
        ls_excel-s8  = 'Invoice Number  '.
        ls_excel-s9  = 'Document Title Text'.
        ls_excel-s10 = 'Expiry Date'.
        ls_excel-s11 = 'Description'.
        ls_excel-s12 = 'Debit'.
        ls_excel-s13 = 'Credit'.
        ls_excel-s14 = 'Balance '.
        ls_excel-s15 = 'Curr'.
        ls_excel-s16 = 'Debit (NC )'.
        ls_excel-s17 = 'Credit (NC )'.
        ls_excel-s18 = 'Balance (NC )'.
        ls_excel-s19 = 'NC '.
        ls_excel-s20 = 'D/C'.
        ls_excel-s21 = 'Main Account'.

      endif.

      data : lv_webtr      type webtr,
             lv_netnc   type char20,
             lv_netwr   type char20,
             lv_debit   type char20,
            " lv_dntwr   type char20,
             lv_credt   type char20,
             lv_paratxt type string.


      append ls_excel to lt_excel.
      clear: ls_excel.
      lv_shkzx = ''.
      if lv_extrx eq 'X'.




        if ls_exdtl-dntwr lt 0.
          ls_excel-s20 = '(A)'.
          if  lv_spras ne 'T' and lv_spras is not initial.
            ls_excel-s20 = '(C)'.
          endif.

          ls_exdtl-dntwr = ls_exdtl-dntwr * -1.
          lv_webtr = ls_exdtl-dntwr.
          call function 'ZEM_F001_49' "#EC ARGCHECKED
            exporting
              i_lv_webtr = lv_webtr
              i_frmt  = ls_t039-zfrmt
            importing
              e_sonuc = lv_paratxt.
          "lv_dntwr = lv_paratxt.
          lv_shkzx = '-'.

        elseif ls_exdtl-dntwr gt 0.
          lv_webtr = ls_exdtl-dntwr.
          call function 'ZEM_F001_49'   "#EC ARGCHECKED
            exporting
              i_lv_webtr = lv_webtr
              i_frmt  = ls_t039-zfrmt
            importing
              e_sonuc = lv_paratxt.


          "lv_dntwr = lv_paratxt .
          ls_excel-s20 = '(B)'.
          if  lv_spras ne 'T' and lv_spras is not initial.
            ls_excel-s20 = '(D)'.
          endif.
        endif.
        if  ls_exdtl-dntnc < 0.
          ls_exdtl-dntnc = ls_exdtl-dntnc * - 1.
          lv_webtr = ls_exdtl-dntnc.
          call function 'ZEM_F001_49'   "#EC ARGCHECKED
            exporting
              i_lv_webtr = lv_webtr
              i_frmt  = ls_t039-zfrmt
            importing
              e_sonuc = lv_paratxt.
          lv_dnetnc = lv_paratxt.

        else.

          lv_webtr = ls_exdtl-dntnc.
          call function 'ZEM_F001_49'   "#EC ARGCHECKED
            exporting
              i_lv_webtr = lv_webtr
              i_frmt  = ls_t039-zfrmt
            importing
              e_sonuc = lv_paratxt.
          lv_dnetnc = lv_paratxt.

        endif.


        condense: "lv_dntwr no-gaps,
                  lv_dnetnc no-gaps.

        if ls_exdtl-waers is initial.
          ls_exdtl-waers = lv_upb_typ.
          "lv_dnetwr = lv_dntwr.
        endif.

        ls_excel-s8  =  'Devir Bakiyesi'.
        if  lv_spras ne 'T' and lv_spras is not initial.
          ls_excel-s8  =  'Turnover Balance'.
        endif.
        ls_excel-s18 =  lv_dnetnc.
        concatenate lv_shkzx ls_excel-s18 into ls_excel-s18 .
*        replace all occurences of '.' in ls_excel-s18 with ','.
        ls_excel-s19 =  ls_exdtl-waers.
        ls_excel-s20 =  lv_shkzgx.
        append ls_excel to lt_excel.
        clear: ls_excel.

      endif.

      clear: ls_excel.
      loop at lt_titems into ls_titems.


        lv_shkzx = ''.
        if ls_titems-netnc < 0.
          ls_excel-s20 = '(A)'.
          if  lv_spras ne 'T' and lv_spras is not initial.
            ls_excel-s20 = '(C)'.
          endif.
          lv_shkzx = '-'.
        else.
          ls_excel-s20 = '(B)'.
          if  lv_spras ne 'T' and lv_spras is not initial.
            ls_excel-s20 = '(D)'.
          endif.
        endif.



        if ls_titems-netnc < 0.
          ls_titems-netnc = ls_titems-netnc * -1.
        endif.

        lv_webtr = ls_titems-netnc.
        call function 'ZEM_F001_49'   "#EC ARGCHECKED
          exporting
            i_lv_webtr = lv_webtr
            i_frmt  = ls_t039-zfrmt
          importing
            e_sonuc = lv_paratxt.

        lv_netnc = lv_paratxt.

        if ls_titems-netnc < 0.
*          ls_titems-netwr = ls_titems-netwr * -1.
        endif.

        if ls_titems-netwr < 0.

          clear:lv_webtr.
          ls_titems-netwr = ls_titems-netwr * - 1.
          lv_webtr = ls_titems-netwr.
          call function 'ZEM_F001_49'   "#EC ARGCHECKED
            exporting
              i_lv_webtr = lv_webtr
              i_frmt  = ls_t039-zfrmt
            importing
              e_sonuc = lv_paratxt.

          concatenate '-' lv_paratxt into lv_netwr.

        else.
          lv_webtr = ls_titems-netwr.
          call function 'ZEM_F001_49'   "#EC ARGCHECKED
            exporting
              i_lv_webtr = lv_webtr
              i_frmt  = ls_t039-zfrmt
            importing
              e_sonuc = lv_paratxt.

          lv_netwr  = lv_paratxt.
        endif.



        if ls_titems-bldat <> '10000101'.

*           belge date
          ld_day(2)   = ls_titems-bldat+6(2).
          ld_month(2) = ls_titems-bldat+4(2).
          ld_year(4)  = ls_titems-bldat(4).
          concatenate ld_day ld_month ld_year into lv_datum separated by '.'.
          ls_excel-s1 = lv_datum.
*           kaydet date
          ld_day(2)   = ls_titems-budat+6(2).
          ld_month(2) = ls_titems-budat+4(2).
          ld_year(4)  = ls_titems-budat(4).
          concatenate ld_day ld_month ld_year into lv_datum separated by '.'.
          ls_excel-s2 = lv_datum.
*          belge numarası
          ls_excel-s3 = ls_titems-belnr.
*        ödk
          ls_excel-s4 = ls_titems-umskz.
*        ödk açıklama
          ls_excel-s5 = ls_titems-odktx.
*        belge turu
          ls_excel-s6 = ls_titems-blart.
*        belge turu AÇIKLAA
          ls_excel-s7 = ls_titems-ltext.
*        FATURA NO
          ls_excel-s8 = ls_titems-xblnr.
*       belge baslık metni
          ls_excel-s9 = ls_titems-bktxt.
*         vade
          ls_excel-s10 = ls_titems-pmdat.
*         ana hesap
          ls_excel-s21 = ls_titems-hkont .
*         odeme kosulu
          if ls_t031-zterm = 'X'.
            ls_excel-s22 = ls_titems-zterm .
          endif.

        endif.
*       açıklama
        ls_excel-s11 = ls_titems-text.


        lv_webtr = ls_titems-debit.
        call function 'ZEM_F001_49' "#EC ARGCHECKED
          exporting
            i_lv_webtr = lv_webtr
            i_frmt  = ls_t039-zfrmt
          importing
            e_sonuc = lv_paratxt.


        lv_debit     = lv_paratxt .
        ls_excel-s12 = lv_debit.
        if ls_titems-debit = lc_zero
. clear:ls_excel-s12 . endif.


        ls_excel-s19 = lv_upb_typ.

        if ls_titems-debnc < 0.

          clear:lv_webtr.
          ls_titems-credt = ls_titems-credt * - 1.
          lv_webtr = ls_titems-credt.
          call function 'ZEM_F001_49'   "#EC ARGCHECKED
            exporting
              i_lv_webtr = lv_webtr
              i_frmt  = ls_t039-zfrmt
            importing
              e_sonuc = lv_paratxt.

          concatenate '-' lv_paratxt into lv_credt.

        else.
          lv_webtr = ls_titems-credt.
          call function 'ZEM_F001_49'   "#EC ARGCHECKED
            exporting
              i_lv_webtr = lv_webtr
              i_frmt  = ls_t039-zfrmt
            importing
              e_sonuc = lv_paratxt.

          lv_credt  = lv_paratxt.
        endif.

     " CONSTANTS lc_zero_credt like ls_titems-CREDT value 0.
        ls_excel-s13  = lv_credt.
        if ls_titems-credt = lc_zero. clear:ls_excel-s13 . endif.

        ls_excel-s14  = lv_netwr.

*          CONCATENATE lv_shkzx ls_excel-s14 INTO ls_excel-s14.
        if ls_titems-bldat <> '10000101'.
          ls_excel-s15 = ls_titems-waers.
        endif.


        data lv_debnc type char20.
        if ls_titems-debnc < 0.

          ls_titems-crenc = ls_titems-debnc * - 1.
          lv_webtr = ls_titems-debnc.
          call function 'ZEM_F001_49'   "#EC ARGCHECKED
            exporting
              i_lv_webtr = lv_webtr
              i_frmt  = ls_t039-zfrmt
            importing
              e_sonuc = lv_paratxt.

          concatenate '-' lv_paratxt into lv_debnc.
        else.
          lv_webtr = ls_titems-debnc.
          call function 'ZEM_F001_49'   "#EC ARGCHECKED
            exporting
              i_lv_webtr = lv_webtr
              i_frmt  = ls_t039-zfrmt
            importing
              e_sonuc = lv_paratxt.

          lv_debnc  = lv_paratxt.
        endif.



        ls_excel-s16 = lv_debnc.
           clear:ls_excel-s16 .

        data lv_crenc type char20.
        if ls_titems-crenc < 0.

          ls_titems-crenc = ls_titems-crenc * - 1.
          lv_webtr = ls_titems-crenc.
          call function 'ZEM_F001_49'   "#EC ARGCHECKED
            exporting
              i_lv_webtr = lv_webtr
              i_frmt  = ls_t039-zfrmt
            importing
              e_sonuc = lv_paratxt.

          concatenate '-' lv_paratxt into lv_crenc.
        else.
          lv_webtr = ls_titems-crenc.
          call function 'ZEM_F001_49'   "#EC ARGCHECKED
            exporting
              i_lv_webtr = lv_webtr
              i_frmt  = ls_t039-zfrmt
            importing
              e_sonuc = lv_paratxt.

          lv_crenc  = lv_paratxt.
        endif.

       " CONSTANTS lc_zero_crenc like ls_titems-crenc value 0.

        ls_excel-s17 = lv_crenc.
        if ls_titems-crenc = lc_zero. clear:ls_excel-s17 . endif.
        ls_excel-s18 = lv_netnc.


        concatenate lv_shkzx ls_excel-s18 into ls_excel-s18.
        if ls_titems-netnc = lc_zero. clear:ls_excel-s18 . endif.

        append ls_excel to lt_excel.
        clear: ls_excel.

      endloop.


      describe table lt_senet  lines lv_table_row.
      if lv_table_row > 0 .

        clear: ls_excel.append ls_excel to lt_excel.append ls_excel to lt_excel.
        ls_excel-s1 = 'Senetler'.
        if  lv_spras ne 'T' and lv_spras is not initial.
          ls_excel-s1 = 'Securities'.
        endif.
        append ls_excel to lt_excel.clear: ls_excel.


        ls_excel-s1 = 'Sıra Numarası'.
        ls_excel-s2 = 'Senet Numarası'.
        ls_excel-s3 = 'Vade Tarihi'.
        ls_excel-s4 = 'Tutar'.
        ls_excel-s5 = 'Para Birimi'.
        if  lv_spras ne 'T' and lv_spras is not initial.
          ls_excel-s1 = 'Row number'.
          ls_excel-s2 = 'Number of Bills'.
          ls_excel-s3 = 'Expiry date'.
          ls_excel-s4 = 'Amount'.
          ls_excel-s5 = 'Currency unit'.
        endif.
        append ls_excel to lt_excel.clear: ls_excel.

        loop at lt_senet into ls_senet.

          ls_excel-s1 = ls_senet-seqno.
          ls_excel-s2 = ls_senet-boeno.
          ld_day(2)   = ls_senet-zfbdt+6(2).
          ld_month(2) = ls_senet-zfbdt+4(2).
          ld_year(4)  = ls_senet-zfbdt(4).
          concatenate ld_day ld_month ld_year into lv_datum separated by '.'.
          ls_excel-s3 = lv_datum.
          ls_excel-s4 = ls_senet-seqno.
          ls_excel-s5 = ls_senet-waers.
          append ls_excel to lt_excel.clear: ls_excel.

        endloop.
      endif.

      lv_table_row = 0.
      describe table lt_check  lines lv_table_row.
      if lv_table_row > 0 .

        clear: ls_excel.append ls_excel to lt_excel.append ls_excel to lt_excel.
        ls_excel-s1 = 'Çekler'.
        if  lv_spras ne 'T' and lv_spras is not initial.
          ls_excel-s1 = 'Draft'.
        endif.

        append ls_excel to lt_excel.clear: ls_excel.

        ls_excel-s1 = 'Sıra Numarası'.
        ls_excel-s2 = 'Çek Numarası'.
        ls_excel-s3 = 'Vade Tarihi'.
        ls_excel-s4 = 'Tutar'.
        ls_excel-s5 = 'Para Birimi'.
        if  lv_spras ne 'T' and lv_spras is not initial.
          ls_excel-s1 = 'Row number'.
          ls_excel-s2 = 'Number of Bills'.
          ls_excel-s3 = 'Expiry date'.
          ls_excel-s4 = 'Amount'.
          ls_excel-s5 = 'Currency unit'.
        endif.
        append ls_excel to lt_excel.clear: ls_excel.

        loop at lt_check into ls_check.

          ls_excel-s1 = ls_check-seqno.
          ls_excel-s2 = ls_check-boeno.
          ld_day(2)   = ls_check-zfbdt+6(2).
          ld_month(2) = ls_check-zfbdt+4(2).
          ld_year(4)  = ls_check-zfbdt(4).
          concatenate ld_day ld_month ld_year into lv_datum separated by '.'.
          ls_excel-s3 = lv_datum.
          ls_excel-s4 = ls_check-seqno.
          ls_excel-s5 = ls_check-waers.
          append ls_excel to lt_excel.clear: ls_excel.

        endloop.
      endif.

      loop at lt_excel into ls_excel.
        if lv_waers is not initial.
          concatenate l_line ls_excel-s1
                             ls_excel-s2
                             ls_excel-s3
                             ls_excel-s21
                             ls_excel-s4
                             ls_excel-s5
                             ls_excel-s22
                             ls_excel-s6
                             ls_excel-s7
                             ls_excel-s8
                             ls_excel-s9
                             ls_excel-s10
                             ls_excel-s11
                             ls_excel-s12
                             ls_excel-s13
                             ls_excel-s14
                             ls_excel-s15
                             ls_excel-s16
                             ls_excel-s17
                             ls_excel-s18
                             ls_excel-s19
                             ls_excel-s20 into l_line separated by c_tab.
          concatenate l_line c_cr into l_line.

        else.
          concatenate l_line ls_excel-s1
                   ls_excel-s2
                   ls_excel-s3
                   ls_excel-s21
                   ls_excel-s4
                   ls_excel-s5
                   ls_excel-s22
                   ls_excel-s6
                   ls_excel-s7
                   ls_excel-s8
                   ls_excel-s9
                   ls_excel-s10
                   ls_excel-s11
                   ls_excel-s12
                   ls_excel-s13
                   ls_excel-s15
                   ls_excel-s16
                   ls_excel-s17
                   ls_excel-s18
                   ls_excel-s19
                   ls_excel-s20 into l_line separated by c_tab.
          concatenate l_line c_cr into l_line.
        endif.



      endloop.

      if i_process is initial.
        loop at ltty_maillist into lsty_maillist.
*  Mail işlemleri
          data: begin of lv_docdata,
                  obj_name  type c length 12,
                  obj_descr type c length 50,
                end of lv_docdata,
                lgt_ls_objtxt    type  table of solisti1   with header line. " Message
                "lgt_ls_objpack   type  table of sopcklsti1 with header line. " Packing
               " lgt_ls_reclist   type  table of somlreci1  with header line, " Receipient
             "   lgt_ls_objhead   type  table of solisti1   with header line, " Header
               " lsty_mailsatir type  solisti1.

          concatenate ls_exdtl-name1 'Extract of Account Notice' into lv_docdata-obj_descr separated by space.
          if  lv_spras ne 'T' and lv_spras is not initial.

          endif.


          lv_docdata-obj_name  =  lv_docdata-obj_descr .
*          data: ls_doc_chng   like sodocchgi1,
*                ls_objpack    like sopcklsti1  occurs 0 with header line,
*                ls_objhead    like solisti1    occurs 0 with header line.
**                ls_objtxt     like solisti1    occurs 0 with header line.
*                ls_reclist    like somlreci1   occurs 0 with header line.

         " data  lt_att_content_hex type solix_tab.
        data  lo_send_request type ref to cl_bcs value is initial.
          data: lt_message_body type bcsy_text value is initial,
                "ls_message_body like line of lt_message_body,
                lo_document     type ref to cl_document_bcs value is initial.

         " data: lx_document_bcs type ref to cx_document_bcs value is initial.
          clear:lt_message_body.

         if lgt_ls_objtxt is not INITIAL.
           read table LGT_LS_OBJTXT index 1 into gs_objtxt.
           endif.

          lgt_ls_objtxt-line = lvty_mail_body.
          append lgt_ls_objtxt   to lt_message_body.

          clear:gt_objtxt.
          try.
          class cl_bcs definition load.
          lo_send_request = cl_bcs=>create_persistent( ).
          data : lv_head_txt type so_obj_des.
          lv_head_txt = lv_docdata-obj_descr.
          lo_document = cl_document_bcs=>create_document(  i_type = 'RAW'  i_text = lt_message_body   i_subject =  lv_head_txt ).

          catch cx_bcs into data(lx_bcs).
            message lx_bcs->get_text( ) type 'S' DISPLAY LIKE 'E'.
            endtry.


          data : "lt_asolix         type standard table of solix,
"                 lt_asolix_son     type standard table of solix,
                " ls_asolix_son     type solix,
                 lv_count2         type i,
                 lv_bin_size       type i,
                " lv_type           type soodk-objtp,
                 lt_binary_content type solix_tab,
                 lv_size_kontrol   type so_obj_len,
                " lt_att_head       type soli_tab,
                 lv_size           type so_obj_len.

        try.

          if lv_filetype = 'xls'.

            cl_bcs_convert=>string_to_solix(
            exporting
               iv_string  = l_line
               iv_codepage = '4103'
               iv_add_bom  = 'X'
            importing
              et_solix = lt_binary_content
              ev_size  = lv_size ).

            ev_mail_sonuc = '0'. "Başarısız


            lv_size_kontrol = lv_size / 1024.
            if  lv_size_kontrol < 14000.
              ev_mail_sonuc = '1'.



              describe table lt_split lines lv_count2.
              read  table lt_split index lv_count2 into ls_split.
              "lv_type = ls_split.
             " translate lv_type to upper case.


              data : lv_dosya_name type  c length 50.
                  "   lv_filename2  type string.
"                     lv_text_line  type soli.

              lv_dosya_name = 'Ekstre'.
              "lv_filename2 = 'Ekstre.xlsx'.
            "  concatenate '&SO_FILENAME=' lv_filename2 into lv_text_line.
             " append lv_text_line to lt_att_head.


              lo_document->add_attachment(
                exporting
                  i_attachment_type    = 'xls'
                  i_attachment_subject = lv_dosya_name
                  i_attachment_size    = lv_size
                  i_att_content_hex    = lt_binary_content
*                  i_attachment_header  = lt_att_head
                  ).




            endif.



          elseif   lv_filetype = 'pdf'.

            clear : ev_mail_sonuc.

            data: ls_fm_name      type rs38l_fnam,
                  ls_sf_header type zem_s048_2,
                  lt_sf_table  type zem_tt048_2,
                  ls_sf_table  type zem_s048_2.
                 " lv_count_sf  type i value is initial.

            data: lt_lines    type table of ty_tline,
                  lt_otf      like table of itcoo,
                  "lt_doctab   like table of docs,
                  lv_bin_file type xstring.

            data: ls_output_options     type ssfcompop,
                  ls_control_parameters type ssfctrlop,
                  ls_output             type ssfcrescl,
                  l_devpe             type rspoptype.

            data: lv_s8      type c length 50,
                  lv_s10     type c length 50,
                  lv_s7      type c length 50,
                  lv_s9      type c length 50,
                  lv_s7sum   type n length 15,
                  lv_s9sum   type n length 15,
                  lv_numtemp type n length 15.

            data: lv_filename type c length 50,
                  lt_bin_pdf  like solix occurs 0 with header line.

            if ls_muskod is not initial and ls_satkod is initial.
              ls_sf_header-s4   = 'Müşteri'.

            elseif ls_muskod is initial and ls_satkod is not initial.
              ls_sf_header-s4   = 'Satıcı'.

            endif.

            ls_sf_header-s1   = 'Belge başlığı metni'.
            ls_sf_header-s2   = 'Belge numarası'.
            ls_sf_header-s3   = 'Belge türü'.
            ls_sf_header-s5   = 'Belge tarihi'.
            ls_sf_header-s6   = 'Net vade tarihi'.
            ls_sf_header-s7   = 'Belge PB cinsinden tutar'.
            ls_sf_header-s8   = 'Belge para birimi'.
            ls_sf_header-s9   = 'UP cinsinden tutar'.
            ls_sf_header-s10  = 'Ulusal para birimi'.

            loop at lt_excel assigning <pdf> .
              if sy-tabix < 3.
                continue.
              endif.

              if <pdf> is assigned.
                ls_sf_table-s1  = <pdf>-s9.
                ls_sf_table-s2  = <pdf>-s3.
                ls_sf_table-s3  = <pdf>-s6.

                if ls_muskod is not initial and ls_satkod is initial.
                  ls_sf_table-s4  = ls_muskod.

                elseif ls_muskod is initial and ls_satkod is not initial.
                  ls_sf_table-s4  = ls_satkod.

                endif.
                shift ls_sf_table-s4 left deleting leading '0'.

                ls_sf_table-s5  = <pdf>-s1.
                ls_sf_table-s6  = <pdf>-s10.

                ls_sf_table-s7  = <pdf>-s14.
                lv_numtemp = <pdf>-s14.
                lv_s7sum = lv_s7sum + lv_numtemp.
                clear lv_numtemp.

                ls_sf_table-s8  = <pdf>-s15.
                lv_s8 = <pdf>-s15.

                ls_sf_table-s9  = <pdf>-s18.
                lv_numtemp = <pdf>-s18.
                lv_s9sum = lv_s9sum + lv_numtemp.
                clear lv_numtemp.

                ls_sf_table-s10 = <pdf>-s19.
                lv_s10 = <pdf>-s19.

                append ls_sf_table to lt_sf_table.
                clear ls_sf_table.
              endif.
            endloop.

            lv_s7 = lv_s7sum.
            lv_s9 = lv_s9sum.

            shift lv_s7 left deleting leading '0'.
            shift lv_s9 left deleting leading '0'.

            call function 'SSF_FUNCTION_MODULE_NAME'    "#EC FB_PAR_MIS
              exporting
                ls_formname           = 'ZEM_SF_001'
              importing
                ls_fm_name            = ls_fm_name
              exceptions
                no_form            = 1
                no_function_module = 2
                others             = 3.

            if sy-subrc eq 0.
              try.
                  call function 'SSF_GET_DEVICE_TYPE'   "#EC ARGCHECKED
                    exporting
                      i_language             = 'E'
                    importing
                      e_devpe              = l_devpe
                    exceptions
                      no_language            = 1
                      language_not_installed = 2
                      no_devpe_found       = 3
                      system_error           = 4
                      others                 = 5.

                  ls_output_options-tdprinter     = l_devpe.
                  ls_control_parameters-langu     = 'T'.
                  ls_control_parameters-no_dialog = 'X'.
                  ls_control_parameters-getotf    = 'X'.

                  call function ls_fm_name
                    exporting
                      control_parameters = ls_control_parameters
                      output_options     = ls_output_options
                      user_settings      = space
                      is_header          = ls_sf_header
                      it_pdf             = lt_sf_table
                      iv_s7              = lv_s7
                      iv_s8              = lv_s8
                      iv_s9              = lv_s9
                      iv_s10             = lv_s10
                    importing
                      job_output_info    = ls_output
                    exceptions
                      formatting_error   = 1
                      internal_error     = 2
                      send_error         = 3
                      user_canceled      = 4
                      others             = 5.

                  lt_otf = ls_output-otfdata.

                  if lt_otf is not initial.
                    call function 'CONVERT_OTF'
                      exporting
                        format                = 'PDF'
                        max_linewidth         = 132
                      importing
                        bin_filesize          = lv_bin_size
                        bin_file              = lv_bin_file
                      tables
                        otf                   = lt_otf
                        lines                 = lt_lines
                      exceptions
                        err_max_linewidth     = 1
                        err_format            = 2
                        err_conv_not_possible = 3
                        err_bad_otf           = 4
                        others                = 5.

                  endif.

                  lv_bin_size = lv_bin_size / 1024.
                  clear:ev_mail_sonuc.
                  if lv_bin_file is not initial and lv_bin_size < 14000.
                    ev_mail_sonuc = '1'.

                    lv_filename = 'Ekstre'.

                    call function 'SCMS_XSTRING_TO_BINARY'
                      exporting
                        buffer     = lv_bin_file
                      tables
                        binary_tab = lt_bin_pdf[].

                    lo_document->add_attachment(
                      exporting
                        i_attachment_type    = 'pdf'
                        i_attachment_subject = lv_filename
                        i_att_content_hex    = lt_bin_pdf[] ).
                  endif.

                catch cx_root into data(lo_error).
                  MESSAGE lo_error->GET_TEXT( ) type 'E'.
              endtry.
            endif.
          endif.


           catch cx_root into  data(lx) .
              message lx->GET_TEXT( ) type 'S' DISPLAY LIKE 'E'.
              endtry.


          if ev_mail_sonuc = '1'.

            try.

            data lv_sender type c length 241 .
            lo_send_request->set_document( lo_document ).
            data: lo_sender type ref to if_sender_bcs value is initial.

            lv_sender = ls_t005-sendr .
            lo_sender = cl_cam_address_bcs=>create_internet_address( i_address_string = lv_sender ).
            lo_send_request->set_sender(  exporting  i_sender = lo_sender ).

            data: lo_recipient type ref to if_recipient_bcs value is initial.
            data lv_rescty_mail type c length 241.
            lv_rescty_mail = lsty_maillist-mail.
            lo_recipient = cl_cam_address_bcs=>create_internet_address( lv_rescty_mail ).
            lo_send_request->add_recipient(  exporting    i_recipient = lo_recipient   i_express = 'X'           ).

            lo_send_request->set_send_immediately( 'X' ).
            "data: lv_sent_to_all(1) type c value is initial.
            lo_send_request->send(
                    exporting
                       i_with_error_screen = 'X' ).

            catch cx_root into data(lsx).
              message lsx->GET_TEXT( ) type 'S' DISPLAY LIKE 'E'.
              endtry.



            commit work and wait.
            if sy-subrc is initial.
              free:  gt_objpack, gt_objtxt, gt_reclist.
              clear: lv_docdata,   gt_objtxt, gt_reclist.
            endif.

          endif.
        endloop.

      else.
        e_list = lt_excel.
      endif.

    endif.

  endif.


endfunction.
