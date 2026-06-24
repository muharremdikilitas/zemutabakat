function zem_f001_26.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_ACCDATA) TYPE  ZEM_S018
*"     VALUE(I_FORGETX) TYPE  XFELD OPTIONAL
*"     VALUE(I_UMSCS) TYPE  XFELD OPTIONAL
*"     VALUE(I_BLRCS) TYPE  XFELD OPTIONAL
*"     VALUE(I_SITMS) TYPE  ZEM_DE_040 OPTIONAL
*"     VALUE(I_OITMS) TYPE  ZEM_DE_041 OPTIONAL
*"     VALUE(I_MUSITEMS) TYPE  ZEM_DE_063 OPTIONAL
*"     VALUE(I_SATITEMS) TYPE  ZEM_DE_064 OPTIONAL
*"     VALUE(I_SENDER) TYPE  UNAME OPTIONAL
*"     VALUE(I_GSBER) TYPE  GSBER OPTIONAL
*"     VALUE(T_FIELDS) TYPE  TIHTTPNVP OPTIONAL
*"     VALUE(I_NETBK) TYPE  CHAR1 OPTIONAL
*"     REFERENCE(I_EXVIW) TYPE  CHAR1 OPTIONAL
*"  EXPORTING
*"     REFERENCE(E_SUBRC) TYPE  SY-SUBRC
*"  TABLES
*"      T_RECDTL TYPE  ZEM_TT018
*"      T_RECDTL2 TYPE  ZEM_TT018 OPTIONAL
*"      T_MUMSKZ TYPE  ZEM_TT016 OPTIONAL
*"      T_BLART TYPE  ZEM_TT027 OPTIONAL
*"----------------------------------------------------------------------


  data : "lv_mtext      type dd07t-ddtext,
         lv_nettr      type char20,
         lv_netwr      type char20,
         lv_valtr      type char20,
         lv_shkzg      type char20,
         lv_seqtxt     type zem_t003-seqen,
         lv_shkzx      type char1,
         lv_shkzxt     type char1,
         lv_gjahr      type gjahr,
         lv_perio      type char2,
"         lv_date       type char10,
         lv_gmlang     type langu,
         lv_webtr      type webtr,
         lv_webtr_txt  type char20,
         lv_land1      type land1,
         ls_t001       type zem_t001,
         lt_t001       like table of ls_t001,
         lv_seqnr      like zem_t001-seqnr,
         lv_msubject   type string,
         lv_guuid      type zem_de_022,
         lv_formn      type zem_de_001,
         lv_seqno      type seqno,
"         lv_parnr      type parnr,
         lv_mumsk      type char255,
         lv_count      type i,
         ls_fields     type ihttpnvp,
         lv_status     type c,
         lv_exttr_dw   type c,
         lv_index      type sy-index,
         ls_t005       type zem_t005,
         ls_t039       type zem_t039,
         ls_t500       type zem_t500,
         ls_t008       type zem_t008,
         lv_cost(15)   type p decimals 2,
         lv_clvkn      type char1,
         lv_loevm      type c,
         lv_cariborc   type c,
         lv_carialacak type c,
         lv_bpid       type c,
         lv_para       type webtr,
         ls_cariekran  type zem_t032,
         lv_sperr      type c.


  lv_exttr_dw = i_exviw.
  "Şirket kodu parametrelerini çekmek için

  "select single * from zem_t004  . "#EC CI_ALL_FIELDS_NEEDED
  select
 CLIVE
 FDATE
 MAIPG
 NETBK
 UPBDR
    from zem_t005 into CORRESPONDING FIELDS OF ls_t005 UP TO 1 rows where bukrs eq i_accdata-bukrs ORDER BY PRIMARY KEY.
    ENDSELECT.

  select single * from zem_t500 into ls_t500 where bukrs eq i_accdata-bukrs. "#EC CI_ALL_FIELDS_NEEDED

  select
    BUKRS
    MTYPE
    ZFRMT
     from zem_t039 into ls_t039 up to 1 rows where bukrs = i_accdata-bukrs "#EC CI_ALL_FIELDS_NEEDED
                                                     and mtype = i_accdata-mtype.  "#EC CI_NOORDER
  endselect.

  if i_sender is initial .
    i_sender = sy-uname .
  endif .

  describe table t_mumskz lines lv_count.

  loop at t_mumskz.

    if t_mumskz-high is initial.
      t_mumskz-high = ' '.
    endif.
    if t_mumskz-low is initial.
      t_mumskz-low = ' '.
    endif.

    if sy-tabix ne lv_count.
      concatenate lv_mumsk t_mumskz-low t_mumskz-option t_mumskz-high '|-|' into lv_mumsk.
    else.
      concatenate lv_mumsk t_mumskz-low t_mumskz-option t_mumskz-high into lv_mumsk.
    endif.

  endloop.


  clear :lv_land1.
  gv_mail_sender = i_accdata-mtype.
  if i_accdata-mtype eq '01' or i_accdata-mtype eq '06' .

    select single country from i_customer into @lv_land1 where customer = @i_accdata-accno.

    lv_seqnr = 144.
    if i_accdata-mtype eq '06'.
      lv_seqnr = 291.
    endif.

  elseif i_accdata-mtype eq '02' or i_accdata-mtype eq '07'.

    select single country from i_supplier into @lv_land1 where supplier = @i_accdata-accno.

    lv_seqnr = 143.
    if i_accdata-mtype eq '07'.
      lv_seqnr = 301.
    endif.
  elseif i_accdata-mtype eq '08'.

    lv_seqnr = 330.

    if i_accdata-accno is not initial.
      select single country from i_customer into @lv_land1 where customer = @i_accdata-accno.
      if sy-subrc ne 0.
        select single country from i_supplier into @lv_land1 where supplier = @i_accdata-accno.
      endif.
    else.
      select single country from i_customer into @lv_land1 where taxnumber2 = @i_accdata-stcd2.
      if sy-subrc ne 0.
        select single country from i_supplier into @lv_land1 where taxnumber2 = @i_accdata-stcd2.
      endif.
    endif.

  endif.


  if ls_t500 is initial.

    lv_gmlang = 'TR'.
    if lv_land1 ne 'TR'.
      lv_gmlang = 'EN'.
    endif.

  else.

    lv_gmlang = ls_t500-langu.
    if lv_land1 ne ls_t500-compn.
      lv_gmlang = ls_t500-other_langu.
    endif.

  endif.

  perform get_receivers using i_accdata changing e_subrc.
  check e_subrc eq 0.

  sort t_fields by name.

  clear:ls_fields. read table t_fields into ls_fields with key name = 'vkncol'     binary search. lv_clvkn = ls_fields-value.
  clear:ls_fields. read table t_fields into ls_fields with key name = 'loevm'      binary search. lv_loevm = ls_fields-value.
  clear:ls_fields. read table t_fields into ls_fields with key name = 'sperr'      binary search. lv_sperr = ls_fields-value.
  clear:ls_fields. read table t_fields into ls_fields with key name = 'carialacak' binary search. lv_carialacak = ls_fields-value.
  clear:ls_fields. read table t_fields into ls_fields with key name = 'borc_v'     binary search. lv_cariborc = ls_fields-value.
  clear:ls_fields. read table t_fields into ls_fields with key name = 'bpid'       binary search. lv_bpid = ls_fields-value.

  clear:ls_cariekran.
  select tcurr from zem_t032 into ls_cariekran where bukrs = i_accdata-bukrs and mtype = i_accdata-mtype.  "#EC CI_NOORDER
