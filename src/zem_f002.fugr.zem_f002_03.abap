function zem_f002_03.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_FORMN) TYPE  ZEM_DE_001 OPTIONAL
*"     VALUE(I_GUID) TYPE  SYSUUID_C OPTIONAL
*"     VALUE(I_PARNR) TYPE  PARNR OPTIONAL
*"     VALUE(I_SEQNO) TYPE  SEQNO OPTIONAL
*"     VALUE(I_STATU) TYPE  ZEM_DE_023 OPTIONAL
*"     VALUE(IV_NETWR) TYPE  STRING OPTIONAL
*"     VALUE(IV_WAERS) TYPE  STRING OPTIONAL
*"     VALUE(I_REASN) TYPE  CHAR255 OPTIONAL
*"     VALUE(I_DCOUN) TYPE  ZEM_DE_025 OPTIONAL
*"     VALUE(I_PAGEREQUEST) TYPE  STRING OPTIONAL
*"     VALUE(I_EXBUDAT) TYPE  CHAR10 OPTIONAL
*"     VALUE(I_EXBUDAT2) TYPE  CHAR10 OPTIONAL
*"     VALUE(I_EXWAERS) TYPE  WAERS OPTIONAL
*"     VALUE(I_RPLYN) TYPE  ZEM_T010-RPLYN OPTIONAL
*"     VALUE(IV_IPADR) TYPE  IPADDRESS OPTIONAL
*"     VALUE(I_FIELDS) TYPE  TIHTTPNVP OPTIONAL
*"     VALUE(I_REMOTE_IP) TYPE  STRING OPTIONAL
*"     VALUE(IV_CLIENT_IP) TYPE  STRING OPTIONAL
*"     VALUE(IV_UNAME) TYPE  STRING OPTIONAL
*"     VALUE(IT_FIELDS) TYPE  TIHTTPNVP OPTIONAL
*"  EXPORTING
*"     VALUE(E_NETWR) TYPE  CHAR20
*"     VALUE(E_WAERS) TYPE  WAERS
*"     VALUE(E_RESPONSEAJAX) TYPE  STRING
*"     VALUE(E_MINFO) TYPE  ZEM_TT015
*"     VALUE(E_SUBRC) TYPE  SY-SUBRC
*"     VALUE(E_INVDTLBF) TYPE  ZEM_TT005
*"     VALUE(E_ACCDTL) TYPE  ZEM_S022
*"     VALUE(E_SIRKOD) TYPE  BUKRS
*"     VALUE(E_MUSKOD) TYPE  KUNNR
*"     VALUE(E_SATKOD) TYPE  LIFNR
*"     VALUE(E_INVDTL) TYPE  ZEM_TT005
*"     VALUE(E_T003) TYPE  ZEM_T003
*"     VALUE(E_EXTRELIST) TYPE  ZEM_TT043
*"----------------------------------------------------------------------
  types :begin of ty_bpid_cari,
           kunnr type kunnr,
           lifnr type lifnr,
           stcd2 type stcd2,
         end of ty_bpid_cari.

  types  : begin of t_c ,
             waers type waers,
             wrbtr type wrbtr,
             lwaer type waers,
             dmbtr type dmbtr,
           end of t_c .

  types :begin of ty_bpid_accno,
           accno type kunnr,
           stcd2 type stcd2,
         end of ty_bpid_accno.

  data : begin of ls_mumskz,
           mumsk type zem_de_037,
           umscs type xfeld,
           sitms type zem_de_040,
           oitms type zem_de_041,
           kitms type zem_de_063,
           litms type zem_de_064,
         end of ls_mumskz.

         types: BEGIN OF ty_text_line,
           tdformat type tdformat,
           tdline type tdline,
           END OF ty_text_line.

           types tt_text_line type STANDARD TABLE OF ty_text_line WITH DEFAULT KEY.

           types: BEGIN OF ty_t003t,
             blart type blart,
             ltext type c length 50,
             END OF ty_t003t.


*  data : begin of ls_stcd2,
*           kunnr type kunnr,
*           lifnr type lifnr,
*         end of ls_stcd2.

  data : lv_netnc(16)       type c,
         lv_subrc           type sy-subrc,
"         lv_sbrc            type sy-subrc,
         ls_minfo           type zem_s010,
         lv_str1            type string,
         lv_str2            type string,
         lv_str3            type string,
         lv_count           type i,
         lv_dntam(16)       type c,
"         lv_dnetm(16)       type c,
         lv_wtamn(16)       type c,
         lv_wtxam(16)       type c,
         lv_wntam(16)       type c,
         ls_t035            type zem_t035,
         lv_dtamn(16)       type c,
         lv_dtxam(16)       type c,
         lv_dntams(16)      type c,
         lv_wtamns(16)      type c,
         lv_wtxams(16)      type c,
         lv_wntams(16)      type c,
         lv_dtamns(16)      type c,
         lv_dtxams(16)      type c,
         "lv_invcn(16)       type c,
         lv_spras           type char1 value 'T',
         lv_land1           type land1,
"         lv_kdate           type char10,
"         lv_keydate            type datum,
"         lv_xdetail            type xfeld,
"         ls_s001            type zem_s001,
"         lt_s001            type zem_tt001,
"         ls_s002            type zem_s001,
"         lt_s002            type zem_tt001,
         ls_s016            type zem_s016,
         lt_s016            type zem_tt016,
         lv_bldat           type char10,
"         lv_cpudt           type char10,
"         lv_guid            type guid_32,
"         lv_umscs           type xfeld,
         lv_extrx           type xfeld,
         lv_frmdt           type bapi3008-from_date,
         lv_tdate           type bapi3008-to_date,
"         lv_kunnr           type kunnr,
"         lv_lifnr           type lifnr,
         ls_ccds            type string,
         lv_index           type char10,
         lv_denetim         type c,
         lv_tabix           type i,
         ls_t005            type zem_t005,
         lt_split           type table of string,
         ls_split           type string,
         ls_titems          type zem_s026,
         lt_titems          type zem_tt025,
         ls_exdtl           type zem_s027,
         lt_t003t           type STANDARD TABLE OF ty_t003t,
         ls_t003t           type ty_t003t,
         ls_t003            type zem_t003,
         ls_t010            type zem_t010,
         lv_accno           type zem_de_020,
"         lv_bukrs           type bukrs,
         ls_invdtl          type zem_s005,
         lv_shtxt           type string,
         lv_shkzx           type char1,
         lv_shkzxt          type char1,
"         ls_t001            type zem_t001,
"         lt_t001            like table of ls_t001,
         lv_debtx           type baltmsg,
         lv_cretx           type baltmsg,
"         ls_items           type bapi3008_2,
"         lt_items           like table of ls_items,
"         ls_itms            type bapi3007_2,
"         lt_itms            like table of ls_itms,
         lv_debit(16)       type c,
         lv_credt(16)       type c,
         lv_debnc(16)       type c,
         lv_crenc(16)       type c,
         lv_dnetwr(16)      type c,
         lv_dnetnc(16)      type c,
"         lv_shkzg           type shkzg,
         lv_shkzgx          type char3,
         lv_budat           type char10,
        " lv_name1              type text100,
         lv_serializer     type ref to ZCL_CL_JSON_SERIALIZER,
         ls_fields          type ihttpnvp,
         lt_kunnr           type standard table of ty_bpid_cari,
         ls_kunnr           type  ty_bpid_cari,
         lt_lifnr           type standard table of ty_bpid_cari,
         ls_lifnr           type  ty_bpid_cari,
         lt_bpid_accno      type standard table of ty_bpid_accno,
         ls_bpid_accno      type ty_bpid_accno,
         lt_titems_bpid_ven type zem_tt025,
         ls_keyblnc_bpid    type bapi3008_3,
        " lv_etext_bpid      type text255,
         lt_check_bpid      type standard table of zem_s031,
         lt_senet_bpid      type standard table of zem_s031,
         lt_check           type standard table of zem_s031,
         lt_senet           type standard table of zem_s031,
         "lv_etext           type text255,
         lv_check           type string,
         lv_senet           type string,
