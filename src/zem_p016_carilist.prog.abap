***&---------------------------------------------------------------------*
***& Include          ZEM_P016_CARILIST
***&---------------------------------------------------------------------*
**
**
**
***clear: ls_t005.
**  select single * from zem_t005 into ls_t005 where bukrs eq i_bukrs.
**
**
**  select * from zem_t024 into table lt_t024 .
**  translate lv_dork to upper case.
**  select * from t074t into table lt_t074t where koart = lv_dork.
**  translate lv_dork to lower case.
**
**
**  call function 'ZEM_F001_39'
**    exporting
**      i_accno = muskod
**    importing
**      e_accno = muskod.
**  call function 'ZEM_F001_39'
**    exporting
*****      i_accno = satkod
**    importing
**      e_accno = satkod.
**  call function 'ZEM_F001_39'
**    exporting
**      i_accno = satkodlast
**    importing
**      e_accno = satkodlast.
**  call function 'ZEM_F001_39'
**    exporting
**      i_accno = muskodlast
**    importing
**      e_accno = muskodlast.
**
**  if    muskod     is not initial
**    and muskodlast is not initial .
**
**    ls_s001-sign = 'I'.
**    ls_s001-option = 'bt'.
**    ls_s001-low = muskod.
**    ls_s001-high = muskodlast.
**
**    call function 'CONVERSION_EXIT_ALPHA_INPUT'
**      exporting
**        input  = ls_s001-low
**      importing
**        output = ls_s001-low.
**
**    append ls_s001 to gt_s001.
**
**  elseif  muskod     is not initial
**     and  muskodlast is     initial.
**
**    ls_s001-sign = 'I'.
**    ls_s001-option = 'EQ'.
**    ls_s001-low = muskod.
**
**    call function 'CONVERSION_EXIT_ALPHA_INPUT'
**      exporting
**        input  = ls_s001-low
**      importing
**        output = ls_s001-low.
**
**    append ls_s001 to gt_s001.
**
**  endif.
**
**  clear ls_s001.
**
**  if muskodmultiple is not initial  .
**
**    split muskodmultiple  at ','  into table lt_split.
**
**    loop at  lt_split into ls_split .
**      ls_s001-sign = 'I'.
**      ls_s001-option = 'EQ'.
**      ls_s001-low = ls_split.
**
**      call function 'ZEM_F001_39'
**        exporting
**          i_accno = ls_s001-low
**        importing
**          e_accno = ls_s001-low.
**
**      call function 'CONVERSION_EXIT_ALPHA_INPUT'
**        exporting
**          input  = ls_s001-low
**        importing
**          output = ls_s001-low.
**
**      append ls_s001 to gt_s001  .
**    endloop.
**
**    clear ls_s001.
**
**  endif.
**
**  if    satkod     is not initial
**    and satkodlast is not initial .
**
**    ls_s001-sign = 'I'.
**    ls_s001-option = 'bt'.
**    ls_s001-low = satkod.
**    ls_s001-high = satkodlast.
**
**    call function 'ZEM_F001_39'
**      exporting
**        i_accno = ls_s001-low
**      importing
**        e_accno = ls_s001-low.
**    call function 'ZEM_F001_39'
**      exporting
**        i_accno = ls_s001-high
**      importing
**        e_accno = ls_s001-high.
**
**    append ls_s001 to gt_s002.
**
**  elseif  satkod     is not initial
**     and  satkodlast is     initial .
**
**    ls_s001-sign = 'I'.
**    ls_s001-option = 'EQ'.
**    ls_s001-low = satkod.
**
**    call function 'ZEM_F001_39'
**      exporting
**        i_accno = ls_s001-low
**      importing
**        e_accno = ls_s001-low.
**
**    append ls_s001 to gt_s002  .
**  endif.
**  clear: ls_s001,
**         lt_split.
**  if satkodmultiple is not initial .
**
**    split satkodmultiple  at ','  into table lt_split.
**
**    loop at  lt_split into ls_split .
**      ls_s001-sign = 'I'.
**      ls_s001-option = 'EQ'.
**      ls_s001-low = ls_split.
**
**      call function 'ZEM_F001_39'
**        exporting
**          i_accno = ls_s001-low
**        importing
**          e_accno = ls_s001-low.
**      call function 'ZEM_F001_39'
**        exporting
**          i_accno = ls_s001-high
**        importing
**          e_accno = ls_s001-high.
**
**      append ls_s001 to gt_s002  .
**    endloop.
**    clear ls_s001.
**  endif.
**
**  if    odkkod     is not initial
**      and odkkodlast is not initial .
**
**    ls_s016-sign = 'I'.
**    ls_s016-option = 'BT'.
**    ls_s016-low = odkkod.
**    ls_s016-high = odkkodlast.
**    append ls_s016 to gt_s016.
**
**  elseif  odkkod     is not initial
**     and  odkkodlast is     initial .
**
**    ls_s016-sign = 'I'.
**    ls_s016-option = 'EQ'.
**    ls_s016-low = odkkod.
**    append ls_s016 to gt_s016  .
**  endif.
**  clear: ls_s016,
**         lt_split.
**  if odkkodmultiple is not initial  .
**
**    split odkkodmultiple  at ','  into table lt_split.
**
**    loop at  lt_split into ls_split .
**      ls_s016-sign = 'I'.
**      ls_s016-option = 'EQ'.
**      ls_s016-low = ls_split.
**      append ls_s016 to gt_s016  .
**    endloop.
**    clear ls_s016.
**  endif.
**
**  if  blart     is not initial
**    and blartlast is not initial .
**
**    ls_s030-sign = 'I'.
**    ls_s030-option = 'BT'.
**    ls_s030-low = blart.
**    ls_s030-high = blartlast.
**    append ls_s030 to gt_s027.
**
**  elseif  blart     is not initial
**     and  blartlast is     initial .
**
**    ls_s030-sign = 'I'.
**    ls_s030-option = 'EQ'.
**    ls_s030-low = blart.
**    append ls_s030 to gt_s027  .
**  endif.
**  clear: ls_s030,
**         lt_split.
**  if blartmultiple is not initial  .
**
**    split blartmultiple  at ','  into table lt_split.
**
**    loop at  lt_split into ls_split .
**      ls_s030-sign = 'I'.
**      ls_s030-option = 'EQ'.
**      ls_s030-low = ls_split.
**      append ls_s030 to gt_s027  .
**    endloop.
**    clear ls_s030.
**  endif.
**
**  if itemcase eq 'openitems'.
**    concatenate lv_kdate+6(4)  lv_kdate+3(2)  lv_kdate+0(2)  into keydate.
**  elseif itemcase eq 'allitems'.
**    concatenate lv_kdate1+6(4) lv_kdate1+3(2) lv_kdate1+0(2) into keydate1.
**    concatenate lv_kdate2+6(4) lv_kdate2+3(2) lv_kdate2+0(2) into keydate2.
**  endif.
**
**  case umskzcase.
**    when 'in'.
**      lv_umscs = 'X'.
**    when 'out'.
**      lv_umscs = ''.
**    when others.
**      lv_umscs = ''.
**  endcase.
**
**  case blartcase.
**    when 'in'.
**      lv_blrcs = 'X'.
**    when 'out'.
**      lv_blrcs = ''.
**    when others.
**      lv_blrcs = ''.
**  endcase.
**
**  case itemcase.
**    when 'openitems'.
**      lv_itmcs = 'X'.
**    when 'allitems'.
**      lv_itmcs = ''.
**    when others.
**      lv_itmcs = 'X'.
**  endcase.
**
**  delete adjacent duplicates from gt_s001.
**  delete adjacent duplicates from gt_s002.
**
**  data : lv_subitem type c.
**
**  read table lt_fields into ls_fields with key  name = 'subitem'.
**  if  ls_fields-value is not initial.
**    lv_subitem = 'X'.
**  endif.
**
*** Abone numarasının müşteride aranması ..
**  if lv_subitem  = 'X' .
**
**    data lv_taxnum type dfkkbptaxnum-taxnum .
**
**    split muskodmultiple  at ','  into table lt_split.
**
**    if muskod is not initial and lt_split[] is initial .
**      ls_split = muskod .
**      append ls_split to lt_split .
**    endif .
**
**    loop at  lt_split into ls_split .
**
**      ls_s001-sign = 'I'.
**      ls_s001-option = 'EQ'.
**      ls_s001-low = ls_split .
**
**      call function 'CONVERSION_EXIT_ALPHA_INPUT'
**        exporting
**          input  = ls_s001-low
**        importing
**          output = ls_s001-low.
**
**
**      select single taxnum from dfkkbptaxnum into lv_taxnum
**        where partner eq ls_s001-low
**        and   taxtype eq 'TR2' .
**
**      if sy-subrc ne 0 .
**        select single idnumber from but0id into lv_taxnum
**          where partner eq ls_s001-low
**          and   type    eq 'TCNO' .
**      endif .
**
**      if lv_taxnum is not initial .
**
**        select single kunnr from kna1 into ls_s001-low
**          where stcd2 eq lv_taxnum .
**        if sy-subrc ne 0 . clear ls_s001-low . endif .
**
**      endif .
**
**      if ls_s001-low is not initial .
**
**        append ls_s001 to gt_s001  .
**        clear : ls_s001 , muskod .
**
**      endif .
**
**    endloop .
**
**  endif .
**
***  if lv_dork eq 'd'.
***    accdata-mtype = '01'.
***    if lv_denetim = '1'.
***      accdata-mtype = '06'.
***    endif.
***  elseif lv_dork eq 'k'.
***    accdata-mtype = '02'.
***    if lv_denetim = '1'.
***      accdata-mtype = '07'.
***    endif.
***  endif.
**
**  sort gt_s001 by low .
**  delete adjacent duplicates from gt_s001 comparing all fields .
**
**  clear : lv_ortakvkn.
**  clear:ls_fields. read table lt_fields into ls_fields with key  name = 'vkncol'.       lv_ortakvkn = ls_fields-value.
**  if lv_dork eq 'd'.
**
**    call function 'ZEM_F001_25'
**      exporting
**        i_bukrs    = sirkod
**        i_kunnr    = gt_s001
**        i_umskz    = gt_s016
**        i_blart    = gt_s027
**        i_kdate    = keydate
**        i_kdat1    = keydate1
**        i_kdat2    = keydate2
**        i_mstat    = mstat
**        i_alldoc   = alldoc
**        i_detail   = xdetail
**        i_spras    = lv_spras
**        i_umscs    = lv_umscs
**        i_blrcs    = lv_blrcs
**        i_itmcs    = lv_itmcs
**        i_sitms    = lv_sitems
**        i_oitms    = lv_oitems
**        i_satitems = lv_satitems
**        i_mstatus  = lv_mstatus
**        i_gsber    = lv_gsber
**        i_sector   = lv_sector
**        i_netbk    = ls_t005-netbk
**        t_fields   = lt_fields
**        i_denetim  = lv_denetim
**      tables
**        t_kdacc    = kdacc
**        t_toplam   = lt_ttoplam.
**
**  elseif lv_dork eq 'k'.
**
**    call function 'ZEM_F001_24'
**      exporting
**        i_bukrs    = sirkod
**        i_lifnr    = gt_s002
**        i_umskz    = gt_s016
**        i_blart    = gt_s027
**        i_kdate    = keydate
**        i_kdat1    = keydate1
**        i_kdat2    = keydate2
**        i_mstat    = mstat
**        i_alldoc   = alldoc
**        i_detail   = xdetail
**        i_spras    = lv_spras
**        i_umscs    = lv_umscs
**        i_blrcs    = lv_blrcs
**        i_itmcs    = lv_itmcs
**        i_sitms    = lv_sitems
**        i_oitms    = lv_oitems
**        i_musitems = lv_musitems
**        i_mstatus  = lv_mstatus
**        i_gsber    = lv_gsber
**        i_netbk    = ls_t005-netbk
**        t_fields   = lt_fields
**        i_denetim  = lv_denetim
**      tables
**        t_kdacc    = kdacc
**        t_toplam   = lt_ttoplam.
**
**  endif.
**
**  append lines of kdacc to kdaccbuffer.
**
**  sort kdaccbuffer by accno odk.
**
**  delete adjacent duplicates from kdaccbuffer comparing accno.
**
**  "Eğer Satıcı kalemleri seçiliyse bu müşteriye ait satıcı var mı çekilir.
**  if lv_satitems eq 'X' or lv_musitems eq 'X'.
**
**    loop at kdaccbuffer into ls_kdaccbuffer.
**
**      if lv_satitems eq 'X'.
**
**        select single lifnr from kna1 into lv_lifnr where kunnr eq ls_kdaccbuffer-accno.
**
**        if lv_ortakvkn = 'X' and lv_lifnr is initial.
**          select single lfa1~lifnr from lfa1 inner join kna1 on  lfa1~stcd2 =  kna1~stcd2 and lfa1~stcd3 = kna1~stcd3  into lv_lifnr
**              where kna1~kunnr eq ls_kdaccbuffer-accno.
**        endif.
**
**
**        clear ls_s001.
**        ls_s001-sign = 'I'. ls_s001-option = 'EQ'. ls_s001-low = lv_lifnr. append ls_s001 to gt_sb02.
**
**        call function 'ZEM_F001_24'
**          exporting
**            i_bukrs    = sirkod
**            i_lifnr    = gt_sb02
**            i_umskz    = gt_s016
**            i_kdate    = keydate
**            i_kdat1    = keydate1
**            i_kdat2    = keydate2
**            i_mstat    = mstat
**            i_alldoc   = alldoc
**            i_detail   = xdetail
**            i_spras    = lv_spras
**            i_umscs    = lv_umscs
**            i_itmcs    = lv_itmcs
**            i_sitms    = lv_sitems
**            i_oitms    = lv_oitems
**            i_musitems = lv_musitems
**            i_netbk    = ls_t005-netbk
**            i_denetim  = lv_denetim
**            t_fields   = lt_fields
**          tables
**            t_kdacc    = kdacc2.
**
**        loop at kdacc2 into ls_kdacc2.
**          ls_kdacc2-accno = ls_kdaccbuffer-accno.
**          ls_kdacc2-statu = ls_kdaccbuffer-statu.
**          append ls_kdacc2 to kdacc3.
**        endloop.
**
**        clear: kdacc2[], ls_kdacc2, lv_lifnr, gt_sb02[].
**
**      elseif lv_musitems eq 'X'.
**
**        select single kunnr from lfa1 into lv_kunnr where lifnr eq ls_kdaccbuffer-accno.
**
**        if lv_ortakvkn = 'X' and lv_kunnr is initial.
**          select single kna1~kunnr from kna1 inner join lfa1 on  kna1~stcd2 =  lfa1~stcd2 and kna1~stcd3 = lfa1~stcd3  into lv_kunnr
**              where lfa1~lifnr eq ls_kdaccbuffer-accno.
**        endif.
**
**        clear ls_s001.
**        ls_s001-sign = 'I'. ls_s001-option = 'EQ'. ls_s001-low = lv_kunnr. append ls_s001 to gt_sb02.
**
**        call function 'ZEM_F001_25'
**          exporting
**            i_bukrs    = sirkod
**            i_kunnr    = gt_sb02
**            i_umskz    = gt_s016
**            i_kdate    = keydate
**            i_kdat1    = keydate1
**            i_kdat2    = keydate2
**            i_mstat    = mstat
**            i_alldoc   = alldoc
**            i_detail   = xdetail
**            i_spras    = lv_spras
**            i_umscs    = lv_umscs
**            i_itmcs    = lv_itmcs
**            i_sitms    = lv_sitems
**            i_oitms    = lv_oitems
**            i_satitems = lv_satitems
**            i_sector   = lv_sector
**            i_netbk    = ls_t005-netbk
**            t_fields   = lt_fields
**            i_denetim  = lv_denetim
**          tables
**            t_kdacc    = kdacc2.
**
**        loop at kdacc2 into ls_kdacc2.
**          ls_kdacc2-accno = ls_kdaccbuffer-accno.
**          ls_kdacc2-statu = ls_kdaccbuffer-statu.
**          append ls_kdacc2 to kdacc3.
**        endloop.
**
**        clear: kdacc2[], ls_kdacc2, lv_kunnr, gt_sb02[].
**
**      endif.
**
**    endloop.
**
**    loop at kdacc3 into ls_kdacc3.
**
**      if  ls_t005-netbk is not initial.
**
**        append ls_kdacc3 to kdacc.
**
**      else.
**
**        loop at kdacc into ls_kdacc where accno eq ls_kdacc3-accno and waers eq ls_kdacc3-waers.
**          ls_kdacc-netwr = ls_kdacc-netwr + ls_kdacc3-netwr.
**          ls_kdacc-nettr = ls_kdacc-nettr + ls_kdacc3-nettr.
**          modify kdacc from ls_kdacc.
**          exit.
**        endloop.
**        if sy-subrc ne 0.
**          append ls_kdacc3 to kdacc.
**        endif.
**
**      endif.
**    endloop.
**
**  endif.
**
***  abone kalem işlmeleri
**
**  if lv_subitem  = 'X'.
**    data : lt_sub_kacc type standard table of zem_s017,
**           ls_sub_kacc type                   zem_s017.
**
**    lt_sub_kacc = kdacc.
**
**    sort lt_sub_kacc by stcd2.
**    delete adjacent duplicates from lt_sub_kacc comparing stcd2.
**    delete lt_sub_kacc where stcd2 eq space.
**    sort lt_sub_kacc by stcd2.
**    describe table lt_sub_kacc lines lv_count.
**
**    data : lt_tcvknt type zem_tt037,
**           lv_tcvkn  type zem_se044.
**
**    data : lt_gpart type         zem_tt038,
**           ls_gpart type line of zem_tt038.
**
***    loop at lt_sub_kacc into  ls_sub_kacc.
***      ls_gpart-sign = 'I' .
***      ls_gpart-option = 'EQ' .
***      ls_gpart-low = ls_sub_kacc-accno .
***      append ls_gpart to lt_gpart.
***    endloop.
***
***    if sy-subrc ne 0 .
**
**    ls_gpart-sign = 'I' .
**    ls_gpart-option = 'EQ' .
**
**    loop at gt_s001 into ls_s001 .
**
**      call function 'CONVERSION_EXIT_ALPHA_INPUT'
**        exporting
**          input  = ls_s001-low
**        importing
**          output = ls_s001-low.
**
**      ls_gpart-low = ls_s001-low .
**      append ls_gpart to lt_gpart .
**    endloop .
***    endif .
**
**
**    ""tarih
**    data       lv_key_date type sydats.
**    concatenate keydate+0(4) keydate+4(2) keydate+6(2) into lv_key_date.
**    if keydate2 is not initial.
**      concatenate keydate2+0(4) keydate2+4(2) keydate2+6(2) into lv_key_date.
**    endif.
**
**
**    call function 'ZEM_F001_46'
**      exporting
**        i_date   = lv_key_date
**        i_gpart  = lt_gpart
**        i_tcvkn  = lt_tcvknt
**        i_augst  = lv_itmcs
**        i_sirkod = sirkod
**        i_type   = '00'
**      changing
**        tt_kacc  = kdacc.
**
**    data : lv_subitems type standard table of dd07v,
**           ls_subitems type                   dd07v.
**
**
**    select * from dd07v into table lv_subitems where domname = 'ZEM_DO_115' and ddlanguage = 'TR'.
**
**    loop at  lv_subitems into ls_subitems.
**
**      data  : lv_tabix_sub(2) type c,
**              lv_sub_string   type string.
**
**      lv_tabix_sub = sy-tabix.
**      lv_tabix_sub = lv_tabix_sub - 1 .
**
**      concatenate 'subitemlist[' lv_tabix_sub '][val]' into lv_sub_string.
**      clear: ls_fields.
**      read table lt_fields into ls_fields with key  name = lv_sub_string.
**
**      if  ls_fields-value is not initial.
**
**        lv_type  = ls_fields-value.
**        call function 'ZEM_F001_46'
**          exporting
**            i_date  = lv_key_date
**            i_gpart = lt_gpart
**            i_tcvkn = lt_tcvknt
**            i_augst = lv_itmcs
**            i_type  = lv_type
**          changing
**            tt_kacc = kdacc.
**
**      endif.
**
**    endloop.
**
**    sort kdacc by accno.
**    data : lv_accno1      type zem_de_005,
**           lv_statu_durum type c.
**    loop at kdacc into ls_kdacc.
**      if lv_accno1 is initial.
**        lv_accno1 = ls_kdacc-accno.
**        clear:lv_statu_durum.
**      endif.
**
**      if ls_kdacc-accno = lv_accno1 and lv_statu_durum is initial .
**        lv_statu_durum = 'X'.
**      endif.
**
**    endloop.
**
**  endif.
**
********  loop at kdacc into ls_kdacc3 where statu eq 9 .  endloop .
********
********  if sy-subrc eq 0 .
********    clear ls_kdacc3 . ls_kdacc3-statu = '9' .
********    modify kdacc from ls_kdacc3 transporting statu where statu ne '9' .
********  endif .
**
**
**  "Yabancı Ülkelerde TL Cinsinden Bakiye Görünümü
***  select single mandt into sy-mandt from zem_t005 where tlvsb eq '2' and bukrs eq sirkod.
**  select single mandt into sy-mandt from zem_t005 where upbdr eq '2' and bukrs eq sirkod.
**  if sy-subrc eq 0.
**    delete kdacc where land1 ne 'TR' and waers eq 'TRY'.
**  endif.
**
**
**  data : lt_subitems type standard table of dd07v.
**  select * from dd07v into table  lt_subitems   where domname = 'ZEM_DO_115' .
**
***bakiye olan cariler başlagıç.
**  kdacc2[] = kdacc[].
***  if lv_status = '02'.
**  data lv_delete_zero(1).
**  delete adjacent duplicates from kdacc2 comparing accno.
**
**  loop at kdacc2 into ls_kdacc.
**    lv_delete_zero = ''.
**    read table kdacc into ls_kdacc with key netwr = '0.00' accno = ls_kdacc-accno.
**    if sy-subrc = 0.
**      loop at kdacc into ls_kdacc2 where accno = ls_kdacc-accno and  netwr <> '0.00' .
**        lv_delete_zero = 'X'.
**        exit.
**      endloop   .
**      if lv_delete_zero = 'X'..
**        delete kdacc where accno = ls_kdacc-accno and  netwr = '0.00'.
**      endif.
**    endif.
**  endloop.
**
***  endif.
***bakiye olan cariler bitiş.
**  sort kdacc by accno ctype odk .
**  describe table kdacc lines lv_count.
**  lv_accnt = 0.
**
**  loop at kdacc into ls_kdacc.
**    lv_tabix = sy-tabix.
***    if  lv_status <> '02' and ls_kdacc-nettr = 0.
***
***    endif.
**    replace all occurrences of cl_abap_char_utilities=>horizontal_tab in ls_kdacc-accnm with ''.
**    replace all occurrences of cl_abap_char_utilities=>newline        in ls_kdacc-accnm with ''.
**    replace all occurrences of cl_abap_char_utilities=>cr_lf          in ls_kdacc-accnm with ''.
**    replace all occurrences of '/'                                    in ls_kdacc-accnm with ''.
**    replace all occurrences of '#'                                    in ls_kdacc-accnm with ''.
**
**    case ls_kdacc-statu.
**      when '9'.
**        lv_statutext = 'share green'.
**      when '8'.
**        lv_statutext = 'warning-sign yellow'.
**      when '7'.
**        lv_statutext = 'ok-sign blue'.
**      when '1'.
**        lv_statutext = 'ok-sign yellow'.
**      when '2'.
**        lv_statutext = 'flag green'.
**      when '3'.
**        lv_statutext = 'flag red'.
**      when '4'.
**        lv_statutext = 'warning-sign red'.
**      when '5'.
**        lv_statutext = 'remove-sign red'.
**      when '6'.
**        lv_statutext = 'remove'.
**      when others.
**    endcase.
**
**    lv_netwr =  ls_kdacc-netwr.
**    lv_nettr =  ls_kdacc-nettr.
**    condense: lv_netwr no-gaps,
**              lv_nettr no-gaps.
**
**    if ls_kdacc-netwr lt 0 .
**      replace all occurrences of '-' in lv_netwr with ''.
**      lv_shkzg = 'H'.
**      lv_shkzx = '-'.
**
**      lv_shtxt = 'Alacak'.
**    elseif ls_kdacc-netwr gt 0.
**      lv_shkzg = 'S'.
**      lv_shkzx = ''.
**      lv_shtxt = 'Borç'.
**    endif.
**
**    if ls_kdacc-nettr lt 0 .
**      replace all occurrences of '-' in lv_nettr with ''.
**      lv_shkzxt = '-' .
**    else .
**      lv_shkzxt = '' .
**    endif .
**
***alt satır
**
**
**    lv_rowtypetr = lv_rowtypetr = lv_rowtypeen = ''.
**    if  ls_t005-netbk is not initial.
**      if ls_kdacc-ctype = '1' or ls_kdacc-ctype = '3'.
**        lv_rowtypetr = 'Müşteri'.
**        lv_rowtypeen = 'Customer'.
**
**      else.
**        lv_rowtypetr = 'Satıcı'.
**        lv_rowtypeen = 'Vendor'.
**      endif.
**
**      if  ls_kdacc-odk is not initial.
**
**        if ls_kdacc-ctype <> '3'.
**
**          lv_rowodk = ls_kdacc-odk.
**          clear: ls_t024 , lv_gtxttr , lv_gtxten.
***        lv_gtxttr = lv_gtxten = ls_kdacc-odk.
**
**          loop at lt_t024 into ls_t024 where umskz = ls_kdacc-odk.
**            append ls_t024 to lt_t024e.clear: ls_t024.
**          endloop.
**
**          clear: ls_t024.
**          read table lt_t024e into ls_t024 with  key umskz = ls_kdacc-odk spras = 'TR'.
**          if ls_t024 is not initial.
**            concatenate ls_kdacc-odk  '-' ls_t024-umtxt into lv_gtxttr separated by space.
**          endif.
**
**          clear : ls_t024.
**          read table lt_t024e into ls_t024 with  key umskz = ls_kdacc-odk spras = 'EN'.
**          if ls_t024 is not initial.
**            concatenate ls_kdacc-odk  '-' ls_t024-umtxt into lv_gtxten separated by space.
**          endif.
**
**
**          if lv_gtxten  is initial or  lv_gtxttr  is initial.
**            clear: lv_gtxttr ,lv_gtxten.
**            loop at lt_t074t into ls_t074t where shbkz = ls_kdacc-odk.
**              append ls_t074t to lt_t074te. clear: ls_t074t.
**            endloop.
**            clear: ls_t074t.
**            if  lv_gtxttr is initial.
**              read table lt_t074t into ls_t074t with  key shbkz = ls_kdacc-odk spras  = 'TR'.
**              concatenate ls_kdacc-odk  '-' ls_t074t-ltext into lv_gtxttr separated by space.
**            endif.
**
**            clear: ls_t074t.
**            if  lv_gtxten is initial.
**              read table lt_t074t into ls_t074t with  key shbkz = ls_kdacc-odk spras  = 'EN'.
**              concatenate ls_kdacc-odk  '-' ls_t074t-ltext into lv_gtxten separated by space.
**            endif.
**
**
**          endif.
**          concatenate lv_rowtypetr '(' lv_gtxttr ')' into lv_rowtypetr separated by space.
**          concatenate lv_rowtypeen '(' lv_gtxten ')' into lv_rowtypeen separated by space.
**
**        else.
**
**          clear: lv_gtxttr,lv_gtxten,ls_subitems.
**
**          read table lt_subitems into ls_subitems with  key domvalue_l = ls_kdacc-odk ddlanguage = 'TR' .
**          lv_gtxttr = ls_subitems-ddtext.
**
**
**          clear:ls_subitems.
**          read table lt_subitems into ls_subitems with  key domvalue_l = ls_kdacc-odk ddlanguage = 'EN' .
**          lv_gtxten = ls_subitems-ddtext.
**
**
**          concatenate lv_rowtypetr '(' lv_gtxttr ')' into lv_rowtypetr separated by space.
**          concatenate lv_rowtypeen '(' lv_gtxten ')' into lv_rowtypeen separated by space.
**
**        endif.
**      else.
**        lv_rowodk = ''.
**      endif.
**
**
**
**    endif.
**
**
**    if ls_kdacc-nettr lt 0 .
**      replace all occurrences of '-' in lv_nettr with ''.
**      lv_shkzxt = '-' .
**    else .
**      lv_shkzxt = '' .
**    endif .
**
**    if ls_kdacc-accno ne lv_oldacc and lv_accnt eq 0.
**
**      lv_oldacc = ls_kdacc-accno.
**      lv_accnt = 0.
**
**      loop at kdacc into ls_kdaccnt where accno = ls_kdacc-accno.
**        add 1 to lv_accnt.
**      endloop.
**
**
**      lv_mailstat = '0'.
**
**      if lv_accnt > 1.
**        concatenate lv_str1 '{"statu":   "'   ls_kdacc-statu
**                             '","stext": "'   lv_statutext
**                             '","mstat": "'   lv_mailstat
**                             '","accno": "'   ls_kdacc-accno
**                             '","accnm": "'   ls_kdacc-accnm
**                             '","land1": "'   ls_kdacc-land1
**                             '","stcd1": "'   ls_kdacc-stcd1
**                             '","stcd2": "'   ls_kdacc-stcd2
**                             '","telno": "'   ls_kdacc-telno
**                             '","faxno": "'   ls_kdacc-faxno
**                             '","shkzg": "'   lv_shkzg
**                             '","shkzx": "'   lv_shkzx
**                             '","shkzxt":"'   lv_shkzxt
**                             '","shtxt": "'   lv_shtxt
**                             '","netwr": "'   lv_netwr
**                             '","nettr": "'   lv_nettr
**                             '","waers": "'   ls_kdacc-waers
**                             '","chktx": "'   ls_kdacc-chktx
**
**                             '","ndkunnr":[{"statu":"' ls_kdacc-statu
**                             '","stext":"'      lv_statutext
**                             '","accno":"'      ls_kdacc-accno
**                             '","accnm":"'      ls_kdacc-accnm
**                             '","land1":"'      ls_kdacc-land1
**                             '","shkzg":"'      lv_shkzg
**                             '","shkzx":"'      lv_shkzx
**                             '","shkzxt":"'     lv_shkzxt
**                             '","shtxt":"'      lv_shtxt
**                             '","rowType":"'    lv_rowtypetr
**                             '","rowTypeen":"'  lv_rowtypeen
**                             '","odk":"'        lv_rowodk
**                             '","row":"'        ls_kdacc-ctype
**                             '","netwr":"'      lv_netwr
**                             '","nettr":"'      lv_nettr
**                             '","waers":"'      ls_kdacc-waers
**                             '","chbox":'   'false},'
**                             into lv_str1.
**      elseif lv_accnt = 1 and lv_tabix <> lv_count.
**        concatenate lv_str1 '{"statu":"'         ls_kdacc-statu
**                             '","stext":"'       lv_statutext
**                             '","mstat":"'       lv_mailstat
**                             '","accno":"'       ls_kdacc-accno
**                             '","accnm":"'       ls_kdacc-accnm
**                             '","land1":"'       ls_kdacc-land1
**                             '","stcd1":"'       ls_kdacc-stcd1
**                             '","stcd2":"'       ls_kdacc-stcd2
**                             '","telno":"'       ls_kdacc-telno
**                             '","faxno":"'       ls_kdacc-faxno
**                             '","shkzg":"'       lv_shkzg
**                             '","shkzx":"'       lv_shkzx
**                             '","shkzxt":"'      lv_shkzxt
**                             '","shtxt":"'       lv_shtxt
**                             '","netwr":"'       lv_netwr
**                             '","nettr":"'       lv_nettr
**                             '","waers":"'       ls_kdacc-waers
**                             '","chktx":"'       ls_kdacc-chktx
**
**                             '","ndkunnr":[{"statu":"' ls_kdacc-statu
**                             '","stext":"'        lv_statutext
**                             '","accno":"'        ls_kdacc-accno
**                             '","accnm":"'        ls_kdacc-accnm
**                             '","land1":"'        ls_kdacc-land1
**                             '","shkzg":"'        lv_shkzg
**                             '","shkzx":"'        lv_shkzx
**                             '","shkzxt":"'       lv_shkzxt
**                             '","shtxt":"'        lv_shtxt
**                             '","rowType":"'      lv_rowtypetr
**                             '","rowTypeen":"'    lv_rowtypeen
**                             '","odk":"'          lv_rowodk
**                             '","row":"'          ls_kdacc-ctype
**                             '","netwr":"'        lv_netwr
**                             '","nettr":"'        lv_nettr
**                             '","waers":"'        ls_kdacc-waers
**                             '","chbox":'  'false}]},'
**                             into lv_str1.
**      elseif lv_accnt = 1 and lv_tabix = lv_count.
**        concatenate lv_str1 '{"statu":"'      ls_kdacc-statu
**                             '","stext":"'    lv_statutext
**                             '","mstat":"'    lv_mailstat
**                             '","accno":"'    ls_kdacc-accno
**                             '","accnm":"'    ls_kdacc-accnm
**                             '","land1":"'    ls_kdacc-land1
**                             '","stcd1":"'    ls_kdacc-stcd1
**                             '","stcd2":"'    ls_kdacc-stcd2
**                             '","telno":"'    ls_kdacc-telno
**                             '","faxno":"'    ls_kdacc-faxno
**                             '","shkzg":"'    lv_shkzg
**                             '","shkzx":"'    lv_shkzx
**                             '","shkzxt":"'   lv_shkzxt
**                             '","shtxt":"'    lv_shtxt
**                             '","netwr":"'    lv_netwr
**                             '","nettr":"'    lv_nettr
**                             '","waers":"'    ls_kdacc-waers
**                             '","chktx":"'    ls_kdacc-chktx
**
**                             '","ndkunnr":[{"statu":"' ls_kdacc-statu
**                             '","stext":"'        lv_statutext
**                             '","accno":"'        ls_kdacc-accno
**                             '","accnm":"'        ls_kdacc-accnm
**                             '","land1":"'        ls_kdacc-land1
**                             '","shkzg":"'        lv_shkzg
**                             '","shkzx":"'        lv_shkzx
**                             '","shkzxt":"'       lv_shkzxt
**                             '","shtxt":"'        lv_shtxt
**                             '","netwr":"'        lv_netwr
**                             '","rowType":"'      lv_rowtypetr
**                             '","rowTypeen":"'    lv_rowtypeen
**                             '","odk":"'          lv_rowodk
**                             '","row":"'          ls_kdacc-ctype
**                             '","nettr":"'        lv_nettr
**                             '","waers":"'        ls_kdacc-waers
**                             '","chbox":'  'false}]}'
**                             into lv_str1.
**      endif.
**
**      lv_accnt = lv_accnt - 1.
**
**    else.
**
**      if lv_accnt > 1.
**        concatenate lv_str1 '{"netwr":"'        lv_netwr
**                            '","nettr":"'       lv_nettr
**                            '","shkzg":"'       lv_shkzg
**                            '","shkzx":"'       lv_shkzx
**                            '","shkzxt":"'      lv_shkzxt
**                            '","shtxt":"'       lv_shtxt
**                            '","rowType":"'     lv_rowtypetr
**                            '","rowTypeen":"'   lv_rowtypeen
**                            '","odk":"'         ls_kdacc-odk
**                            '","row":"'         ls_kdacc-ctype
**                            '","waers":"'       ls_kdacc-waers '"},'
**                            into lv_str1.
**      elseif lv_accnt = 1 and lv_tabix <> lv_count.
**        concatenate lv_str1 '{"netwr":"'        lv_netwr
**                            '","nettr":"'       lv_nettr
**                            '","shkzg":"'       lv_shkzg
**                            '","shkzx":"'       lv_shkzx
**                            '","shkzxt":"'      lv_shkzxt
**                            '","shtxt":"'       lv_shtxt
**                            '","rowType":"'     lv_rowtypetr
**                            '","rowTypeen":"'   lv_rowtypeen
**                            '","odk":"'         ls_kdacc-odk
**                            '","row":"'         ls_kdacc-ctype
**                            '","waers":"'       ls_kdacc-waers '"}]},'
**                            into lv_str1.
**      elseif lv_accnt = 1 and lv_tabix = lv_count.
**        concatenate lv_str1 '{"netwr":"'        lv_netwr
**                            '","nettr":"'       lv_nettr
**                            '","shkzg":"'       lv_shkzg
**                            '","shkzx":"'       lv_shkzx
**                            '","shkzxt":"'      lv_shkzxt
**                            '","shtxt":"'       lv_shtxt
**                            '","rowType":"'     lv_rowtypetr
**                            '","rowTypeen":"'   lv_rowtypeen
**                            '","odk":"'         ls_kdacc-odk
**                            '","row":"'         ls_kdacc-ctype
**                            '","waers":"'       ls_kdacc-waers '"}]}'
**                            into lv_str1.
**      endif.
**
**      lv_accnt = lv_accnt - 1.
**
**    endif.
**
**    clear: ls_kdacc, lv_netwr, lv_nettr, lv_shkzg, lv_shtxt, lv_shkzx , lv_shkzxt .
**
**  endloop.
**
***
**  create object lcl_serializer
**    exporting
**      data = lt_ttoplam[].
**
**  lcl_serializer->serialize( ).
**  lv_ttoplam = lcl_serializer->get_data( ) .
**
**  concatenate '{"keydate" :"' keydate '","keydate1":"' keydate1 '","keydate2":"' keydate2 '"}' into lv_str3.
**
**
**  concatenate  '[[' lv_str1 '],[' lv_ttoplam '], [' lv_str3 ']]' into responsejson.