endselect.

  if i_forgetx ne 'X'.

    perform : create_acc_form using i_accdata i_gsber ls_t005-maipg.

    if ls_t005-netbk is not initial.


      data : lv_countlt   type i value 0.
      clear: t_recdtl2,t_recdtl2[],t_recdtl,t_recdtl[].

      do.


        clear : t_recdtl2.
        data : lv_txt    type string,
               lv_lentxt type string.

        lv_lentxt = lv_countlt.
        clear: ls_fields , lv_txt.
        concatenate 'net[' lv_lentxt '][row]' into lv_txt.
        condense  lv_txt no-gaps.
        read table t_fields into ls_fields with table key name = lv_txt.  "#EC CI_STDSEQ
        if ls_fields is not initial.

          lv_gjahr = i_accdata-budat+6(4).
          lv_perio = i_accdata-budat+3(2).

          zem_t003-mtype = i_accdata-mtype.
          if i_accdata-mtype = '08' .

          endif.
          zem_t003-bukrs = i_accdata-bukrs.
          zem_t003-budat = i_accdata-budat.
          zem_t003-langu = lv_gmlang.
          zem_t003-gsber = i_gsber.

          if i_accdata-keydate1+0(1) ne '0'.
            zem_t003-kdat1 = i_accdata-keydate1.
          endif.

          if ls_t005-fdate is not initial .
            zem_t003-kdat1 = ls_t005-fdate.
          endif .

          zem_t003-gjahr = lv_gjahr.
          zem_t003-perio = lv_perio.
          if lv_bpid = 1 and  i_accdata-sparamtype = 'VKN'.
            zem_t003-stcd2 = i_accdata-stcd2.
            zem_t003-bpidv = 'X'.
          else.
            zem_t003-accno = i_accdata-accno.
          endif.

          zem_t003-mstat = '1'.
          clear: ls_fields , lv_txt.
          concatenate 'net[' lv_lentxt '][shkzg]' into lv_txt.
          condense  lv_txt no-gaps.
          read table t_fields into ls_fields with table key name = lv_txt.  "#EC CI_STDSEQ
          zem_t003-shkzg = ls_fields-value.

          clear: ls_fields , lv_txt.
          concatenate 'net[' lv_lentxt '][shkzxt]' into lv_txt.
          condense  lv_txt no-gaps.
          read table t_fields into ls_fields with table key name = lv_txt.  "#EC CI_STDSEQ

          if ls_fields-value eq '-' .
            zem_t003-shkzt = 'H'.
          else .
            zem_t003-shkzt = 'S'.
          endif .

          clear: ls_fields , lv_txt.
          concatenate 'net[' lv_lentxt '][netwr]' into lv_txt.
          condense  lv_txt no-gaps.
          read table t_fields into ls_fields with table key name = lv_txt.  "#EC CI_STDSEQ
          zem_t003-netwr = ls_fields-value.


          clear: ls_fields , lv_txt.
          concatenate 'net[' lv_lentxt '][nettr]' into lv_txt.
          condense  lv_txt no-gaps.
          read table t_fields into ls_fields with table key name = lv_txt.  "#EC CI_STDSEQ
          zem_t003-nettr = ls_fields-value.

          clear: ls_fields , lv_txt.
          concatenate 'net[' lv_lentxt '][valtr]' into lv_txt.
          condense  lv_txt no-gaps.
          read table t_fields into ls_fields with table key name = lv_txt.  "#EC CI_STDSEQ
          zem_t003-valtr = ls_fields-value.

          clear: ls_fields , lv_txt.
          concatenate 'net[' lv_lentxt '][rowtxttr]' into lv_txt.
          condense  lv_txt no-gaps.
          read table t_fields into ls_fields with table key name = lv_txt.  "#EC CI_STDSEQ
          zem_t003-seqtr = ls_fields-value.

          clear: ls_fields , lv_txt.
          concatenate 'net[' lv_lentxt '][rowtxten]' into lv_txt.
          condense  lv_txt no-gaps.
          read table t_fields into ls_fields with table key name = lv_txt.    "#EC CI_STDSEQ
          zem_t003-seqen = ls_fields-value.