"         lv_begda           type begda,
"         lv_endda           type endda,
         lt_toplam          type tt_text_line,
         lt_toplam_bpid     type tt_text_line,
         lt_keyblnc         type zem_tt047,
         lt_keyblnc_bpid    type zem_tt047,
         ls_exdtl_bpid      type zem_s027,
         lv_lpix            type sy-tabix,
         ls_rtitems         type zem_s026,
         ls_t_c             type t_c,
         lt_c               type standard table of t_c,
         lv_try             type p decimals 2,
         lv_oitems          type xfeld,
         ls_t039            type zem_t039,
         lv_webtr           type webtr,
         lv_webtr_txt       type char20,
         lv_crenc_txt       type char20,
         lv_debnc_txt       type char20,
         lv_netwr_txt       type char20,
         lv_credt_txt       type char20,
         lv_debit_txt       type char20,
         lv_netnc_txt       type char20.


  if iv_client_ip is not initial.
    iv_ipadr = iv_client_ip.
  else.
    iv_ipadr = i_remote_ip.
  endif.


  translate i_exwaers to upper case.
  select accno from zem_t003 into lv_accno up to 1 rows  where formn eq i_formn and seqno eq i_seqno.  "#EC CI_NOORDER
  endselect.



  if lv_accno is not initial.
  SELECT SINGLE
       Country
  FROM I_Customer
  WHERE Customer = @lv_accno
  INTO @lv_land1.
    if lv_land1 is initial.
      SELECT SINGLE Country
  FROM I_Supplier
  WHERE Supplier = @lv_accno
  INTO @lv_land1.
    endif.
    if lv_land1 is not initial.
      if lv_land1 eq 'TR'.
        lv_spras = 'TR'.
      else.
        lv_spras = 'EN'.
      endif.
    endif.
  endif.


  if i_pagerequest eq 'confirm'.

    e_netwr = iv_netwr.
    e_waers = iv_waers.

    replace all occurrences of cl_abap_char_utilities=>horizontal_tab in i_reasn with space.
    replace all occurrences of cl_abap_char_utilities=>newline        in i_reasn with space.
    replace all occurrences of cl_abap_char_utilities=>cr_lf          in i_reasn with space.
    replace all occurrences of cl_abap_char_utilities=>horizontal_tab in i_reasn with space.
    replace all occurrences of cl_abap_char_utilities=>newline        in i_reasn with space.
    replace all occurrences of cl_abap_char_utilities=>cr_lf          in i_reasn with space.

    replace all occurrences of cl_abap_char_utilities=>horizontal_tab in i_dcoun with space.
    replace all occurrences of cl_abap_char_utilities=>newline        in i_dcoun with space.
    replace all occurrences of cl_abap_char_utilities=>cr_lf          in i_dcoun with space.
    replace all occurrences of cl_abap_char_utilities=>horizontal_tab in i_dcoun with space.
    replace all occurrences of cl_abap_char_utilities=>newline        in i_dcoun with space.
    replace all occurrences of cl_abap_char_utilities=>cr_lf          in i_dcoun with space.

    replace all occurrences of cl_abap_char_utilities=>horizontal_tab in i_rplyn with space.
    replace all occurrences of cl_abap_char_utilities=>newline        in i_rplyn with space.
    replace all occurrences of cl_abap_char_utilities=>cr_lf          in i_rplyn with space.
    replace all occurrences of cl_abap_char_utilities=>horizontal_tab in i_rplyn with space.
    replace all occurrences of cl_abap_char_utilities=>newline        in i_rplyn with space.
    replace all occurrences of cl_abap_char_utilities=>cr_lf          in i_rplyn with space.

*begin SAPECC-454 cbastaci 19.02.2018
    move i_rplyn to ls_ccds.
    call function 'ZEM_F001_33'
      changing
        c_utf8 = ls_ccds.
    move ls_ccds to i_rplyn.
    clear ls_ccds.


    if i_rplyn is initial.
      i_rplyn = iv_uname.
    endif.

    move i_reasn to ls_ccds.
    call function 'ZEM_F001_33'
      changing
        c_utf8 = ls_ccds.
    move ls_ccds to i_reasn.

***  lv_uname = request->get_form_field('uname').
    read table it_fields into ls_fields with  key name = 'denetim'. "#EC CI_STDSEQ
    lv_denetim =  ls_fields-value.clear: ls_fields.


    call function 'ZEM_F001_08'
      exporting
        i_formn   = i_formn
        i_guuid   = i_guid
        i_parnr   = i_parnr
        i_seqno   = i_seqno
        i_statu   = i_statu
        i_netwr   = e_netwr
        i_waers   = e_waers
        i_reasn   = i_reasn
        i_dcoun   = i_dcoun
        i_ipadr   = iv_ipadr
        i_rplyn   = i_rplyn
        t_fields  = it_fields
        i_denetim = lv_denetim
      importing
        e_subrc   = lv_subrc.

    select bukrs from zem_t003 into e_sirkod up to 1 rows  where formn eq i_formn   and seqno eq i_seqno.endselect.  "#EC CI_NOORDER
    select single tplmx from zem_t005 into ls_t005 where  bukrs = e_sirkod.

    data lt_t003 type standard table of zem_t003.
    select * from zem_t003 into table lt_t003 where  formn = i_formn and  seqno = i_seqno. "#EC CI_ALL_FIELDS_NEEDED
    loop at lt_t003 into ls_t003.  "#EC CI_NOORDER
      if ls_t003-mtype = '01' or ls_t003-mtype = '02'.
        data : lv_query(100), lv_index_(1).
        lv_index_ =  sy-tabix - 1.

        select zfrmt from zem_t039 into ls_t039 where bukrs = e_sirkod and mtype = ls_t003-mtype.  "#EC CI_NOORDER
        endselect.

        clear:lv_query,ls_fields.
        concatenate 'rejbk[' lv_index_ '][netdr]' into   lv_query.
        read table it_fields into ls_fields with key name = lv_query. "#EC CI_STDSEQ
        ls_t003-shkzgr = ls_fields-value.


        clear:lv_query,ls_fields.
        concatenate 'rejbk[' lv_index_ '][nettr]' into   lv_query.
        read table it_fields into ls_fields with key name = lv_query. "#EC CI_STDSEQ


        if ls_fields-value is not initial .
          clear:lv_webtr,lv_webtr_txt.
          condense ls_fields-value no-gaps.
***          replace all occurrences of ' ' in ls_fields-value with space.
          lv_webtr_txt = ls_fields-value.
          call function 'ZEM_F001_49'
            exporting
              i_webtr_txt = lv_webtr_txt
              i_frmt      = ls_t039-zfrmt
            importing
              e_webtr     = lv_webtr.

          ls_t003-nettr2 = lv_webtr.
        endif .
*
*        call function 'HRCM_STRING_TO_AMOUNT_CONVERT'
*          exporting
*            string              = ls_fields-value
*            decimal_separator   = ','
*            thousands_separator = '.'
*            waers               = 'TRY'
*          importing
*            betrg               = ls_t003-nettr2.


        clear:lv_query,ls_fields.
        concatenate 'rejbk[' lv_index_ '][netwr]' into   lv_query.
        read table it_fields into ls_fields with key name = lv_query. "#EC CI_STDSEQ
