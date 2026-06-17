function zem_f001_09.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_MTYPE) TYPE  ZEM_DE_002 OPTIONAL
*"     VALUE(I_BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(I_GJAHR) TYPE  GJAHR OPTIONAL
*"     VALUE(I_PERIO) TYPE  ZEM_DE_011 OPTIONAL
*"     VALUE(I_KUNNR) TYPE  ZEM_TT001 OPTIONAL
*"     VALUE(I_LIFNR) TYPE  ZEM_TT001 OPTIONAL
*"     VALUE(I_MSTAT) TYPE  ZEM_DE_062 OPTIONAL
*"     VALUE(I_STCD2) TYPE  ZEM_TT012 OPTIONAL
*"     VALUE(I_SUSER) TYPE  UNAME OPTIONAL
*"  EXPORTING
*"     VALUE(E_DATA) TYPE  ZEM_TT011
*"----------------------------------------------------------------------

**
*  data: ls_data     type zem_s011,
*        lv_seqno    type zem_t003-seqno,
*        ls_s001     type zem_s001,
*        lv_guid     type zem_de_022,
*        lv_btype(1) type c,
*        lv_mstat    type zem_de_006,
*        lv_formn    type zem_de_001,
*        lv_loop(1)  type c,
*        ls_t003     type zem_t003,
*        lt_t003     type standard table of zem_t003.
*
*
*  if i_mstat lt 11.
*    move i_mstat to lv_mstat.
*  endif.
*
*  if i_suser is not initial.
*    gr_suser_opt-sign = 'I'.
*    gr_suser_opt-option = 'EQ'.
*    gr_suser_opt-low = i_suser.
*    append gr_suser_opt.
*  endif.
*
*  data : begin of ls_accdata,
*           name1 type text100,
*         end of ls_accdata.
*
*  clear : kna1 , lfa1 , zem_t015 .
*
*  select single aprpg login lglnk from zem_t005 into corresponding fields of zem_t005 where bukrs eq i_bukrs.
*
*  if i_kunnr is not initial.
*
*    loop at i_kunnr into ls_s001.
*
*      call function 'CONVERSION_EXIT_ALPHA_INPUT'
*        exporting
*          input  = ls_s001-low
*        importing
*          output = ls_s001-low.
*
*      if ls_s001-high is not initial.
*
*        call function 'CONVERSION_EXIT_ALPHA_INPUT'
*          exporting
*            input  = ls_s001-high
*          importing
*            output = ls_s001-high.
*
*      endif.
*
*      modify i_kunnr from ls_s001.
*      clear ls_s001.
*
*    endloop.
*
*    if i_mstat ne '12'.
*
*       data: lt_003 type TABLE OF zem_t003,
*            ls_003 type zem_t003,
*            ls_e_data like line of e_data.
*
*      select * from zem_t003 into corresponding fields of table e_data "#EC CI_ALL_FIELDS_NEEDED
*        where bukrs eq i_bukrs
*        and   gjahr eq i_gjahr
*        and   perio eq i_perio
*        and   mtype eq i_mtype.
*
*           clear: ls_t003.
*    loop at lt_t003 into ls_t003.
*      move-corresponding ls_t003 to ls_e_data.
*      append ls_e_data to e_data.
*    endloop.
*
*
*    endif.
*
*
*  elseif i_lifnr is not initial.
*
*    loop at i_lifnr into ls_s001.
*
*      call function 'CONVERSION_EXIT_ALPHA_INPUT'
*        exporting
*          input  = ls_s001-low
*        importing
*          output = ls_s001-low.
*
*      if ls_s001-high is not initial.
*
*        call function 'CONVERSION_EXIT_ALPHA_INPUT'
*          exporting
*            input  = ls_s001-high
*          importing
*            output = ls_s001-high.
*
*      endif.
*
*      modify i_lifnr from ls_s001.
*      clear ls_s001.
*
*    endloop.
*  clear: lt_003 , ls_003 .
*           data: ls_edata like line of e_data.
*
*    if i_mstat ne '12'.
*
*
*      select * from zem_t003 into corresponding fields of table lt_003 "#EC CI_ALL_FIELDS_NEEDED
*        where bukrs eq i_bukrs
*        and   gjahr eq i_gjahr
*        and   perio eq i_perio
*        and   mtype eq i_mtype.
**      and   ernam in gr_suser_opt.
*
*           loop at lt_003 INTO ls_003.
*          clear ls_edata.
*          MOVE-CORRESPONDING ls_003 to ls_edata.
*          append ls_edata to e_data.
*          ENDLOOP.
*
*
*    endif.
*
*
*  elseif i_stcd2 is not initial.
*
*    if i_mstat ne '12'.
*      clear : lt_003, ls_003 , ls_edata.
*      select * from zem_t003 into corresponding fields of table lt_003 "#EC CI_ALL_FIELDS_NEEDED
*       where bukrs eq i_bukrs
*       and   gjahr eq i_gjahr
*       and   perio eq i_perio
*       and   mtype eq i_mtype
*       and   stcd2 in i_stcd2.
**      and   ernam in gr_suser_opt.
*
*             loop at lt_003 INTO ls_003.
*          clear ls_edata.
*          MOVE-CORRESPONDING ls_003 to ls_edata.
*          append ls_edata to e_data.
*          ENDLOOP.
*
*
*    endif.
*  else.
*    if i_mstat ne '12'.
*      clear: lt_003 ,
*            ls_003 ,
*            ls_edata .
*
*      select * from zem_t003 into corresponding fields of table lt_003 "#EC CI_ALL_FIELDS_NEEDED
*        where bukrs eq i_bukrs
*        and   gjahr eq i_gjahr
*        and   perio eq i_perio
*        and   mtype eq i_mtype.
**      and   ernam in gr_suser_opt.
*
*        loop at lt_003 INTO ls_003.
*          clear ls_edata.
*          MOVE-CORRESPONDING ls_003 to ls_edata.
*          append ls_edata to e_data.
*          ENDLOOP.
*
*    endif.
*
*  endif.
*
**
*  if i_mstat ne '12'.
*
*
*    sort e_data by formn ascending seqno descending.
*    delete adjacent duplicates from e_data comparing formn.
*
*  else.
*    select * from zem_t003 "#EC CI_ALL_FIELDS_NEEDED
*               where seqno ne '001'   and
*                     perio eq i_perio and
*                     gjahr eq i_gjahr and
*                     bukrs eq i_bukrs and
*                     mtype eq i_mtype.
*
*      select max( seqno ) into lv_seqno from zem_t003 where formn eq zem_t003-formn.
*
*      lv_formn = zem_t003-formn.
*
*      clear: zem_t003.
*
*      select * from zem_t003 into ls_t003 up to 1 rows   where formn eq lv_formn and "#EC CI_ALL_FIELDS_NEEDED
*                                                               seqno eq lv_seqno
**                                                              ernam IN gr_suser_opt
*                                                              order by primary key.
*      endselect.
*
*
*      lv_loop = 0.
*      loop at lt_t003 into ls_t003 where formn eq ls_t003-formn.  "#EC CI_STDSEQ
*        lv_loop = 1.
*      endloop.
*
*      if lv_loop eq 0 and ls_t003-mstat ne '5' and ls_t003-mstat ne '6'.
*
*
*        append ls_t003 to lt_t003.
*        clear: ls_t003.
*
*      endif.
*
*      clear: lv_loop, lv_seqno, zem_t003.
*
*    endselect.
*    data: lt_e_data type zem_tt011,
*          ls_e_data like line of lt_e_data.
*    clear: ls_t003.
*    loop at lt_t003 into ls_t003.
*      move-corresponding ls_t003 to ls_e_data.
*      append ls_e_data to lt_e_data.
*    endloop.
*    e_data =  lt_e_data.
*  endif.
*
*
*  if i_mstat eq '1'.
*    delete e_data where mstat ne lv_mstat and mstat ne '7' and  mstat ne '2' and mstat ne '3' and mstat ne '4' and mstat ne '6'.  "#EC CI_STDSEQ
*  elseif i_mstat eq '10'.
*    delete e_data where mstat ne '2' and mstat ne '3' and mstat ne '4' and mstat ne '6'.  "#EC CI_STDSEQ
*  elseif i_mstat eq '11'.
*    delete e_data where mstat ne '1' and mstat ne '7'  .  "#EC CI_STDSEQ
*  elseif i_mstat eq '12'.
*
*  elseif i_mstat ne ''.
*    delete e_data where mstat ne lv_mstat.  "#EC CI_STDSEQ
*  endif.
*
*  if gr_suser_opt-low is not initial.
*    delete e_data where ernam ne gr_suser_opt-low. "#EC CI_STDSEQ
*  endif.
*
*  loop at e_data into ls_data.
*
*    select ddtext into ls_data-mtext from dd07t up to 1 rows  where domname eq 'ZEM_DE_002'
*                                                             and domvalue_l eq ls_data-mtype order by primary key.
*    endselect.
*
*    select ddtext into ls_data-mstxt from dd07t up to 1 rows where domname eq 'ZEM_DE_006'
*                                                            and domvalue_l eq ls_data-mstat
*                                                            and ddlanguage eq 'T'  order by primary key.
*    endselect.
*
*    select * from zem_t010 up to 1 rows where formn eq ls_data-formn "#EC CI_ALL_FIELDS_NEEDED
*                                          and statu eq ls_data-mstat
*                                          and seqno eq ls_data-seqno order by primary key.
*    endselect.
*
*
*    move : zem_t010-appdt to ls_data-appdt ,
*           zem_t010-reasn to ls_data-apprs ,
*           zem_t010-uresn to ls_data-uresn ,
*           zem_t010-uname to ls_data-uname ,
*           zem_t010-netwr to ls_data-appnt ,
*           zem_t010-waers to ls_data-appwr ,
*           zem_t010-appuz to ls_data-appuz ,
*           zem_t010-email to ls_data-appem ,
*           zem_t010-rplyn to ls_data-rplyn ,
*           zem_t010-dcoun to ls_data-appdc .
*
*
*    select count( * ) from zem_t014 into ls_data-appacnt where formn eq zem_t010-formn.
*
*    select guuid into lv_guid from zem_t008 up to 1 rows
*                              where formn eq zem_t010-formn
*                                and  seqno eq zem_t010-seqno
*          order by primary key.
*    endselect.
*
*
*    concatenate 'a005.htm?formn=' zem_t010-formn '&seqno=' zem_t010-seqno '&parnr=' zem_t010-parnr '&guid=' lv_guid into ls_data-appsrc.
*
*    concatenate zem_t005-aprpg '?formn=' zem_t010-formn '&seqno=' zem_t010-seqno '&parnr=' zem_t010-parnr '&guid=' lv_guid into ls_data-appurl.
*
*    if zem_t005-login eq 'X'.
*      concatenate zem_t005-lglnk '?formn=' zem_t010-formn '&seqno=' zem_t010-seqno '&parnr=' zem_t010-parnr '&guid=' lv_guid '&bukrs=' i_bukrs into ls_data-applgn.
*    endif.
*
*    ls_data-srtwr = ls_data-netwr.
*    netwr  ls_data-netwr ls_data-netwr .
*    date   ls_data-appdt ls_data-appdt.
*    date   ls_data-erdat ls_data-erdat.
*    uzeit  ls_data-appuz ls_data-appuz.
*
*    "Eğer gönderilemeyen Mutabakat ise zem_t010 boş olacağı için cari numarası BA-BS z'li tablolarından çekiliyor.
*    if zem_t010-accno is initial.
*
*
*      select stcd2 bukrs gjahr perio from zem_t003 into corresponding fields of zem_t003 up to 1 rows
*               where formn eq ls_data-formn
*                 and seqno eq ls_data-seqno
*         order by primary key.
*      endselect.
*
*
*      if i_mtype eq '03'.
*
*        select accno into zem_t010-accno from zem_t051 up to 1 rows
*                                         where stcd2 eq zem_t003-stcd2
*                                         and bukrs eq zem_t003-bukrs
*                                         and gjahr eq zem_t003-gjahr
*                                         and perio eq zem_t003-perio order by primary key.
*        endselect.
*
*      elseif i_mtype eq '04'.
*
*        select accno into zem_t010-accno from zem_t050 up to 1 rows
*                                         where stcd2 eq zem_t003-stcd2
*                                         and bukrs eq zem_t003-bukrs
*                                         and gjahr eq zem_t003-gjahr
*                                         and perio eq zem_t003-perio order by primary key.
*        endselect.
*      endif.
*
*    endif.
*
*    if i_mtype eq '03'.
*
*
*      select btype into lv_btype from zem_t051 up to 1 rows
*                                 where stcd2 eq ls_data-stcd2
*                                   and accno eq zem_t010-accno order by primary key.
*      endselect.
*
*    elseif i_mtype eq '04'.
*
*
*      select btype into lv_btype from  zem_t050 up to 1 rows
*                                 where stcd2 eq ls_data-stcd2
*                                   and accno eq zem_t010-accno order by primary key.
*      endselect.
*
*
*    endif.
*
*    if lv_btype = 'D'.
*      select single name1 from kna1 into corresponding fields of ls_accdata
*                         where kunnr eq zem_t010-accno.
*
*    elseif lv_btype = 'K'.
*      select single name1 from lfa1 into corresponding fields of ls_accdata
*                         where lifnr eq zem_t010-accno.
*    endif.
*
*    perform user_exit_account_name(zem_p000) using lv_btype   "#EC PF_NUM_ARG
*                                                   zem_t010-accno
*                                          changing ls_accdata-name1 .
*
*    move : ls_accdata-name1 to ls_data-name1.
*
*    select single name1 namev from zem_t015 into corresponding fields of zem_t015 where parnr eq zem_t010-parnr .
*
*    concatenate zem_t015-name1 zem_t015-namev into ls_data-appnm separated by space .
*
*    modify e_data from ls_data . clear : ls_data, zem_t010, ls_accdata, zem_t008.
*
*  endloop .

return.

endfunction.