*seqne için 1 karakter musteri için 1 satıcı için 2 karakter odk tipi
       "   data : lv_seq type char3.
          clear: ls_fields , lv_txt.
          concatenate 'net[' lv_lentxt '][row]' into lv_txt.
          condense  lv_txt no-gaps.
          read table t_fields into ls_fields with table key name = lv_txt.  "#EC CI_STDSEQ
          zem_t003-ctype = ls_fields-value.

          clear: ls_fields , lv_txt.
          concatenate 'net[' lv_lentxt '][odk]' into lv_txt.
          condense  lv_txt no-gaps.
          read table t_fields into ls_fields with table key name = lv_txt.  "#EC CI_STDSEQ
          zem_t003-odktp = ls_fields-value.

          zem_t003-erdat = sy-datum.
          zem_t003-ernam = i_sender.
          zem_t003-erzet = sy-uzeit.
          zem_t003-mumsk = lv_mumsk.
          zem_t003-umscs = i_umscs.
          zem_t003-sitms = i_sitms.
          zem_t003-oitms = i_oitms.
          zem_t003-kitms = i_musitems.
          zem_t003-litms = i_satitems.

          zem_t003-sperr = lv_sperr.
          zem_t003-loevm = lv_loevm.
          zem_t003-orvkn = lv_clvkn.
          zem_t003-debit = lv_cariborc.
          zem_t003-credit = lv_carialacak.

          clear: ls_fields , lv_txt.
          concatenate 'net[' lv_lentxt '][waers]' into lv_txt.
          condense  lv_txt no-gaps.
          read table t_fields into ls_fields with table key name = lv_txt.  "#EC CI_STDSEQ
          zem_t003-waers =  ls_fields-value.

          t_recdtl-seqtr = zem_t003-seqtr.
          t_recdtl-seqen = zem_t003-seqen.
          t_recdtl-waers = zem_t003-waers.
          t_recdtl-shkzg = zem_t003-shkzg.
          t_recdtl-shkzx = zem_t003-shkzt.
          t_recdtl-netwr = zem_t003-netwr.
          t_recdtl-valtr = zem_t003-valtr.
          t_recdtl-nettr = zem_t003-nettr.



          clear:lv_webtr,lv_webtr_txt.
          lv_webtr_txt = zem_t003-netwr.
          call function 'ZEM_F001_49'
            exporting
              i_webtr_txt = lv_webtr_txt
              i_frmt      = ls_t039-zfrmt
            importing
              e_webtr     = lv_webtr.

          t_recdtl-netwr = zem_t003-netwr = lv_webtr.

          clear:lv_webtr,lv_webtr_txt.
          lv_webtr_txt = zem_t003-valtr.
          call function 'ZEM_F001_49'
            exporting
              i_webtr_txt = lv_webtr_txt
              i_frmt      = ls_t039-zfrmt
            importing
              e_webtr     = lv_webtr.

          t_recdtl-valtr = zem_t003-valtr = lv_webtr.

          clear:lv_webtr,lv_webtr_txt.
          lv_webtr_txt = zem_t003-nettr.
          call function 'ZEM_F001_49'
            exporting
              i_webtr_txt = lv_webtr_txt
              i_frmt      = ls_t039-zfrmt
            importing
              e_webtr     = lv_webtr.

          t_recdtl-nettr = zem_t003-nettr = lv_webtr.



          append t_recdtl.
          lv_formn = zem_t003-formn.
          lv_seqno = zem_t003-formn.
          modify zem_t003.

          zem_t008-formn = zem_t003-formn .
          zem_t008-seqno = zem_t003-seqno .
          zem_t008-gsber = i_gsber .
          zem_t008-begda = sy-datum .
          if ls_t005-clive is initial or ls_t005-clive eq 0.
            zem_t008-endda = '99991231' .
          else.

            call function 'RP_CALC_DATE_IN_INTERVAL'
              exporting
                date      = sy-datum
                days      = ls_t005-clive
                months    = 0
                signum    = '+'
                years     = 0
              importing
                calc_date = zem_t008-endda.
            .
          endif.

          zem_t008-guuid = gv_guid  .

          modify zem_t008.

          loop at  gt_receipt into gs_receipt.  "#EC CI_NESTED

            move : zem_t008-formn   to zem_t010-formn ,
                   zem_t008-seqno   to zem_t010-seqno ,
                   i_gsber          to zem_t010-gsber ,
                   gs_receipt-accno to zem_t010-accno ,
                   zem_t003-stcd2   to zem_t010-stcd2 ,
                   gs_receipt-parnr to zem_t010-parnr ,
                   gs_receipt-email to zem_t010-email ,
                   i_exviw          to zem_t010-ekxwr ,
                   '1'              to zem_t010-statu .
            modify zem_t010. clear zem_t010.

          endloop.
          lv_countlt = lv_countlt + 1 .
        else.
          exit.
        endif.

      enddo.

    else.

      loop at t_recdtl.

        read  table t_recdtl2 index sy-tabix.

        lv_gjahr = i_accdata-budat+6(4).
        lv_perio = i_accdata-budat+3(2).

        zem_t003-mtype = i_accdata-mtype.

        zem_t003-bukrs = i_accdata-bukrs.
        zem_t003-budat = i_accdata-budat.
        zem_t003-gsber = i_gsber.

        if i_accdata-keydate1+0(1) ne '0'.
          zem_t003-kdat1 = i_accdata-keydate1.
        endif.

        if ls_t005-fdate is not initial .
          zem_t003-kdat1 = ls_t005-fdate.
        endif.

        zem_t003-gjahr = lv_gjahr.
        zem_t003-perio = lv_perio.
        zem_t003-accno = i_accdata-accno.
        zem_t003-mstat = '1'.
        zem_t003-waers = t_recdtl-waers.
        zem_t003-shkzg = t_recdtl-shkzg.
        zem_t003-shkzt = t_recdtl2-shkzg.

        zem_t003-netwr = t_recdtl-netwr.
        zem_t003-nettr = t_recdtl2-netwr.
        zem_t003-valtr = t_recdtl2-valtr.

        zem_t003-erdat = sy-datum.
        zem_t003-ernam = i_sender.
        zem_t003-erzet = sy-uzeit.
        zem_t003-mumsk = lv_mumsk.
        zem_t003-umscs = i_umscs.
        zem_t003-sitms = i_sitms.
        zem_t003-oitms = i_oitms.
        zem_t003-kitms = i_musitems.
        zem_t003-litms = i_satitems.
        zem_t003-sperr = lv_sperr.
        zem_t003-loevm = lv_loevm.
        zem_t003-orvkn = lv_clvkn.

        modify zem_t003.
        lv_formn = zem_t003-formn.
        lv_seqno = zem_t003-formn.
        zem_t008-formn = zem_t003-formn .
        zem_t008-seqno = zem_t003-seqno .
        zem_t008-gsber = i_gsber .
        zem_t008-begda = sy-datum .
        if ls_t005-clive is initial or ls_t005-clive eq 0.
          zem_t008-endda = '99991231' .
        else.

          call function 'RP_CALC_DATE_IN_INTERVAL'
            exporting
              date      = sy-datum
              days      = ls_t005-clive
              months    = 0
              signum    = '+'
              years     = 0
            importing
              calc_date = zem_t008-endda.

        endif.
        zem_t008-guuid = gv_guid  .

        modify zem_t008.

        loop at  gt_receipt into gs_receipt.  "#EC CI_NESTED

          move : zem_t008-formn   to zem_t010-formn ,
                 zem_t008-seqno   to zem_t010-seqno ,
                 i_gsber          to zem_t010-gsber ,
                 gs_receipt-accno to zem_t010-accno ,
                 gs_receipt-parnr to zem_t010-parnr ,
                 gs_receipt-email to zem_t010-email ,
                 i_exviw          to zem_t010-ekxwr ,
                 '1'              to zem_t010-statu .

          modify zem_t010. clear zem_t010.

        endloop.

      endloop.
    endif.

  elseif i_forgetx eq 'X'.

    select  aprpg from zem_t005 into gv_url up to 1 rows where bukrs eq i_accdata-bukrs. endselect.  "#EC CI_NOORDER


    select formn into lv_formn from zem_t003 up to 1 rows
                              where mtype eq i_accdata-mtype
                                and budat eq i_accdata-budat
                                and accno eq i_accdata-accno
                                and bukrs eq i_accdata-bukrs
                                and gsber eq i_gsber order by primary key.
    endselect.

    select max( seqno ) from zem_t003 into lv_seqno where formn eq lv_formn and   gsber eq i_gsber .