***        call function 'HRCM_STRING_TO_AMOUNT_CONVERT'
***          exporting
***            string              = ls_fields-value
***            decimal_separator   = ','
***            thousands_separator = '.'
***            waers               = 'TRY'
***          importing
***            betrg               = ls_t003-netwr2.


        if ls_fields-value is not initial .
        clear:lv_webtr,lv_webtr_txt.
        condense ls_fields-value no-gaps.
***        replace all occurrences of ' ' in ls_fields-value with space.
        lv_webtr_txt = ls_fields-value.
        call function 'ZEM_F001_49'
          exporting
            i_webtr_txt = lv_webtr_txt
            i_frmt      = ls_t039-zfrmt
          importing
            e_webtr     = lv_webtr.

        ls_t003-netwr2 = lv_webtr.
        endif .



        modify zem_t003 from ls_t003.

      endif.
    endloop.
*    endif.


    e_responseajax = lv_subrc.

  elseif i_pagerequest eq 'eimza'.

    data : lv_mstat type zem_t003-mstat.

    clear:ls_t010.
    select mstat from zem_t003 into lv_mstat up to 1 rows where formn = i_formn and seqno = i_seqno.  "#EC CI_NOORDER
    endselect.
    if lv_mstat = '3' or lv_mstat = '2' .
      select * from zem_t010 into ls_t010 up to 1 rows "#EC CI_ALL_FIELDS_NEEDED
            where formn eq i_formn
              and seqno eq i_seqno
              and parnr eq i_parnr.  "#EC CI_NOORDER
      endselect.

      if ls_t010-eimza eq '1'.

      else.
        ls_t010-eimza = '2'.
        modify zem_t010 from ls_t010.
      endif.

    endif.


  elseif i_pagerequest eq 'errorcontact'.

    e_responseajax = '1'.

  elseif i_pagerequest eq 'confirmMail'.

    call function 'ZEM_F001_11'
      exporting
        i_parnr = i_parnr
        i_guuid = i_guid
        i_formn = i_formn
        i_seqno = i_seqno
        i_spras = lv_spras
      importing
        e_subrc = lv_subrc.

    e_responseajax = lv_subrc.

  elseif i_pagerequest eq 'oldPeriodRec'.

    call function 'ZEM_F001_16'
      exporting
        i_formn = i_formn
        i_guuid = i_guid
        i_seqno = i_seqno
        i_parnr = i_parnr
        i_spras = lv_spras
      tables
        e_minfo = e_minfo.

    select textl from zem_t001 into lv_debtx up to 1 rows where spras eq lv_spras  and seqnr eq 152.  "#EC CI_NOORDER
    endselect.

    select textl from zem_t001 into lv_cretx up to 1 rows where spras eq lv_spras  and seqnr eq 153.  "#EC CI_NOORDER
    endselect.

    describe table e_minfo lines lv_count.

    loop at  e_minfo into ls_minfo.  "#EC CI_NESTED

      replace all occurrences of cl_abap_char_utilities=>horizontal_tab in ls_minfo-appnm with space.
      replace all occurrences of cl_abap_char_utilities=>newline        in ls_minfo-appnm with space.
      replace all occurrences of cl_abap_char_utilities=>cr_lf          in ls_minfo-appnm with space.
      replace all occurrences of cl_abap_char_utilities=>horizontal_tab in ls_minfo-appnm with space.
      replace all occurrences of cl_abap_char_utilities=>newline        in ls_minfo-appnm with space.
      replace all occurrences of cl_abap_char_utilities=>cr_lf          in ls_minfo-appnm with space.

      if ls_minfo-mtype eq '03' or ls_minfo-mtype eq '04'.

        if lv_count ne sy-tabix.

          concatenate lv_str1
                              '{"formn":"'  ls_minfo-formn
                              '","sdate":"' ls_minfo-sdate
                              '","perio":"' ls_minfo-perio
                              '","gjahr":"' ls_minfo-gjahr
                              '","mtype":"' ls_minfo-mtype
                              '","mtext":"' ls_minfo-mtext
                              '","netwr":"' ls_minfo-netwr
                              '","dcoun":"' ls_minfo-dcoun
                              '","waers":"' ls_minfo-waers
                              '","mstat":"' ls_minfo-mstat
                              '","mstxt":"' ls_minfo-mstxt
                              '","appdt":"' ls_minfo-appdt
                              '","appuz":"' ls_minfo-appuz
                              '","appnm":"' ls_minfo-appnm
                              '","apprs":"' ls_minfo-apprs
                              '","appnt":"' ls_minfo-appnt
                              '","appwr":"' ls_minfo-appwr
                              '","appdc":"' ls_minfo-appdc '"},' into lv_str1.
        else.

          concatenate lv_str1
                              '{"formn":"'  ls_minfo-formn
                              '","sdate":"' ls_minfo-sdate
                              '","perio":"' ls_minfo-perio
                              '","gjahr":"' ls_minfo-gjahr
                              '","mtype":"' ls_minfo-mtype
                              '","mtext":"' ls_minfo-mtext
                              '","netwr":"' ls_minfo-netwr
                              '","dcoun":"' ls_minfo-dcoun
                              '","waers":"' ls_minfo-waers
                              '","mstat":"' ls_minfo-mstat
                              '","mstxt":"' ls_minfo-mstxt
                              '","appdt":"' ls_minfo-appdt
                              '","appuz":"' ls_minfo-appuz
                              '","appnm":"' ls_minfo-appnm
                              '","apprs":"' ls_minfo-apprs
                              '","appnt":"' ls_minfo-appnt
                              '","appwr":"' ls_minfo-appwr
                              '","appdc":"' ls_minfo-appdc '"}' into lv_str1.
        endif.

      else.

        if ls_minfo-shkzg eq 'H' and ls_minfo-netwr ne '0'.
          lv_shtxt = lv_cretx.
          lv_shkzx = '-'.
        elseif ls_minfo-shkzg eq 'S' and ls_minfo-netwr ne '0'.
          lv_shtxt = lv_debtx.
          lv_shkzx = ''.
        endif.

        if lv_count ne sy-tabix.

          concatenate lv_str1 '{"formn":"'  ls_minfo-formn
                              '","sdate":"' ls_minfo-sdate
                              '","perio":"' ls_minfo-perio
                              '","gjahr":"' ls_minfo-gjahr
                              '","budat":"' ls_minfo-budat
                              '","shkzg":"' ls_minfo-shkzg
                              '","shtxt":"' lv_shtxt
                              '","shkzx":"' lv_shkzx
                              '","budat":"' ls_minfo-budat
                              '","mtype":"' ls_minfo-mtype
                              '","mtext":"' ls_minfo-mtext
                              '","netwr":"' ls_minfo-netwr
                              '","dcoun":"' ls_minfo-dcoun
                              '","waers":"' ls_minfo-waers
                              '","mstat":"' ls_minfo-mstat
                              '","mstxt":"' ls_minfo-mstxt
                              '","appdt":"' ls_minfo-appdt
                              '","appuz":"' ls_minfo-appuz
                              '","appnm":"' ls_minfo-appnm
                              '","apprs":"' ls_minfo-apprs
                              '","appnt":"' ls_minfo-appnt
                              '","appwr":"' ls_minfo-appwr
                              '","appdc":"' ls_minfo-appdc '"},' into lv_str1.
        else.

          concatenate lv_str1 '{"formn":"'  ls_minfo-formn
                              '","sdate":"' ls_minfo-sdate
                              '","perio":"' ls_minfo-perio
                              '","gjahr":"' ls_minfo-gjahr
                              '","budat":"' ls_minfo-budat
                              '","shkzg":"' ls_minfo-shkzg
                              '","shtxt":"' lv_shtxt
                              '","shkzx":"' lv_shkzx
                              '","mtype":"' ls_minfo-mtype
                              '","mtext":"' ls_minfo-mtext
                              '","netwr":"' ls_minfo-netwr
                              '","dcoun":"' ls_minfo-dcoun
                              '","waers":"' ls_minfo-waers
                              '","mstat":"' ls_minfo-mstat
                              '","mstxt":"' ls_minfo-mstxt
                              '","appdt":"' ls_minfo-appdt
                              '","appuz":"' ls_minfo-appuz
                              '","appnm":"' ls_minfo-appnm
                              '","apprs":"' ls_minfo-apprs
                              '","appnt":"' ls_minfo-appnt
                              '","appwr":"' ls_minfo-appwr
                              '","appdc":"' ls_minfo-appdc '"}' into lv_str1.
        endif.

      endif.

    endloop.

    if lv_str1 is not initial.
      concatenate  '[' lv_str1 ']' into e_responseajax.
    else.
      e_responseajax = ''.
    endif.

    clear lv_count.

  elseif i_pagerequest = 'getInvoiceDetail'.

    clear : e_invdtl[] , e_invdtl .

    call function 'ZEM_F001_23'
      exporting
        i_formn = i_formn
        i_guuid = i_guid
        i_parnr = i_parnr
        i_seqno = i_seqno
      importing
        e_subrc = e_subrc.

    check e_subrc ne 1 .

    select  * from zem_t003 into ls_t003 up to 1 rows where formn eq i_formn and seqno eq i_seqno.endselect.  "#EC CI_NOORDER

    e_t003 = ls_t003.

   SELECT SINGLE
       Customer
  FROM I_Customer
  INTO @lv_accno
  WHERE TaxNumber2 = @ls_t003-stcd2.


      if lv_accno is not initial.

        call function 'ZEM_F001_05'
          exporting
            i_mtype  = ls_t003-mtype
            i_bukrs  = ls_t003-bukrs
            i_gjahr  = ls_t003-gjahr
            i_perio  = ls_t003-perio
            i_stcd2  = ls_t003-stcd2
            i_accno  = lv_accno
          tables
            e_detail = e_invdtlbf.

        append lines of e_invdtlbf to e_invdtl.

      endif.

      clear : e_invdtlbf[],
              lv_accno.



    if sy-subrc ne 0 .

     SELECT SINGLE
       Customer
  FROM I_Customer
  WHERE TaxNumber1 = @ls_t003-stcd2
    AND TaxNumber2 IS INITIAL
  INTO @lv_accno.

        if lv_accno is not initial.

          call function 'ZEM_F001_05'
            exporting
              i_mtype  = ls_t003-mtype
              i_bukrs  = ls_t003-bukrs
              i_gjahr  = ls_t003-gjahr
              i_perio  = ls_t003-perio
              i_stcd2  = ls_t003-stcd2
              i_accno  = lv_accno
            tables
              e_detail = e_invdtlbf.

          append lines of e_invdtlbf to e_invdtl.

        endif.

        clear : e_invdtlbf[],
                lv_accno.



    endif .

  SELECT SINGLE
       Supplier
  FROM I_Supplier
  WHERE TaxNumber2 = @ls_t003-stcd2
  INTO @lv_accno.

      if lv_accno is not initial.

        call function 'ZEM_F001_05'
          exporting
            i_mtype  = ls_t003-mtype
            i_bukrs  = ls_t003-bukrs
            i_gjahr  = ls_t003-gjahr
            i_perio  = ls_t003-perio
            i_stcd2  = ls_t003-stcd2
            i_accno  = lv_accno
          tables
            e_detail = e_invdtlbf.

        append lines of e_invdtlbf to e_invdtl.

      endif.

      clear: e_invdtlbf[], lv_accno.



    if sy-subrc ne 0 .

     SELECT SINGLE
       Supplier
  FROM I_Supplier
  WHERE TaxNumber1 = @ls_t003-stcd2
    AND TaxNumber2 = @space
  INTO @lv_accno.

        if lv_accno is not initial.

          call function 'ZEM_F001_05'
            exporting
              i_mtype  = ls_t003-mtype
              i_bukrs  = ls_t003-bukrs
              i_gjahr  = ls_t003-gjahr
              i_perio  = ls_t003-perio
              i_stcd2  = ls_t003-stcd2
              i_accno  = lv_accno
            tables
              e_detail = e_invdtlbf.

          append lines of e_invdtlbf to e_invdtl.

        endif.

        clear : e_invdtlbf[],
                lv_accno.



    endif .

    if sy-subrc ne 0 or e_invdtlbf[] is initial .

      select  accno from zem_t050 into lv_accno up to 1 rows where stcd2 eq ls_t003-stcd2 .endselect.  "#EC CI_NOORDER

      if lv_accno is not initial.

        call function 'ZEM_F001_05'
          exporting
            i_mtype  = ls_t003-mtype
            i_bukrs  = ls_t003-bukrs
            i_gjahr  = ls_t003-gjahr
            i_perio  = ls_t003-perio
            i_stcd2  = ls_t003-stcd2
            i_accno  = lv_accno
          tables
            e_detail = e_invdtlbf.

        append lines of e_invdtlbf to e_invdtl.

      endif.

      clear : e_invdtlbf[],
              lv_accno .


    endif .

    sort e_invdtl by bukrs belnr gjahr .
    delete adjacent duplicates from e_invdtl comparing bukrs belnr gjahr. "#EC NEEDED

    describe table e_invdtl lines lv_count.

    if lv_count eq 0.

      move ls_t003-stcd2 to lv_accno.
      call function 'CONVERSION_EXIT_ALPHA_INPUT'
        exporting
          input  = lv_accno
        importing
          output = lv_accno.

      call function 'ZEM_F001_05'
        exporting
          i_mtype  = ls_t003-mtype
          i_bukrs  = ls_t003-bukrs
          i_gjahr  = ls_t003-gjahr
          i_perio  = ls_t003-perio
          i_stcd2  = ls_t003-stcd2
          i_accno  = lv_accno
        tables
          e_detail = e_invdtlbf.

      append lines of e_invdtlbf to e_invdtl.

    endif.


    sort e_invdtl.
    delete adjacent duplicates from e_invdtl comparing all fields. "#EC NEEDED
    describe table e_invdtl lines lv_count.

    loop at  e_invdtl into ls_invdtl.  "#EC CI_NESTED

      replace all occurrences of cl_abap_char_utilities=>horizontal_tab in ls_invdtl-name1 with space.
      replace all occurrences of cl_abap_char_utilities=>newline        in ls_invdtl-name1 with space.
      replace all occurrences of cl_abap_char_utilities=>cr_lf          in ls_invdtl-name1 with space.
      replace all occurrences of cl_abap_char_utilities=>horizontal_tab in ls_invdtl-name1 with space.
      replace all occurrences of cl_abap_char_utilities=>newline        in ls_invdtl-name1 with space.
      replace all occurrences of cl_abap_char_utilities=>cr_lf          in ls_invdtl-name1 with space.

      lv_dntam  = ls_invdtl-dntam.
      lv_dntams = ls_invdtl-dntams.
      lv_wtamn  = ls_invdtl-wtamn.
      lv_wtamns = ls_invdtl-wtamns.
      lv_wtxam  = ls_invdtl-wtxam.
      lv_wtxams = ls_invdtl-wtxams.
      lv_wntam  = ls_invdtl-wntam.
      lv_wntams = ls_invdtl-wntams.
      lv_dtamn  = ls_invdtl-dtamn.
      lv_dtamns = ls_invdtl-dtamns.
      lv_dtxam  = ls_invdtl-dtxam.
      lv_dtxams = ls_invdtl-dtxams.

      condense :  lv_dntam  no-gaps,
                  lv_wtamn  no-gaps,
                  lv_wtxam  no-gaps,
                  lv_wntam  no-gaps,
                  lv_dtamn  no-gaps,
                  lv_dtxam  no-gaps.

      if lv_count ne sy-tabix.
        concatenate lv_str1 '{"bukrs":"'      ls_invdtl-bukrs
                           '","gjahr":'       ls_invdtl-gjahr
                           ',"perio":"'       ls_invdtl-perio
                           '","btype":"'      ls_invdtl-btype
                           '","bldat":"'      ls_invdtl-bldat
                           '","waers":"'      ls_invdtl-waers
                           '","accno":"'      ls_invdtl-accno
                           '","lv_name1":"'      ls_invdtl-name1
                           '","land1":"'      ls_invdtl-land1
                           '","stcd1":"'      ls_invdtl-stcd1
                           '","stcd2":"'      ls_invdtl-stcd2
                           '","cpudt":"'      ls_invdtl-cpudt
                           '","xblnr":"'      ls_invdtl-xblnr
                           '","wtamns":"'     lv_wtamns
                           '","wtamn":'       lv_wtamn
                           ',"wtxams":"'      lv_wtxams
                           '","wtxam":'       lv_wtxam
                           ',"wntams":"'      lv_wntams
                           '","wntam":'       lv_wntam
                           ',"dtamns":"'      lv_dtamns
                           '","dtamn":'       lv_dtamn
                           ',"dtxams":"'      lv_dtxams
                           '","dtxam":'       lv_dtxam
                           ',"dntams":"'      lv_dntams
                           '","dntam":'       lv_dntam'},' into lv_str1.

      else.
        concatenate lv_str1 '{"bukrs":"'      ls_invdtl-bukrs
                           '","gjahr":'       ls_invdtl-gjahr
                           ',"perio":"'       ls_invdtl-perio
                           '","btype":"'      ls_invdtl-btype
                           '","bldat":"'      ls_invdtl-bldat
                           '","waers":"'      ls_invdtl-waers
                           '","accno":"'      ls_invdtl-accno
                           '","lv_name1":"'      ls_invdtl-name1
                           '","land1":"'      ls_invdtl-land1
                           '","stcd1":"'      ls_invdtl-stcd1
                           '","stcd2":"'      ls_invdtl-stcd2
                           '","cpudt":"'      ls_invdtl-cpudt
                           '","xblnr":"'      ls_invdtl-xblnr
                           '","wtamns":"'     lv_wtamns
                           '","wtamn":'       lv_wtamn
                           ',"wtxams":"'      lv_wtxams
                           '","wtxam":'       lv_wtxam
                           ',"wntams":"'      lv_wntams
                           '","wntam":'       lv_wntam
                           ',"dtamns":"'      lv_dtamns
                           '","dtamn":'       lv_dtamn
                           ',"dtxams":"'      lv_dtxams
                           '","dtxam":'       lv_dtxam
                           ',"dntams":"'      lv_dntams
                           '","dntam":'       lv_dntam'}' into lv_str1.
      endif.
      clear : lv_wntam.

    endloop.

    concatenate  '[' lv_str1 ']' into e_responseajax.

  elseif i_pagerequest eq 'caridetailrequest'.

    clear:ls_t003.

    select
      ACCNO
