function zem_f001_54.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_MTYPE) TYPE  ZEM_DE_002
*"     REFERENCE(I_BUKRS) TYPE  BUKRS
*"     REFERENCE(I_GJAHR) TYPE  GJAHR
*"     REFERENCE(I_PERIO) TYPE  ZEM_DE_011
*"     VALUE(I_KUNNR) TYPE  ZEM_TT001 OPTIONAL
*"     VALUE(I_LIFNR) TYPE  ZEM_TT001 OPTIONAL
*"     VALUE(I_MSTAT) TYPE  ZEM_DE_006 OPTIONAL
*"     VALUE(I_UNAME) TYPE  UNAME OPTIONAL
*"     VALUE(I_ALLDOC) TYPE  XFELD OPTIONAL
*"     VALUE(I_STCD2) TYPE  ZEM_TT012 OPTIONAL
*"     VALUE(I_RESEND) TYPE  XFELD OPTIONAL
*"  TABLES
*"      E_STCDCOL TYPE  ZEM_TT002
*"----------------------------------------------------------------------
*  types : begin of ty_vkn_zem_t003,
*            formn type zem_t003-formn,
*            seqno type zem_t003-seqno,
*            stcd2 type zem_t003-stcd2,
*            mstat type zem_t003-mstat,
*          end of ty_vkn_zem_t003.
*
*
*
**  data : begin of lt_itab_data  occurs 0 .
**      include type zem_t050_short .
**  data : fname type char2,
**         end of lt_itab_data .
*
**  data : begin of lt_itab  occurs 0 .
**      include type zem_t050 .
**  data : fname type char2,
**         end of lt_itab .
*
*
*
**         types: begin of lty_itab,
**           BUKRS       type               BUKRS,
**            BELNR      type             BELNR_D,
**            GJAHR       type            GJAHR,
**            PERIO           type        ZEM_DE_011,
**            BTYPE       type            ZEM_DE_042,
**            BLART       type            BLART,
**            BLDAT       type            BLDAT,
**            WAERS       type            WAERS,
**            XCPDK       type            XCPDK,
**            NAME1       type            TEXT80,
**            ACCNO       type            ZEM_DE_020,
**            LAND1       type            LAND1_GP,
**            STCD1       type            STCD1,
**            STCD2       type            STCD2,
**            USNAM       type            USNAM,
**            CPUDT       type           CPUDT,
**            WTAMN      type             ZEM_DE_012,
**            WTXAM      type            ZEM_DE_013,
**            WNTAM      type             ZEM_DE_014,
**            DTAMN       type            ZEM_DE_015,
**            DTXAM       type            ZEM_DE_016,
**            DNTAM       type            ZEM_DE_017,
**              ERDAT     type            ERDAT,
**              ERZET     type            ERZET,
**            fname type char2,
**           END OF  LTY_ITAB.
*
*           types: begin of ttltt_itab,
*           bukrs type               BUKRS,
*           GJAHR       type            GJAHR,
*           perio    type        ZEM_DE_011,
*           stcd2 type            STCD2,
*             fname type char2,
*              DNTAM       type            ZEM_DE_017,
*              STCD1       type            STCD1,
*              LAND1       type            LAND1_GP,
*             BTYPE       type            ZEM_DE_042,
*              ACCNO       type            ZEM_DE_020,
*              XCPDK       type            XCPDK,
*             NAME1       type            TEXT80,
*             END OF ttltt_itab.
*
*             types: BEGIN OF tt_itab_temp_Sel,
*               stcd2 type stcd2,
*               accno type ZEM_DE_020,
*               end of tt_itab_temp_Sel.
*
*
*
*           data: lt_itab type table of ttltt_itab,
*                 ls_itab type ttltt_itab.
*
*  data : begin of lt_stdc occurs 0   ,
*           stcd2 type c length 11,
*           dntam type p length 12 decimals 2,
*           dnetm type p length 12 decimals 2,
*           dbsta type p length 12 decimals 2,
*           dbstm type p length 12 decimals 2,
*           invcn type i,
*           invbs type i,
*         end of lt_stdc.
*  data : lt_itab_temp type table of tt_itab_temp_Sel ,
*        ls_itab_temp type tt_itab_temp_Sel.
*     data : begin of lt_kunnr occurs 0 ,
*           kunnr type kunnr,
*           name1 type c length 35,
*         end of lt_kunnr .
*  data : begin of lt_lifnr occurs 0 ,
*           lifnr type lifnr,
*           name1 type c length 35,
*         end of lt_lifnr .
*  data : begin of lt_t017 occurs 0  ,
*           accno type zem_de_005,
*           btype type zem_de_018,
*           bares type xubname,
*           bsres type xubname,
*           cares type xubname,
*         end of lt_t017     .
*  data : begin of ls_mtb,
*           netwr type char20,
*           dcoun type zem_de_025,
*         end of ls_mtb.
*  data :  lt_t018  type zem_t018 occurs 0 with header line,
*         lv_seqno type zem_t003-seqno,
*         lv_formn type zem_t003-formn.
*
*  data lv_sort_status type c.
*
*  data : "ls_t050_short   type zem_t050_short,
*"         lt_t050_short   type standard table of zem_t050_short,
*
*
*"         lt_t051_short   type standard table of zem_t051_short,
*"         ls_t051_short   type zem_t051_short,
*
*
*         ls_vkn_zem_t003 type ty_vkn_zem_t003,
*         lt_vkn_zem_t003 type standard table of ty_vkn_zem_t003.
*
*
**-
*  select * from zem_t004 up to 1 rows order by primary key .  "#EC CI_ALL_FIELDS_NEEDED
*endselect .
*
*
*  select * from zem_t017 into corresponding fields of table lt_t017 where bukrs eq i_bukrs. "#EC CI_ALL_FIELDS_NEEDED
*
**
*  lv_sort_status = 'X'.
*  case i_mtype .
*    when '03' . " BA
*
*        data: lt_short type TABLE OF zem_t050_short,
*            ls_short  type zem_t050_short,
*            le_stcdcol type ZEM_S002.
*
*      select * from zem_t051_short into corresponding fields of table lt_short where bukrs eq i_bukrs "#EC CI_ALL_FIELDS_NEEDED
*                                                                              and   gjahr eq i_gjahr
*                                                                              and   perio eq i_perio
*                                                                              and   stcd2 in i_stcd2.
*
*        clear ls_short.
*        loop at lt_short into ls_short.
*         clear le_stcdcol.
*        MOVE-CORRESPONDING ls_short to le_stcdcol.
*        append le_stcdcol to e_stcdcol.
*        endloop.
*
*      if sy-subrc ne 0.
**        select * from zem_t051 into corresponding fields of table lt_itab where bukrs eq i_bukrs "#EC CI_ALL_FIELDS_NEEDED
**                                                                          and   gjahr eq i_gjahr
**                                                                          and   perio eq i_perio
**                                                                          and   stcd2 in i_stcd2.
*      else.
*        clear:  lv_sort_status .
*      endif.
*
*
*    when '04' . " BS
*clear: lt_short , ls_short, le_stcdcol.
*
**      select * from zem_t050_short into corresponding fields of table lt_short where bukrs eq i_bukrs "#EC CI_ALL_FIELDS_NEEDED
**                                                                              and   gjahr eq i_gjahr
**                                                                              and   perio eq i_perio
**                                                                              and   stcd2 in i_stcd2.
*
*clear ls_short.
*        loop at lt_short into ls_short.
*         clear le_stcdcol.
*        MOVE-CORRESPONDING ls_short to le_stcdcol.
*        append le_stcdcol to e_stcdcol.
*        endloop.
*
*      if sy-subrc ne 0.
*
**        select bukrs gjahr perio stcd2 dntam stcd1 land1 btype accno xcpdk name1 from zem_t050 into corresponding fields of table lt_itab where bukrs eq i_bukrs "#EC CI_ALL_FIELDS_NEEDED
**                                                                          and   gjahr eq i_gjahr
**                                                                          and   perio eq i_perio
**                                                                          and   stcd2 in i_stcd2.
*      else.
*        clear:  lv_sort_status .
*      endif.
*    when '05' . " BA-BS
*
**      select  bukrs gjahr perio stcd2 dntam stcd1 land1 btype accno xcpdk name1 from zem_t050 into corresponding fields of table lt_itab  where  bukrs eq i_bukrs "#EC CI_ALL_FIELDS_NEEDED
**                                                                          and   gjahr eq i_gjahr
**                                                                          and   perio eq i_perio
**                                                                          and   stcd2 in i_stcd2.
*
*      move 'BS' to ls_itab-fname .
*
*      modify lt_itab from ls_itab
*      TRANSPORTING fname
*      where fname eq ls_itab-fname . "#EC CI_STDSEQ
*
**      select * from zem_t051 appending corresponding fields of table lt_itab "#EC CI_ALL_FIELDS_NEEDED
**        where bukrs eq i_bukrs
**        and   gjahr eq i_gjahr
**        and   perio eq i_perio
**        and   stcd2 in i_stcd2.
*
*      move 'BA' to ls_itab-fname .
*
*      modify lt_itab from ls_itab
*      transporting fname
*        where fname eq ls_itab-fname .  "#EC CI_STDSEQ
*
*  endcase .
*
*
** Collect Table ..
*
*  if lv_sort_status = 'X'. "Özetten gelen veri varsa collect gerek kalmıyor
*
*    select * from : lfa1 into corresponding fields of table lt_lifnr , "#EC CI_ALL_FIELDS_NEEDED
*                    kna1 into corresponding fields of table lt_kunnr .  "#EC CI_ALL_FIELDS_NEEDED
*
*    sort lt_lifnr by lifnr.
*    sort lt_kunnr by kunnr.
*    sort lt_t017   by accno btype bares bsres.
*
*    loop at lt_itab into ls_itab .
*
*      move : ls_itab-stcd2 to lt_stdc-stcd2 .
*
*      case i_mtype .
*        when '03' or '04' . " BA-BS .
*
*          move :  ls_itab-dntam to lt_stdc-dntam ,
*                 ls_itab-dntam to lt_stdc-dnetm ,
*                 1             to lt_stdc-invcn .
*
*
*        when '05' .
*
*          if ls_itab-fname eq 'BA' .
*            move : ls_itab-dntam to lt_stdc-dntam ,
*                   ls_itab-dntam to lt_stdc-dnetm ,
*                   1             to lt_stdc-invcn .
*          else .
*            move : ls_itab-dntam to lt_stdc-dbsta ,
*                   ls_itab-dntam to lt_stdc-dbstm ,
*                   1             to lt_stdc-invbs .
*          endif .
*
*      endcase .
*
*      collect lt_stdc .
*
*    endloop .
*
*
*
*
*    if lv_sort_status = 'X'.
*
** BA/BS Tutarı altında kalan carilerin sildirilmesi için ..
*      if i_mtype ne '05' .
*        delete lt_stdc where dnetm lt zem_t004-netwr . "#EC CI_STDSEQ
*      else ." Hem BA sı Hem BS si 5bin altındaysa ..
*        delete lt_stdc where dnetm lt zem_t004-netwr "#EC CI_STDSEQ
*                       and   dbstm lt zem_t004-netwr .
*      endif .
*
*
*    else.
*      if i_mtype ne '05' .
*        delete e_stcdcol where dnetm lt zem_t004-netwr . "#EC CI_STDSEQ
*      else ." Hem BA sı Hem BS si 5bin altındaysa ..
*        delete e_stcdcol where dnetm lt zem_t004-netwr and   dbstm lt zem_t004-netwr . "#EC CI_STDSEQ
*      endif .
*    endif.
**
*
*
*
*
*    sort lt_itab by stcd2.
*    loop at lt_stdc .
*
*      move-corresponding lt_stdc to e_stcdcol .
*
*      read table lt_itab into ls_itab with key stcd2 = lt_stdc-stcd2 binary search .
*
*
*      move : ls_itab-stcd1 to e_stcdcol-stcd1 ,
*             ls_itab-land1 to e_stcdcol-land1 ,
*             'TRY'         to e_stcdcol-waers .
*
*      case ls_itab-btype .
*        when 'D' .
*
*          read table lt_kunnr with key kunnr = ls_itab-accno binary search .
*          move lt_kunnr-name1 to e_stcdcol-name1 .
*
*          if i_alldoc ne 'X' .
*            case i_mtype .
*              when '03' .
*                read table lt_t017  with key accno = ls_itab-accno "#EC CI_STDSEQ
*                                             btype = 'D'
*                                             bares = i_uname binary search.
*                if sy-subrc ne 0 . continue . endif .
*              when '04' .
*                read table lt_t017  with key accno = ls_itab-accno "#EC CI_STDSEQ
*                                             btype = 'D'
*                                             bsres = i_uname binary search.
*                if sy-subrc ne 0 . continue . endif .
*            endcase .
*          endif .
*        when 'K' .
*          read table lt_lifnr with key lifnr = ls_itab-accno binary search .
*          move lt_lifnr-name1 to e_stcdcol-name1 .
*
*          if i_alldoc ne 'X' .
*            case i_mtype .
*              when '03'.
*                read table lt_t017  with key accno = ls_itab-accno "#EC CI_STDSEQ
*                                             btype = 'K'
*                                             bares = i_uname binary search.
*                if sy-subrc ne 0 . continue .  endif .
*              when '04'.
*                read table lt_t017  with key accno = ls_itab-accno "#EC CI_STDSEQ
*                                             btype = 'K'
*                                             bsres = i_uname binary search.
*                if sy-subrc ne 0 . continue .  endif .
*            endcase .
*          endif  .
*      endcase .
*
*      perform user_exit_account_name(zem_p000) using    ls_itab-btype   "#EC PF_NUM_ARG
*                                                        ls_itab-accno
*                                               changing e_stcdcol-name1 .
*
*      if ls_itab-xcpdk eq 'X' .
*        move ls_itab-name1 to e_stcdcol-name1 .
*      endif .
*
**
*      if e_stcdcol-stcd2 is initial .
*
*        e_stcdcol-stcd2 = '0000000001' .
*        e_stcdcol-name1 = 'Hatalı Kayıtlar Mevcut!!!' .
*        e_stcdcol-statu = '4'.
*
*      else.
*
*        clear:lv_formn,lv_seqno.
*        select  max( formn ) from zem_t003 into lv_formn where stcd2 eq e_stcdcol-stcd2
*                                                               and   bukrs eq i_bukrs
*                                                               and   mtype eq i_mtype
*                                                               and   gjahr eq i_gjahr
*                                                               and   perio eq i_perio.
*        if lv_formn is not initial.
*
*          e_stcdcol-formn = lv_formn.
*
*          select  max( seqno ) from zem_t003 into lv_seqno where formn eq lv_formn
*                                                                 and   stcd2 eq e_stcdcol-stcd2
*                                                                 and   bukrs eq i_bukrs
*                                                                 and   mtype eq i_mtype
*                                                                 and   gjahr eq i_gjahr
*                                                                 and   perio eq i_perio.
*
*
*          if lv_seqno is not initial.
*            e_stcdcol-seqno = lv_seqno.
*            select * from zem_t003 up to 1 rows where formn eq lv_formn "#EC CI_ALL_FIELDS_NEEDED
*                                                  and stcd2 eq e_stcdcol-stcd2
*                                                  and bukrs eq i_bukrs
*                                                  and seqno eq lv_seqno
*                                                  and mtype eq i_mtype
*                                                  and gjahr eq i_gjahr
*                                                  and perio eq i_perio
*                                                  order by primary key.
*            endselect.
*          endif.
*        endif.
*
*        e_stcdcol-statu = zem_t003-mstat.
*
*
*        if i_resend eq 'X'.
*
*          if zem_t003-mstat eq '3'.
*
*            e_stcdcol-rstat = '1'.
*
*          elseif lv_seqno ne '001' and ( zem_t003-mstat eq '1' or zem_t003-mstat eq '2' or zem_t003-mstat eq '3' ).
*
*            e_stcdcol-rstat = '2'.
*
*          endif.
*
*
*          if zem_t003-mstat eq '3'.
*
*            select netwr dcoun into corresponding fields of ls_mtb from zem_t010 as t010 up to 1 rows   where formn eq zem_t003-formn
*                                                                                                          and seqno eq zem_t003-seqno
*                                                                                                          and statu ne 1
*                                                                                                          order by primary key.
*            endselect.
*
*            e_stcdcol-ansnt = ls_mtb-netwr.
*            e_stcdcol-ansdc = ls_mtb-dcoun.
*
*            case i_mtype .
*              when '03' .
*                e_stcdcol-refam = e_stcdcol-ansnt.
*                e_stcdcol-refcn = e_stcdcol-ansdc.
*              when '04'.
*                e_stcdcol-refam = e_stcdcol-dntam.
*                e_stcdcol-refcn = e_stcdcol-invcn.
*
*                netwr e_stcdcol-refam e_stcdcol-refam.
*            endcase.
*
*          elseif zem_t003-mstat eq '2' or zem_t003-mstat eq '1'.
*
*            select netwr dcoun into corresponding fields of ls_mtb from zem_t003 up to 1 rows  where  formn eq zem_t003-formn
*                                                                                                  and mtype eq i_mtype
*                                                                                                  and seqno eq zem_t003-seqno order by primary key.
*            endselect.
*
*            if zem_t003-mstat eq '2'.
*              e_stcdcol-ansnt = ls_mtb-netwr.
*              e_stcdcol-ansdc = ls_mtb-dcoun.
*            endif.
*
*            e_stcdcol-refam = ls_mtb-netwr.
*            e_stcdcol-refcn = ls_mtb-dcoun.
*
*            netwr e_stcdcol-ansnt e_stcdcol-ansnt.
*            netwr e_stcdcol-refam e_stcdcol-refam.
*
*            if zem_t003-mstat eq '1'.
*              e_stcdcol-ansnt = ''.
*              e_stcdcol-ansdc = ''.
*            endif.
*
*          endif.
*
*        endif.
*
*        if e_stcdcol-statu is initial. e_stcdcol-statu = '9'. endif.
*
*      endif .
*
*      netwr e_stcdcol-dntam e_stcdcol-dntam .
*      netwr e_stcdcol-dbsta e_stcdcol-dbsta .
*
*      append e_stcdcol.
*
*      clear: e_stcdcol, zem_t003, lv_seqno, ls_mtb.
*
*    endloop .
*
*
**  endif.
** Statu ..
*
*    lt_itab_temp[] = lt_itab[] .
*
*
*
*
*  endif.
*
*  if lv_sort_status is initial and e_stcdcol[] is not initial.
*
*    case i_mtype .
*      when '03' . " BA
*        select stcd2 accno from zem_t051 into corresponding fields of table lt_itab_temp  for all entries in e_stcdcol where stcd2 = e_stcdcol-stcd2 and
*                                                                                                                         bukrs eq i_bukrs            and
*                                                                                                                         gjahr eq i_gjahr            and
*                                                                                                                         perio eq i_perio .
*      when '04' . " BS
*        select stcd2 accno from zem_t050 into corresponding fields of table lt_itab_temp  for all entries in e_stcdcol where stcd2 = e_stcdcol-stcd2 and
*                                                                                                                         bukrs eq i_bukrs            and
*                                                                                                                         gjahr eq i_gjahr            and
*                                                                                                                         perio eq i_perio .
*    endcase.
*  endif.
*
*  sort lt_itab_temp by stcd2 accno .
*  delete adjacent duplicates from lt_itab_temp comparing stcd2 accno .
*
*  if lv_sort_status is initial.
*
*    select  t03~formn   t03~seqno  t03~stcd2  t03~mstat   from zem_t003  as t03
*      INNER JOIN zem_t003 as newt03 on t03~formn = newt03~formn
*      into corresponding fields of table lt_vkn_zem_t003
*
*          where newt03~bukrs eq i_bukrs   and
*                newt03~mtype eq i_mtype   and
*                newt03~gjahr eq i_gjahr   and
*                t03~seqno    eq ( SELECT MAX( seqno ) FROM zem_t003   where formn = newt03~formn ) and
*                newt03~perio eq i_perio   GROUP BY t03~formn t03~seqno  t03~stcd2  t03~mstat  .
*
*  endif.
*
*  sort lt_vkn_zem_t003 by stcd2.
*  data lv_ok .
*  loop at e_stcdcol where stcd2 ne '0000000001' . "#EC CI_STDSEQ
*
*    "read table lt_itab with key stcd2 = e_stcdcol-stcd2 .
*
*    if lv_sort_status is initial.
*
*
*
*      clear:ls_vkn_zem_t003,e_stcdcol-statu , e_stcdcol-formn , e_stcdcol-seqno .
*
*      read table lt_vkn_zem_t003 into ls_vkn_zem_t003 with  key stcd2 = e_stcdcol-stcd2 binary search.
*      if ls_vkn_zem_t003 is not initial.
*        e_stcdcol-formn = ls_vkn_zem_t003-formn.
*        e_stcdcol-statu = ls_vkn_zem_t003-mstat.
*        e_stcdcol-seqno = ls_vkn_zem_t003-seqno.
*
*      endif.
*
*      if ls_vkn_zem_t003-mstat eq '3'.
*        clear:ls_mtb.
*        select netwr dcoun into corresponding fields of ls_mtb from zem_t010 as t010 up to 1 rows   where formn eq ls_vkn_zem_t003-formn
*                                                                                                      and seqno eq ls_vkn_zem_t003-seqno
*                                                                                                      and statu ne 1
*                                                                                                      order by primary key.
*        endselect.
*
*        e_stcdcol-ansnt = ls_mtb-netwr.
*        e_stcdcol-ansdc = ls_mtb-dcoun.
*
*        case i_mtype .
*          when '03' .
*            e_stcdcol-refam = e_stcdcol-ansnt.
*            e_stcdcol-refcn = e_stcdcol-ansdc.
*          when '04'.
*            e_stcdcol-refam = e_stcdcol-dntam.
*            e_stcdcol-refcn = e_stcdcol-invcn.
*            netwr e_stcdcol-refam e_stcdcol-refam.
*        endcase.
*
*      elseif ls_vkn_zem_t003-mstat eq '2' or ls_vkn_zem_t003-mstat eq '1'.
*        clear:ls_mtb.
*        select netwr dcoun into corresponding fields of ls_mtb from zem_t003 up to 1 rows  where  formn eq ls_vkn_zem_t003-formn
*                                                                                              and mtype eq i_mtype
*                                                                                              and seqno eq ls_vkn_zem_t003-seqno order by primary key.
*        endselect.
*
*        if zem_t003-mstat eq '2'.
*          e_stcdcol-ansnt = ls_mtb-netwr.
*          e_stcdcol-ansdc = ls_mtb-dcoun.
*        endif.
*
*        e_stcdcol-refam = ls_mtb-netwr.
*        e_stcdcol-refcn = ls_mtb-dcoun.
*
*        netwr e_stcdcol-ansnt e_stcdcol-ansnt.
*        netwr e_stcdcol-refam e_stcdcol-refam.
*
*        if zem_t003-mstat eq '1'.
*          e_stcdcol-ansnt = ''.
*          e_stcdcol-ansdc = ''.
*        endif.
*
*      endif.
*
*
*    endif.
*
*
*
*    clear : zem_t015 , lv_ok .
*    loop at lt_itab_temp into ls_itab_temp  where stcd2 eq e_stcdcol-stcd2 .   "#EC CI_STDSEQ
*
*      select * from zem_t015  up to 1 rows where  accno eq ls_itab_temp-accno "#EC CI_ALL_FIELDS_NEEDED
*                                              and pafkt in ('95','96','98','99')
*                                              and bukrs eq i_bukrs order by primary key.
*
*        lv_ok = 'X' .
*
*      endselect.
*
*    endloop .
*
*
*    if sy-subrc ne 0 or lv_ok ne 'X' .
*      e_stcdcol-statu = '8' .
*    endif .
*
*
*    if e_stcdcol-statu is initial and lv_ok eq 'X'.
*      e_stcdcol-statu = '9'.
*    endif.
*
*
*    if ls_itab-btype eq 'D'.
*      select single telf1 telfx from kna1 into (e_stcdcol-telno,e_stcdcol-faxno) where kunnr eq ls_itab-accno.
*    elseif ls_itab-btype eq 'K'.
*      select single telf1 telfx from lfa1 into (e_stcdcol-telno,e_stcdcol-faxno) where lifnr eq ls_itab-accno.
*    endif.
*
*    modify e_stcdcol .
*
*  endloop .
*
** No display ..
*  select * from zem_t018 into table lt_t018 where bukrs eq i_bukrs "#EC CI_ALL_FIELDS_NEEDED
*                                            and   mtype eq i_mtype .
*  loop at lt_t018 . delete e_stcdcol where stcd2 eq lt_t018-stcd2 . endloop . "#EC CI_STDSEQ
*
** Statu Filter ..
*  check i_mstat is not initial .
*
*  case i_mstat .
*    when '9'.
*      delete e_stcdcol where statu ne i_mstat and   statu ne '4' .  "#EC CI_STDSEQ
*    when '1'.
*      delete e_stcdcol where statu ne i_mstat and   statu ne '7' .  "#EC CI_STDSEQ
*    when '11'.
*      delete e_stcdcol where statu ne i_mstat  and  statu ne '1' and statu ne '7'.  "#EC CI_STDSEQ
*    when others .
*      if i_resend ne 'X'.
*        delete e_stcdcol where statu ne i_mstat.  "#EC CI_STDSEQ
*      else.
**        delete e_stcdcol where rstat ne '1' and rstat ne '2'.
*        delete e_stcdcol where statu ne '1' and statu ne '3' and statu ne '7' and statu ne '5' .  "#EC CI_STDSEQ
*      endif.
*  endcase .

return.

endfunction.