*    select * from zem_t003 into @data(ls_003) UP TO 1 ROWS where formn eq @lv_formn and seqno eq @lv_seqno  . "#EC CI_ALL_FIELDS_NEEDED
*      ENDSELECT.

    select  * from zem_t008 into ls_t008 UP TO 1 ROWS where formn eq lv_formn  and seqno eq lv_seqno  and gsber eq i_gsber . "#EC CI_ALL_FIELDS_NEEDED
ENDSELECT.  "#EC CI_NOORDER
    lv_guuid = ls_t008-guuid.
    if ls_t005-clive is initial or ls_t005-clive eq 0.
      ls_t008-endda = '99991231' .
    else.

      call function 'RP_CALC_DATE_IN_INTERVAL'
        exporting
          date      = sy-datum
          days      = ls_t005-clive
          months    = 0
          signum    = '+'
          years     = 0
        importing
          calc_date = ls_t008-endda.

      modify zem_t008 from ls_t008.
    endif.

 clear:lv_exttr_dw.
    loop at gt_receipt into gs_receipt .  "#EC CI_NESTED
    .
      select  ekxwr    "#EC CI_ALL_FIELDS_NEEDED
        into lv_exttr_dw
        UP TO 1 rows
        from zem_t010
                            where formn eq lv_formn
                            and   seqno eq lv_seqno
                            and   parnr eq gs_receipt-parnr
                            and   gsber eq i_gsber ORDER BY PRIMARY KEY.

        ENDSELECT.


      lv_exttr_dw = zem_t010-ekxwr.

      if sy-subrc ne 0 .
        delete gt_receipt .
      endif .

    endloop .

    concatenate gv_url 'GUID=' lv_guuid '&FORMN=' lv_formn '&SEQNO=' lv_seqno into gv_url.

    if ls_t005-maipg is not initial .
      concatenate ls_t005-maipg '/GUID=' lv_guuid '/FORMN=' lv_formn '/SEQNO='  lv_seqno '/request=caridetailrequest2' into gv_url_2.
      condense gv_url_2 no-gaps.
    endif.


  endif.