BPIDV
BUDAT
BUKRS
KDAT1
KITMS
LITMS
MTYPE
MUMSK
OITMS
SITMS
STCD2
UMSCS from zem_t003 into CORRESPONDING FIELDS OF ls_t003  up to 1 rows  where seqno eq i_seqno and formn eq i_formn.  "#EC CI_NOORDER
    endselect.

    move-corresponding ls_t003 to e_accdtl.
    move-corresponding ls_t003 to ls_mumskz.

    clear: ls_s016,
           lt_split.

    if ls_mumskz-mumsk is not initial  .

      split ls_mumskz-mumsk  at '|-|'  into table lt_split.

      loop at  lt_split into ls_split .  "#EC CI_NESTED
        ls_s016-sign = 'I'.
        ls_s016-option = ls_split+1(2).
        ls_s016-low = ls_split+0(1).
        if ls_s016-option eq 'BT'.
          ls_s016-high = ls_split+3(1).
        endif.
        append ls_s016 to lt_s016  .
      endloop.
      clear ls_s016.
**********************************************************************
      if ls_mumskz-sitms eq 'X' .
        ls_s016-sign = 'I'.
        ls_s016-option = ls_split+1(2).
        ls_s016-low = space .
        append ls_s016 to lt_s016  .
      endif .