*  select ddtext into lv_mtext from dd07t up to 1 rows
*                              where domname    eq 'ZEM_DE_002'
*                              and   domvalue_l eq i_accdata-mtype
*               order by primary key.
*  endselect.

  if i_accdata-mtype eq '06'  or i_accdata-mtype eq '07'.

    select single * from zem_t013 where bukrs eq i_accdata-bukrs "#EC CI_ALL_FIELDS_NEEDED
                                   and gmtype eq '03'
                                   and mlangu eq lv_gmlang.
  else.

    select single * from zem_t013 where bukrs eq i_accdata-bukrs "#EC CI_ALL_FIELDS_NEEDED
                                   and gmtype eq '01'
                                   and mlangu eq lv_gmlang.
  endif.


  select * from zem_t001 into corresponding fields of ls_t001 where spras eq lv_gmlang and seqnr gt 142. "#EC CI_ALL_FIELDS_NEEDED
    append ls_t001 to lt_t001.  "#EC CI_NOORDER
  endselect.
  clear: ls_t001.

  sort lt_t001 by spras seqnr.

  select single name1 from zem_t005 into lv_msubject where bukrs eq i_accdata-bukrs.

  if lv_msubject is initial.
    select single butxt from t001 into lv_msubject
                       where bukrs eq i_accdata-bukrs.
  endif.

  read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr = lv_seqnr binary search.

  concatenate lv_msubject ls_t001-textl into lv_msubject separated by '-'.
  concatenate lv_msubject zem_t003-gjahr zem_t003-perio into lv_msubject separated by '-'.

  if i_forgetx eq 'X'.
    read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr = '211' binary search.
    concatenate lv_msubject ls_t001-textl into lv_msubject separated by space.
  endif.

  clear: ls_t001.



********e imza kontrolu
  if gt_receipt_eimza[] is not initial.
    free : gt_receipt.
    gt_receipt[] = gt_receipt_eimza[].



  endif.
********e imza kontrolu



  loop at  gt_receipt into gs_receipt.  "#EC CI_NESTED

    if gt_receipt_eimza[] is not initial.
      update zem_t010 set eimza = '1' where formn = lv_formn and seqno = lv_seqno and parnr = gs_receipt-parnr.
    endif.


    clear gt_lines .

    call function 'READ_TEXT'
      exporting
        id       = 'ST'
        language = 'T'
        name     = 'ZEM_TEXT06'
        object   = 'TEXT'
      tables
        lines    = gt_lines.

    loop at  gt_lines.  "#EC CI_NESTED

      case sy-tabix.
        when 18  . concatenate '<td width="60" height="100" bgcolor="#' zem_t013-hbgclr '">' into gs_objtxt-line.
        when 22  . concatenate '<td width="400" height="100" bgcolor="#' zem_t013-hbgclr '" valign="center">' into gs_objtxt-line.
        when 24  . concatenate text-009 zem_t013-emlogo text-010 into gs_objtxt-line.
        when 29  . concatenate '<td width="60" height="100" bgcolor="#' zem_t013-hbgclr '">' into gs_objtxt-line.
        when 33  . concatenate '<td width="20" height="100" bgcolor="#' zem_t013-hbgclr '">' into gs_objtxt-line.
        when 36  . concatenate '<td width="100%" height="20" bgcolor="#' zem_t013-hbgclr '">' into gs_objtxt-line.
        when 37  . concatenate text-024 zem_t013-fblink text-025 into gs_objtxt-line.
        when 38  . concatenate text-009 zem_t013-fblogo '"' into gs_objtxt-line.
        when 41  . concatenate '<td width="100%" height="20" bgcolor="#' zem_t013-hbgclr '">' into gs_objtxt-line.
        when 42  . concatenate text-024 zem_t013-twlink text-025 into gs_objtxt-line.
        when 43  . concatenate text-009 zem_t013-twlogo '"' into gs_objtxt-line.
        when 47  . concatenate '<td width="100%" height="20" bgcolor="#' zem_t013-hbgclr '">' into gs_objtxt-line.
        when 48  . concatenate text-024 zem_t013-lnlink text-025 into gs_objtxt-line.
        when 49  . concatenate text-009 zem_t013-lnlogo '"' into gs_objtxt-line.
        when 54  . concatenate '<td width="20" height="100" bgcolor="#' zem_t013-hbgclr '">' into gs_objtxt-line.
        when 61  . concatenate '<table style="background-color:#' zem_t013-cbgclr '" width="100%" border="0"' into gs_objtxt-line.
        when 67  .
          read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr = lv_seqnr binary search.
          concatenate text-002 ls_t001-textl i_accdata-budat text-003 into gs_objtxt-line separated by space .
        when 74  .
          read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr = '145' binary search.
          concatenate text-002 ls_t001-textl i_accdata-name1 text-003 into gs_objtxt-line separated by space.
        when 80  .

          TYPES: BEGIN OF ty_swastrtab,
         len TYPE int4,
         str TYPE c LENGTH 255,
       END OF ty_swastrtab.

          data : lv_metin type string,
                 lt_metin type standard table of  ty_swastrtab,
                 ls_metin type  ty_swastrtab.

          if i_forgetx = 'X'.
            if zem_t013-mctxre ne space.
              lv_metin = zem_t013-mctxre.
            else.
              lv_metin = zem_t013-mctext.
            endif.
          else.
            lv_metin = zem_t013-mctext.
          endif.

          call function 'SWA_STRING_SPLIT'
            exporting
              input_string         = lv_metin     "string to be split
              max_component_length = 75
            tables
              string_components    = lt_metin.

          loop at lt_metin into ls_metin.  "#EC CI_NESTED
            gs_objtxt-line = ls_metin-str.
            append gs_objtxt-line to gt_objtxt . clear gs_objtxt-line .
          endloop.

          clear:gs_objtxt-line.

        when 84  .
          read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr = '146' binary search.
          concatenate '</br></br>' ls_t001-textl '</font></td>' into gs_objtxt-line.
        when 97  .
          if lv_seqnr ne 291 and lv_seqnr ne 301.
            concatenate '<tr style="background-color:#' zem_t013-hbgclr '; height:22px;' into gs_objtxt-line.
          else.
            gs_objtxt-line = ''.
          endif.
        when 98  .
          if lv_seqnr eq 291 or  lv_seqnr eq 301.
            gs_objtxt-line = ''.
          else.
            append gt_lines-tdline  to gt_objtxt.clear gs_objtxt-line .
          endif.
        when 99  .
          if lv_seqnr ne 291 and lv_seqnr ne 301.
            if  ls_t005-netbk = 'X'.
              read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr = '281' binary search.
              concatenate text-030 ls_t001-textl text-006 into gs_objtxt-line.
              append gs_objtxt-line to gt_objtxt . clear gs_objtxt-line .
            else.
              gs_objtxt-line = ''.
            endif.

            read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr = '147' binary search.
            concatenate gs_objtxt-line text-030 ls_t001-textl text-006 into gs_objtxt-line.
          endif.
        when 100 .
          if lv_seqnr ne 291 and lv_seqnr ne 301.
            read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr = '148' binary search.
            concatenate text-031 ls_t001-textl text-006 into gs_objtxt-line.
          else.
            gs_objtxt-line = ''.
          endif.
        when 101 .
          if lv_seqnr ne 291 and lv_seqnr ne 301.
            read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr = '149' binary search.
            concatenate text-030 ls_t001-textl text-006 into gs_objtxt-line.
          else.
            gs_objtxt-line = ''.
          endif.
        when 102 .
          if lv_seqnr ne 291 and lv_seqnr ne 301.
            if ( ls_t005-upbdr eq '2' and lv_land1 eq 'TR' ) or ls_t005-upbdr eq '1'.

              read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr = '240' binary search.
              concatenate text-031 ls_t001-textl text-006 into gs_objtxt-line.

              "****              değerlenmiş tutar
              if ls_cariekran-tcurr = 'X'.

                append gs_objtxt-line  to gt_objtxt.
                clear: gs_objtxt-line .

                data ls_seqnr like ls_t001-SEQNR.
                ls_seqnr = '321'.
                read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr = ls_seqnr binary search.
                concatenate text-031 ls_t001-textl text-006 into gs_objtxt-line.
              endif.
            else.
              gs_objtxt-line = ''.
            endif.
          else.
            gs_objtxt-line = ''.
          endif.
        when 103 .
          if lv_seqnr ne 291 and lv_seqnr ne 301.
            if ( ls_t005-upbdr eq '2' and lv_land1 eq 'TR' ) or ls_t005-upbdr eq '1'.
              read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr = '149' binary search.
              concatenate text-030 ls_t001-textl text-006 into gs_objtxt-line.
            else.
              gs_objtxt-line = ''.
            endif.
          else.
            gs_objtxt-line = ''.
          endif.
        when 104.
          if lv_seqnr ne 291 and lv_seqnr ne 301.
            gs_objtxt-line = ''.
          endif.
        when 105 .

          if lv_seqnr ne 291 and lv_seqnr ne 301.
            loop at t_recdtl.  "#EC CI_NESTED

              case t_recdtl-shkzg.
                when 'H'.
                  if t_recdtl-netwr ne '0.0000'.
                    read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr = '153' binary search.
                    lv_shkzg = ls_t001-textl.
                    lv_shkzx = '-'.
                  endif.
                when 'S'.
                  if t_recdtl-netwr ne '0.0000'.
                    read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr = '152' binary search.
                    lv_shkzg = ls_t001-textl.
                    lv_shkzx = ''.
                  endif.
              endcase.

              if t_recdtl-shkzx eq 'H' .  lv_shkzxt = '-'.  endif .

              if ls_t005-netbk <> 'X'.
                lv_netwr = t_recdtl-netwr.
                add 1 to lv_index.
                read table t_recdtl2 index lv_index.
                lv_nettr = t_recdtl2-netwr.

                case t_recdtl2-shkzg.
                  when 'H'.
                    if t_recdtl2-netwr ne '0.0000'.
                      lv_shkzxt = '-'.
                    endif.
                  when 'S'.
                    if t_recdtl2-netwr ne '0.0000'.
                      lv_shkzxt = ''.
                    endif.
                endcase.
                condense:
                          lv_netwr no-gaps,
                          lv_valtr no-gaps,
                          lv_nettr no-gaps.

                clear lv_cost.
                lv_cost = lv_netwr.
                lv_netwr = lv_cost.
                clear lv_cost.

                lv_cost = lv_nettr.
                lv_nettr = lv_cost.
                clear lv_cost.

                lv_cost = lv_valtr.
                lv_valtr = lv_cost.
                clear lv_cost.
              else.
                lv_netwr = t_recdtl-netwr.
                lv_nettr = t_recdtl-nettr.
                lv_valtr = t_recdtl-valtr.
                if lv_gmlang = 'T'.
                  lv_seqtxt = t_recdtl-seqtr.
                else.
                  lv_seqtxt = t_recdtl-seqen.
                endif.
              endif.

              clear:lv_para.
              lv_para = lv_netwr.
              call function 'ZEM_F001_49'
                exporting
                  i_webtr  = lv_para
                  i_frmt   = ls_t039-zfrmt
                importing
                  e_sonuc_ = lv_netwr.



              clear:lv_para.
              lv_para = lv_valtr.
              call function 'ZEM_F001_49'
                exporting
                  i_webtr  = lv_para
                  i_frmt   = ls_t039-zfrmt
                importing
                  e_sonuc_ = lv_valtr.


              clear:lv_para.
              lv_para = lv_nettr.
              call function 'ZEM_F001_49'
                exporting
                  i_webtr  = lv_para
                  i_frmt   = ls_t039-zfrmt
                importing
                  e_sonuc_ = lv_nettr.