**********************************************************************
    endif.


    lv_extrx = 'X'.

    if i_exbudat is not initial.
      concatenate i_exbudat+6(4) i_exbudat+3(2) i_exbudat+0(2) into lv_frmdt.
    else.
      lv_frmdt = '19700101'.
    endif.

    if i_exbudat2 is not initial.
      concatenate i_exbudat2+6(4) i_exbudat2+3(2) i_exbudat2+0(2) into lv_tdate.
    else.
      lv_tdate = '99990101'.
    endif.


     select zfrmt from zem_t039 into ls_t039 where bukrs = e_accdtl-bukrs and mtype = e_accdtl-mtype.  "#EC CI_NOORDER
       endselect.


    if e_accdtl-mtype eq '01'."or s_accdtl-mtype eq '08' .

      e_sirkod = e_accdtl-bukrs.
      select language from i_customer
         where customer = @e_accdtl-accno
        into @lv_spras.  "#EC CI_NOORDER
        ENDSELECT.

      call function 'ZEM_F001_30'
        exporting
          i_bukrs    = e_accdtl-bukrs
          i_kunnr    = e_accdtl-accno
          i_umskz    = lt_s016
          i_datefrom = lv_frmdt
          i_dateto   = lv_tdate
          i_waers    = i_exwaers
          i_umscs    = ls_mumskz-umscs
          i_extrx    = lv_extrx
          i_sitms    = ls_mumskz-sitms
          i_oitms    = ls_mumskz-oitms
          i_satitems = ls_mumskz-litms
          i_formn    = i_formn
          i_seqno    = i_seqno
          i_toplam   = 'X'
          i_lang     = lv_spras
        importing
          t_items    = lt_titems
          e_detail   = ls_exdtl.


      call function 'ZEM_F001_38'
        exporting
          i_bukrs = e_accdtl-bukrs
          i_kunnr = e_accdtl-accno
          i_begda = lv_frmdt
          i_endda = lv_tdate
        tables
          t_cek   = lt_check
          t_senet = lt_senet.

      call function 'CONVERSION_EXIT_ALPHA_INPUT'
        exporting
          input  = e_muskod
        importing
          output = e_muskod.

      call function 'CONVERSION_EXIT_ALPHA_INPUT'
        exporting
          input  = e_accdtl-accno
        importing
          output = e_accdtl-accno.

    endif.


    if e_accdtl-mtype eq '02'.

  SELECT SINGLE
       SupplierLanguage
  FROM I_Supplier
  WHERE Supplier = @e_accdtl-accno
  INTO @lv_spras.

      call function 'ZEM_F001_29'
        exporting
          i_bukrs    = e_accdtl-bukrs
          i_lifnr    = e_accdtl-accno
          i_umskz    = lt_s016
          i_datefrom = lv_frmdt
          i_dateto   = lv_tdate
          i_waers    = i_exwaers
          i_umscs    = ls_mumskz-umscs
          i_extrx    = lv_extrx
          i_sitms    = ls_mumskz-sitms
          i_oitms    = ls_mumskz-oitms
          i_musitems = ls_mumskz-kitms
          i_toplam   = 'X'
          i_lang     = lv_spras
        importing
          t_items    = lt_titems
          e_detail   = ls_exdtl.


      call function 'ZEM_F001_38'
        exporting
          i_bukrs = e_accdtl-bukrs
          i_kunnr = e_accdtl-accno
          i_begda = lv_frmdt
          i_endda = lv_tdate
        tables
          t_cek   = lt_check
          t_senet = lt_senet.

      call function 'CONVERSION_EXIT_ALPHA_INPUT'
        exporting
          input  = e_satkod
        importing
          output = e_satkod.


      call function 'CONVERSION_EXIT_ALPHA_INPUT'
        exporting
          input  = e_accdtl-accno
        importing
          output = e_accdtl-accno.

    endif.


    if  e_accdtl-mtype eq '08'..



     IF e_accdtl-accno IS INITIAL.

  SELECT
         Customer   AS kunnr,
         TaxNumber2 AS stcd2
    FROM I_Customer
    APPENDING CORRESPONDING FIELDS OF TABLE @lt_kunnr
    WHERE TaxNumber2 = @e_accdtl-stcd2.

  SELECT
         Supplier   AS lifnr,
         TaxNumber2 AS stcd2
    FROM I_Supplier
    APPENDING CORRESPONDING FIELDS OF TABLE @lt_lifnr
    WHERE TaxNumber2 = @e_accdtl-stcd2.