*              netwr lv_netwr lv_netwr.
*              netwr lv_nettr lv_nettr.
*              netwr lv_valtr lv_valtr.

              concatenate '<tr style="font-family: Arial; background-color:#' zem_t013-cbgclr '; font-size:15px" >' into gs_objtxt-line.
              append gs_objtxt-line to gt_objtxt . clear gs_objtxt-line .

              if ls_t005-netbk  = 'X'.
                concatenate '<td style="padding-left:10px;">' lv_seqtxt '</td>' into gs_objtxt-line separated by space .
                append gs_objtxt-line to gt_objtxt . clear gs_objtxt-line .
              endif.

              concatenate '<td style="padding-left:10px;">' lv_shkzg '</td>' into gs_objtxt-line separated by space .
              append gs_objtxt-line to gt_objtxt . clear gs_objtxt-line .

              concatenate '<td style="padding-left:10px;">' lv_shkzx lv_netwr '</td>' into gs_objtxt-line separated by space .
              append gs_objtxt-line to gt_objtxt . clear gs_objtxt-line .

              concatenate '<td style="padding-left:10px;">' t_recdtl-waers '</td>' into gs_objtxt-line separated by space.
              append gs_objtxt-line to gt_objtxt . clear gs_objtxt-line .

              if ( ls_t005-upbdr eq '2' and lv_land1 eq 'TR' ) or ls_t005-upbdr eq '1'.
                concatenate '<td style="padding-left:10px;">' lv_shkzxt lv_nettr '</td>' into gs_objtxt-line separated by space .
                append gs_objtxt-line to gt_objtxt . clear gs_objtxt-line .
                if ls_cariekran-tcurr = 'X'.
                  concatenate '<td style="padding-left:10px;">' lv_shkzxt lv_valtr '</td>' into gs_objtxt-line separated by space .
                  append gs_objtxt-line to gt_objtxt . clear gs_objtxt-line .
                endif.
                concatenate '<td style="padding-left:10px;">' 'TRY' '</td>' into gs_objtxt-line separated by space.
                append gs_objtxt-line to gt_objtxt . clear gs_objtxt-line .
              endif.
              gs_objtxt-line = '</tr>'.

              clear: lv_netwr, lv_nettr, lv_shkzg, lv_shkzx , lv_shkzxt.

            endloop.
            clear lv_index.
          else.
            gs_objtxt-line = ''.
            append gs_objtxt-line  to gt_objtxt.
          endif.

        when 143.
          concatenate 'style="background-color:#' zem_t013-hbgclr  ';border:3px solid ' into  gs_objtxt-line.
          concatenate gs_objtxt-line zem_t013-brdclr ';">' into  gs_objtxt-line separated by space.
        when 144.
          concatenate '<a href="'  gv_url  text-014 gs_receipt-parnr  '"' into gs_objtxt-line.
        when 145.
          concatenate ' style="text-decoration:none;color:#fff;' ' ' into gs_objtxt-line.
        when 146 .
          read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr = '150' binary search.
          concatenate 'text-align:center;">' ls_t001-textl text-026 into gs_objtxt-line.

        when 148 .

          if lv_exttr_dw = 'X'.
            if lv_seqnr eq 291 or lv_seqnr eq 301.
              gs_objtxt-line = ''.

            else.