ELSE.

  SELECT
         Customer   AS kunnr,
         TaxNumber2 AS stcd2
    FROM I_Customer
    APPENDING CORRESPONDING FIELDS OF TABLE @lt_kunnr
    WHERE Customer = @e_accdtl-accno.

  SELECT
         Supplier   AS lifnr,
         TaxNumber2 AS stcd2
    FROM I_Supplier
    APPENDING CORRESPONDING FIELDS OF TABLE @lt_lifnr
    WHERE Supplier = @e_accdtl-accno.

ENDIF.

      sort lt_kunnr ascending by kunnr.
      delete adjacent duplicates from lt_kunnr .
      sort lt_lifnr ascending by lifnr.
      delete adjacent duplicates from lt_lifnr .


      loop at lt_kunnr into ls_kunnr.  "#EC CI_NESTED
        clear : ls_lifnr.
        ls_lifnr-lifnr = ls_kunnr-kunnr.
        ls_lifnr-stcd2 = ls_kunnr-stcd2.
        append ls_lifnr to lt_lifnr.
      endloop.


      loop at lt_lifnr into ls_lifnr.  "#EC CI_NESTED
        clear : ls_kunnr.
        ls_kunnr-kunnr = ls_lifnr-lifnr.
        ls_kunnr-stcd2 = ls_lifnr-stcd2.
        append ls_kunnr to lt_kunnr.
      endloop.


      sort lt_lifnr ascending by lifnr.
      sort lt_kunnr ascending by kunnr.
      delete adjacent duplicates from lt_lifnr comparing lifnr.
      delete adjacent duplicates from lt_kunnr comparing kunnr.

      loop at lt_kunnr into ls_kunnr.  "#EC CI_NESTED

        call function 'CONVERSION_EXIT_ALPHA_INPUT'
          exporting
            input  = ls_kunnr-kunnr
          importing
            output = ls_kunnr-kunnr.

        clear: ls_bpid_accno.

        ls_bpid_accno-accno = ls_kunnr-kunnr.
        append ls_bpid_accno to lt_bpid_accno.


      endloop.

      loop at lt_lifnr into ls_lifnr.  "#EC CI_NESTED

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

      e_sirkod = e_accdtl-bukrs.


      loop at lt_bpid_accno into ls_bpid_accno.  "#EC CI_NESTED

        e_accdtl-accno = ls_bpid_accno-accno.

        call function 'ZEM_F001_30'
          exporting
            i_bukrs     = e_accdtl-bukrs
            i_kunnr     = e_accdtl-accno
            i_umskz     = lt_s016
            i_datefrom  = lv_frmdt
            i_dateto    = lv_tdate
            i_waers     = i_exwaers
            i_umscs     = ls_mumskz-umscs
            i_extrx     = lv_extrx
            i_sitms     = ls_mumskz-sitms
            i_oitms     = ls_mumskz-oitms
            i_satitems  = ls_mumskz-litms
            i_formn     = i_formn
            i_seqno     = i_seqno
          importing
            t_items     = lt_titems
            e_keybl_cus = lt_keyblnc
            e_detail    = ls_exdtl.

        "lv_name1 = ls_exdtl-name1 .

        call function 'ZEM_F001_38'
          exporting
            i_bukrs = e_accdtl-bukrs
            i_kunnr = e_accdtl-accno
            i_begda = lv_frmdt
            i_endda = lv_tdate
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

        "lv_etext_bpid  =  lv_etext.


        clear : lt_titems,
                ls_exdtl,

                lt_check ,
                lt_senet,
                lt_toplam.


        call function 'ZEM_F001_29'
          exporting
            i_bukrs     = e_accdtl-bukrs
            i_lifnr     = e_accdtl-accno
            i_umskz     = lt_s016
            i_datefrom  = lv_frmdt
            i_dateto    = lv_tdate
            i_waers     = i_exwaers
            i_umscs     = ls_mumskz-umscs
            i_extrx     = lv_extrx
            i_sitms     = ls_mumskz-sitms
            i_oitms     = ls_mumskz-oitms
            i_musitems  = ls_mumskz-kitms
          importing
            t_items     = lt_titems
            e_keybl_ven = lt_keyblnc
            e_detail    = ls_exdtl.

        "lv_name1 = ls_exdtl-name1 .
        call function 'ZEM_F001_38'
          exporting
            i_bukrs = e_accdtl-bukrs
            i_kunnr = e_accdtl-accno
            i_begda = lv_frmdt
            i_endda = lv_tdate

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

        clear : lt_titems ,
                ls_exdtl  ,

                lt_check  ,
                lt_senet  ,
                lt_toplam .

      endloop.

      clear:lv_lpix,ls_rtitems.

      sort lt_titems_bpid_ven ascending by budat.
      ls_exdtl = ls_exdtl_bpid.

      loop at lt_titems_bpid_ven into ls_titems.  "#EC CI_NESTED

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

      TYPES: BEGIN OF ty_tline,
         tdformat TYPE tdformat,
         tdline   TYPE tdline,
       END OF ty_tline.

      data ls_check_bpid type zem_s031.
      loop at lt_check_bpid into ls_check_bpid.  "#EC CI_NESTED
        append ls_check_bpid to lt_check.
      endloop.


      loop at lt_senet_bpid into ls_check_bpid.  "#EC CI_NESTED
        append ls_check_bpid to lt_senet.
      endloop.


      data ls_tline type ty_tline.
      loop at lt_toplam_bpid into ls_tline.  "#EC CI_NESTED
        append ls_tline to lt_toplam.
      endloop.

      loop at lt_titems into ls_titems .  "#EC CI_NESTED

        move : ls_titems-waers  to ls_t_c-waers ,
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

      loop at lt_keyblnc_bpid into ls_keyblnc_bpid.  "#EC CI_NESTED

        move :  ls_keyblnc_bpid-currency     to ls_t_c-waers ,
                ls_keyblnc_bpid-t_curr_bal   to ls_t_c-wrbtr ,
                'TRY'                        to ls_t_c-lwaer ,
                ls_keyblnc_bpid-lc_bal       to ls_t_c-dmbtr .

        collect ls_t_c into lt_c  . clear ls_t_c .

      endloop .


      loop at lt_c into ls_t_c .  "#EC CI_NESTED
        clear ls_titems .

        move : '10000101'   to  ls_titems-bldat ,
               '10000101'   to  ls_titems-budat ,
               ls_t_c-waers to  ls_titems-waers ,
               ls_t_c-wrbtr to  ls_titems-netwr ,
               ls_t_c-dmbtr to  ls_titems-netnc .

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

        concatenate 'Toplam(' ls_t_c-waers ')' into ls_titems-text .
        if lv_spras <> 'TR' and lv_spras ne space .
          concatenate 'Total(' ls_t_c-waers ')' into ls_titems-text .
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




    create object lv_serializer
      exporting
        i_data = lt_check[].

    lv_serializer->serialize( ).
    lv_check = lv_serializer->get_data( ) .

*
    create object lv_serializer
      exporting
        i_data = lt_senet[].

    lv_serializer->serialize( ).
    lv_senet = lv_serializer->get_data( ) .

    select accountingdocumenttype as blart,
           accountingdocumenttypename as ltext
       from i_accountingdocumenttypetext
      where language = @lv_spras
      ORDER BY PRIMARY KEY
      into CORRESPONDING FIELDS OF TABLE @lt_t003t.



    describe table lt_titems lines lv_count.
    clear:lv_tabix.
    loop at lt_titems into ls_titems.  "#EC CI_NESTED

      replace all occurrences of cl_abap_char_utilities=>horizontal_tab in ls_titems-text with space.
      replace all occurrences of cl_abap_char_utilities=>newline        in ls_titems-text with space.
      replace all occurrences of cl_abap_char_utilities=>cr_lf          in ls_titems-text with space.
      replace all occurrences of '"'  in ls_titems-text with ''''.

      add 1 to lv_tabix.
      lv_index = sy-tabix.
      condense lv_index no-gaps.

      read table lt_t003t into ls_t003t with key blart = ls_titems-blart. "#EC CI_STDSEQ

      if ls_titems-debit ne 0 or ls_titems-debnc ne 0.
        lv_debit = ls_titems-debit.
        lv_debnc = ls_titems-debnc.
      endif.
      if ls_titems-credt ne 0 or ls_titems-crenc ne 0.
        lv_credt = ls_titems-credt.
        lv_crenc = ls_titems-crenc.
      endif.


***** Borçelikde son kapatma edonertas ..
*    if ls_titems-netnc lt 0.
*
*      lv_shkzgx = '(A)'.
*      ls_titems-netnc = ls_titems-netnc * -1.
*      lv_shkzx = '-'.
*      lv_debnc = lv_debnc * -1 .
*      lv_crenc = lv_crenc * -1 .
*
*    elseif ls_titems-netnc gt 0.
*      lv_shkzgx = '(B)'.
*    endif.
*
*    if ls_titems-netwr lt 0 .
*      ls_titems-netwr = ls_titems-netwr * -1.
*      lv_debit = lv_debit * -1.
*      lv_credt = lv_credt * -1.
*      lv_netwr = lv_netwr * -1.
*    endif .
*

* ekleme ..
      if ls_titems-netnc lt 0.
        lv_shkzgx = '(A)'.
        ls_titems-netnc = ls_titems-netnc * -1.
        lv_shkzx = '-'.
        if ls_exdtl-land1 ne 'TR'.
          lv_shkzgx = '(A)'.
        endif.
      elseif ls_titems-netnc gt 0.
        lv_shkzgx = '(B)'.
        if ls_exdtl-land1 ne 'TR'.
          lv_shkzgx = '(A)'.
        endif.
      endif.

      if ls_titems-netwr lt 0 . ls_titems-netwr = ls_titems-netwr * -1. endif .
*

      iv_netwr = ls_titems-netwr.
      lv_netnc = ls_titems-netnc.

      condense: lv_debit no-gaps,
                lv_credt no-gaps,
                iv_netwr no-gaps,
                lv_debnc no-gaps,
                lv_crenc no-gaps.









      clear:lv_webtr.
      lv_webtr = lv_debit.
      call function 'ZEM_F001_49'
        exporting
          i_webtr  = lv_webtr
          i_frmt   = ls_t039-zfrmt
        importing
          e_sonuc_ = lv_debit_txt.

      clear:lv_webtr.
      lv_webtr = lv_credt.
      call function 'ZEM_F001_49'
        exporting
          i_webtr  = lv_webtr
          i_frmt   = ls_t039-zfrmt
        importing
          e_sonuc_ = lv_credt_txt.


      clear:lv_webtr.
      lv_webtr = iv_netwr.
      call function 'ZEM_F001_49'
        exporting
          i_webtr  = lv_webtr
          i_frmt   = ls_t039-zfrmt
        importing
          e_sonuc_ = lv_netwr_txt.



      clear:lv_webtr.
      lv_webtr = lv_debnc.
      call function 'ZEM_F001_49'
        exporting
          i_webtr  = lv_webtr
          i_frmt   = ls_t039-zfrmt
        importing
          e_sonuc_ = lv_debnc_txt.


      clear:lv_webtr.
      lv_webtr = lv_crenc.
      call function 'ZEM_F001_49'
        exporting
          i_webtr  = lv_webtr
          i_frmt   = ls_t039-zfrmt
        importing
          e_sonuc_ = lv_crenc_txt.


      clear:lv_webtr.
      lv_webtr = lv_netnc.
      call function 'ZEM_F001_49'
        exporting
          i_webtr  = lv_webtr
          i_frmt   = ls_t039-zfrmt
        importing
          e_sonuc_ = lv_netnc_txt.











      lv_bldat = ls_titems-bldat.
      lv_budat = ls_titems-budat.

      concatenate lv_bldat+6(2) '.' lv_bldat+4(2) '.'  lv_bldat+0(4) into lv_bldat.
      concatenate lv_budat+6(2) '.' lv_budat+4(2) '.'  lv_budat+0(4) into lv_budat.

      if lv_count ne lv_tabix.
        concatenate lv_str1 '{"belnr":"'    ls_titems-belnr
                           '","bldat":"'    lv_bldat
                           '","budat":"'    lv_budat
                           '","index":'     lv_index
                           ',"bldatx":'     ls_titems-bldat
                           ',"budatx":'     ls_titems-budat
                           ',"umskz":"'     ls_titems-umskz
                           '","blart":"'    ls_titems-blart
                           '","ltext":"'    ls_t003t-ltext
                           '","waers":"'    ls_titems-waers
                           '","xblnr":"'    ls_titems-xblnr
                           '","zterm":"'    ls_titems-zterm
                           '","debit":"'    lv_debit
                           '","credt":"'    lv_credt
                           '","netwr":"'    iv_netwr
                           '","debnc":"'    lv_debnc
                           '","crenc":"'    lv_crenc
                           '","netnc":"'    lv_netnc
                       '","debit_txt":"'    lv_debit_txt
                       '","credt_txt":"'    lv_credt_txt
                       '","netwr_txt":"'    lv_netwr_txt
                       '","debnc_txt":"'    lv_debnc_txt
                       '","crenc_txt":"'    lv_crenc_txt
                       '","netnc_txt":"'    lv_netnc_txt
                           '","pmdat":"'    ls_titems-pmdat
                           '","shkzx":"'    lv_shkzx
                       '","accountnr":"'    ls_titems-hkont
                           '","umdes":"'    ls_titems-odktx
                           '","desci":"'    ls_titems-text

                           '","kursf":"'    ls_titems-kursf
                           '","dmbe2":"'    ls_titems-dmbe2

                           '","shkzg":"'    lv_shkzgx'"},' into lv_str1.
      else.
        concatenate lv_str1 '{"belnr":"'    ls_titems-belnr
                           '","bldat":"'    lv_bldat
                           '","budat":"'    lv_budat
                           '","index":'     lv_index
                           ',"bldatx":'     ls_titems-bldat
                           ',"budatx":'     ls_titems-budat
                           ',"umskz":"'     ls_titems-umskz
                           '","blart":"'    ls_titems-blart
                           '","ltext":"'    ls_t003t-ltext
                           '","waers":"'    ls_titems-waers
                           '","xblnr":"'    ls_titems-xblnr
                            '","zterm":"'   ls_titems-zterm
                           '","debit":"'    lv_debit
                           '","credt":"'    lv_credt
                           '","netwr":"'    iv_netwr
                           '","debnc":"'    lv_debnc
                           '","crenc":"'    lv_crenc
                           '","netnc":"'    lv_netnc
                       '","debit_txt":"'    lv_debit_txt
                       '","credt_txt":"'    lv_credt_txt
                       '","netwr_txt":"'    lv_netwr_txt
                       '","debnc_txt":"'    lv_debnc_txt
                       '","crenc_txt":"'    lv_crenc_txt
                       '","netnc_txt":"'    lv_netnc_txt
                           '","pmdat":"'    ls_titems-pmdat
                           '","shkzx":"'    lv_shkzx
                       '","accountnr":"'    ls_titems-hkont
                           '","umdes":"'    ls_titems-odktx
                           '","desci":"'    ls_titems-text

                           '","kursf":"'    ls_titems-kursf
                           '","dmbe2":"'    ls_titems-dmbe2

                           '","shkzg":"'    lv_shkzgx '"}' into lv_str1.
      endif.

      clear: lv_debit, lv_credt, iv_netwr, lv_debnc, lv_crenc, lv_netnc, lv_bldat, lv_budat, lv_shkzgx, lv_shkzx.

    endloop.

    concatenate  '{"lv_name1":"'    ls_exdtl-name1
                '","stcd1":"'    ls_exdtl-stcd1
                '","land1":"'    ls_exdtl-land1 '"}' into lv_str2.


    if lv_extrx eq 'X'.

      if ls_exdtl-dntwr lt 0.
        lv_shkzgx = '(A)'.
        ls_exdtl-dntwr = ls_exdtl-dntwr * -1.
        lv_shkzx = '-'.
      elseif ls_exdtl-dntwr gt 0.
        lv_shkzgx = '(B)'.
      endif.

      if ls_exdtl-dntnc lt 0 .
        ls_exdtl-dntnc = ls_exdtl-dntnc * -1.
        lv_shkzxt = '-'.
      endif .

      lv_dnetwr = ls_exdtl-dntwr.
      lv_dnetnc = ls_exdtl-dntnc.
      condense: lv_dnetwr no-gaps,
                lv_dnetnc no-gaps.

      if ls_exdtl-waers is initial.
        ls_exdtl-waers = 'TRY'.
        lv_dnetwr = lv_dnetnc.
      endif.

      concatenate  '{"dntwr":"'    lv_dnetwr
                   '","dntnc":"'   lv_dnetnc
                   '","waers":"'   ls_exdtl-waers
                   '","shkzx":"'   lv_shkzx
                   '","shkzxt":"'  lv_shkzxt
                   '","shkzg":"'   lv_shkzgx '"}' into lv_str3.

      clear: lv_shkzx.

    endif.

    select  tplmx from zem_t005 into corresponding fields of ls_t005 up to 1 rows where bukrs eq e_accdtl-bukrs.  "#EC CI_NOORDER
endselect.

    if ls_t005-tplmx eq 'X'.
      concatenate  '[[' lv_str1 ']' ',[' lv_str2 '],[' lv_str3 '],[' lv_check '],[' lv_senet '],[{"code":"1"}]]' into e_responseajax.
    else.
      concatenate  '[[' lv_str1 ']' ',[' lv_str2 '],[' lv_str3 '],[' lv_check '],[' lv_senet '],[{"code":"0"}]]' into e_responseajax.
    endif.

  elseif  i_pagerequest eq 'attacreq'.

    data : lt_t014     type standard table of zem_t014,
           lv_attcount type i value 0.


    select MANDT
FORMN
SEQNO
PARNR
FGUID
FNAME
FTYPE
FCONT
FLENG
ERDAT
ERZET
PLACE
 from zem_t014 into CORRESPONDING FIELDS OF table lt_t014 where formn = i_formn.  "#EC CI_NOORDER
    describe table lt_t014 lines lv_attcount.
    data lv_txt type string.
    lv_txt = lv_attcount.

    e_responseajax = lv_txt.

  elseif  i_pagerequest eq 'getvariant' or i_pagerequest eq 'addvariant' or i_pagerequest eq 'delvariant'.

    clear:ls_t035.
    select ACCNO
BUKRS
MTYPE
       from zem_t003 into ls_t003 up to 1 rows where  formn = i_formn.  "#EC CI_NOORDER
      endselect.

    if i_pagerequest eq 'delvariant'.
      delete from zem_t035 where bukrs = ls_t003-bukrs and mtype = ls_t003-mtype and accno = ls_t003-accno.
      e_responseajax = 0.
    elseif i_pagerequest eq 'getvariant'.
      select * from zem_t035 into ls_t035 up to 1 rows where bukrs = ls_t003-bukrs and mtype = ls_t003-mtype and accno = ls_t003-accno.endselect. "#EC CI_ALL_FIELDS_NEEDED

      clear:e_responseajax.  "#EC CI_NOORDER
      concatenate  e_responseajax '["' ls_t035-col1 '"'  into e_responseajax.
      concatenate e_responseajax  ',"' ls_t035-col2 '"'  into e_responseajax.
      concatenate e_responseajax  ',"' ls_t035-col3 '"'  into e_responseajax.
      concatenate e_responseajax  ',"' ls_t035-col4 '"'  into e_responseajax.
      concatenate e_responseajax  ',"' ls_t035-col5 '"]' into e_responseajax.

    elseif i_pagerequest eq 'addvariant'.

      ls_t035-bukrs =  ls_t003-bukrs .
      ls_t035-mtype =  ls_t003-mtype.
      ls_t035-accno =  ls_t003-accno.

      read table it_fields into ls_fields with  key name = 'col1'. ls_t035-col1 =  ls_fields-value. "#EC CI_STDSEQ
      read table it_fields into ls_fields with  key name = 'col2'. ls_t035-col2 =  ls_fields-value. "#EC CI_STDSEQ
      read table it_fields into ls_fields with  key name = 'col3'. ls_t035-col3 =  ls_fields-value. "#EC CI_STDSEQ
      read table it_fields into ls_fields with  key name = 'col4'. ls_t035-col4 =  ls_fields-value. "#EC CI_STDSEQ
      read table it_fields into ls_fields with  key name = 'col5'. ls_t035-col5 =  ls_fields-value. "#EC CI_STDSEQ

      modify zem_t035 from ls_t035.
      e_responseajax = 0.

    endif.

  elseif i_pagerequest eq 'fileupload'.

    data : lv_sonuc type  char1,
           lv_i_guid  type  guid_32.


    call function 'ZEM_F001_51'   "#EC ARGCHECKED
      exporting
        t_fields = it_fields
      importing
        e_subrc  = lv_sonuc
        i_guid   = lv_i_guid.

    concatenate '{"sonuc":"' lv_sonuc '","guid":"' lv_i_guid '"}' into e_responseajax.


  elseif  i_pagerequest eq 'delfile'.


    data : lv_fileguid  type  guid_32.

    clear :lv_fileguid,ls_fields.
    read table it_fields into ls_fields with  key name = 'fileguid'.  "#EC CI_STDSEQ
    lv_fileguid =  ls_fields-value.
    clear: ls_fields.
    delete from  zem_t014 where fguid = lv_fileguid.

  elseif i_pagerequest eq  'caridetailrequest2'.


    call function 'ZEM_F001_47'
      exporting
        i_fields  = it_fields
        i_process = '8'
      importing
        e_list    = e_extrelist.

  endif.

endfunction.