*          extre indirme
***              clear: gs_objtxt-line .
***              gs_objtxt-line = '</tr><tr><td width="10%">&nbsp;</td><td width="80%" height="40" align="center"'.
***              append gs_objtxt-line  to gt_objtxt.
***
***              clear: gs_objtxt-line .
***              concatenate 'style="background-color:#' zem_t013-hbgclr  ';border:3px solid ' zem_t013-brdclr '">' into  gs_objtxt-line.
***              append gs_objtxt-line  to gt_objtxt.
***
***              clear: gs_objtxt-line .
***
***              if ls_t005-maipg is initial.
***
***                gv_url_2 = gv_url.
***                replace all occurrences of 'a003' in gv_url_2 with `a008` .
***                concatenate '<a href="' gv_url_2 '&request=caridetailrequest2' '"' into gs_objtxt-line .
***
***              else.
***
***                condense gv_url_2 no-gaps.
***                concatenate '<a href="' gv_url_2 '"' into gs_objtxt-line .
***
***              endif.
***
***
***              append gs_objtxt-line  to gt_objtxt.
***
***              clear: gs_objtxt-line .
***              read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr =289.
***              concatenate 'style="text-decoration:none;color:#fff;' 'text-align:center;">' ls_t001-textl  '</a>' into gs_objtxt-line .
***              append gs_objtxt-line  to gt_objtxt.
***
***              clear: gs_objtxt-line .
***              gs_objtxt-line = '<td width="10%">&nbsp;</td></tr>'.
***              append gs_objtxt-line  to gt_objtxt.

            endif.
          endif.
*          extre indirme
        when 165.
          clear: gs_objtxt-line .
          gs_objtxt-line = '<td style="  width: 98%; display: grid;">'.
          append gs_objtxt-line  to gt_objtxt.
          clear:gt_lines,gs_objtxt.
        when 166.
          read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr = '222' binary search.
          concatenate '<br/><span style="font-size:0.7em;">' ls_t001-textl '</span>' into gs_objtxt-line. append gs_objtxt-line  to gt_objtxt.
          concatenate '<span style="font-size:0.7em;padding:5px; 0px;color:#2D9FE8;">' gv_url text-014 gs_receipt-parnr '</span>' into gs_objtxt-line. append gs_objtxt-line  to gt_objtxt.
          read table lt_t001 into ls_t001 with key spras = lv_gmlang seqnr = '223' binary search.
          concatenate '<span style="font-size:0.7em;>' ls_t001-textl '</span>' into gs_objtxt-line. append gs_objtxt-line  to gt_objtxt.
        when others .
          move gt_lines-tdline to gs_objtxt-line.
      endcase.

      append gs_objtxt-line  to gt_objtxt.
      clear : gs_objtxt , gt_lines, ls_t001.
    endloop.

    perform : receiver_data using zem_t013-bukrs,
              send_mail     using lv_msubject i_forgetx changing e_subrc .

    commit work and wait.
    if e_subrc = 0.
      lv_status = 'X'.
    endif.
  endloop.

  if lv_status = 'X'.
    commit work.

  else.
    update zem_t003 set mstat = '5' where accno eq zem_t003-accno
                                    and   formn eq zem_t008-formn
                                    and   seqno eq zem_t008-seqno
                                    and   gsber eq i_gsber .
  endif.

  clear: gt_receipt[], gt_receipt.

endfunction.
                       