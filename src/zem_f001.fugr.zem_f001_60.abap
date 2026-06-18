function zem_f001_60.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_BUKRS) TYPE  ZEM_T003-BUKRS OPTIONAL
*"     VALUE(I_GJAHR) TYPE  ZEM_T003-GJAHR OPTIONAL
*"     VALUE(I_ACCNO) TYPE  ZEM_TT001 OPTIONAL
*"     VALUE(I_ERNAM) TYPE  ZEM_T003-ERNAM OPTIONAL
*"     VALUE(I_KOART) TYPE  KOART OPTIONAL
*"  EXPORTING
*"     VALUE(E_LISTE) TYPE  ZEM_TT052
*"     VALUE(E_ADET) TYPE  ZEM_S057
*"----------------------------------------------------------------------


  types: begin of t_001,
           name1 type name1,
           name2 type name2,
           erdat type erdat,
           stcd1 type stcd1,
           stcd2 type stcd2,
         end of t_001.
  data: "lt_t003 type table of t_001,
        ls_s003 type t_001.


  types : t_lo_bukrs type range of bukrs,
          t_lo_gjahr type range of gjahr,
         " t_lo_accno type range of accno,
          t_lo_ernam type range of ernam.

  TYPES: BEGIN OF ty_t001_sel,
         formn  TYPE zem_t003-formn,
         seqno  TYPE zem_t003-seqno,
         mstat  TYPE zem_t003-mstat,
         netwr  TYPE zem_t003-netwr,
         nettr  TYPE zem_t003-nettr,
         netwr2 TYPE zem_t003-netwr2,
         nettr2 TYPE zem_t003-nettr2,
         shkzg  TYPE zem_t003-shkzg,
         ctype  TYPE zem_t003-ctype,
         odktp  TYPE zem_t003-odktp,
         perio  TYPE zem_t003-perio,
         bukrs  TYPE zem_t003-bukrs,
         gjahr  TYPE zem_t003-gjahr,
         ernam  TYPE zem_t003-ernam,
         accno  TYPE zem_t003-accno,
         waers  TYPE zem_t003-waers,
       END OF ty_t001_sel.


  data : lt_t001      type table of ty_t001_sel,
         lt_t056      type table of zem_s056,
         lt_t001_cari type table of zem_t003,
         ls_s001      type zem_t003,
         ls_s001_cari type zem_t003,
         ls_s056      type zem_s056,
         ls_t039      type zem_t039,
         lo_bukrs     type t_lo_bukrs,
         ls_bukrs     type line of t_lo_bukrs,
         lo_gjahr     type t_lo_gjahr,
         ls_gjahr     type line of t_lo_gjahr,
"         lo_accno     type t_lo_accno,
"         ls_accno     type line of t_lo_accno,
         lo_ernam     type t_lo_ernam,
         ls_ernam     type line of t_lo_ernam,
         lv_para      type char20,
         lv_erdat_txt    type char15.


  if i_bukrs is not initial.
    ls_bukrs-sign = 'I'.
    ls_bukrs-option = 'EQ'.
    ls_bukrs-low = i_bukrs.
    append ls_bukrs to lo_bukrs.
  endif.

  if i_gjahr is not initial.
    ls_gjahr-sign = 'I'.
    ls_gjahr-option = 'EQ'.
    ls_gjahr-low = i_gjahr.
*    ls_gjahr-high = i_gjahr.
    append ls_gjahr to lo_gjahr.
  endif.

  if i_ernam is not initial.
    ls_ernam-sign = 'I'.
    ls_ernam-option = 'EQ'.
    ls_ernam-low = i_ernam.
    append ls_ernam to lo_ernam.
  endif.



  if i_koart eq 'd'.

    select  zfrmt from zem_t039 into ls_t039-zfrmt UP TO 1 rows where bukrs in lo_bukrs and mtype = '01' ORDER BY PRIMARY KEY.
      ENDSELECT.

    select formn seqno mstat netwr nettr netwr2 nettr2 shkzg ctype odktp perio bukrs gjahr ernam accno waers"#CI_SORTED
       from zem_t003 into  corresponding fields of table lt_t001 "#CI_SORTED
            where  zem_t003~bukrs in lo_bukrs
               and zem_t003~gjahr in lo_gjahr
               and zem_t003~ernam in lo_ernam
               and zem_t003~accno in i_accno
               and zem_t003~mtype eq '01'.

  elseif i_koart eq 'k'.

    select  zfrmt from zem_t039 into ls_t039-zfrmt UP TO 1 rows  where bukrs in lo_bukrs and mtype = '02' ORDER BY PRIMARY KEY.
      ENDSELECT.

    select formn seqno mstat netwr nettr netwr2 nettr2 shkzg ctype odktp perio bukrs gjahr ernam accno waers "#EC CI_SORTED
      from zem_t003 into  corresponding fields of table lt_t001 "#EC CI_SORTED
        where  zem_t003~bukrs in lo_bukrs
               and zem_t003~gjahr in lo_gjahr
               and zem_t003~ernam in lo_ernam
               and zem_t003~accno in i_accno
               and zem_t003~mtype eq '02'.
  endif.


  lt_t001_cari = lt_t001.

  sort lt_t001 ascending by formn seqno perio.           "#EC CI_SORTED
  delete adjacent duplicates from lt_t001_cari comparing formn seqno perio. "#EC CI_SORTED




  lt_t001 = lt_t001_cari.

  sort lt_t001_cari ascending by accno.
  delete adjacent duplicates from lt_t001_cari comparing accno.

  data : lv_ocak_adet    type i,
         lv_subat_adet   type i,
         lv_mart_adet    type i,
         lv_nisan_adet   type i,
         lv_mayis_adet   type i,
         lv_haziran_adet type i,
         lv_temmuz_adet  type i,
         lv_agustos_adet type i,
         lv_eylul_adet   type i,
         lv_ekim_adet    type i,
         lv_kasim_adet   type i,
         lv_aralik_adet  type i.





  loop at lt_t001_cari into ls_s001_cari.


    data : lv_tabix       type i,
           lv_netter      type p length 12 decimals 2,
           lv_netter_buff type p length 12 decimals 2.

    lv_netter = 0.
    loop at lt_t001 into ls_s001 where accno = ls_s001_cari-accno and perio eq ls_s001_cari-perio.  "#EC CI_STDSEQ

      lv_netter_buff = ls_s001-nettr.
      lv_netter = lv_netter + lv_netter_buff.

    endloop.

*data lv_para type char20.

    call function 'ZEM_F001_49'
      exporting
        i_webtr  = lv_netter
        i_frmt   = ls_t039-zfrmt
      importing
        e_sonuc_ = lv_para.




    if ls_s001-shkzg = 'H'.
      concatenate '-' lv_para into lv_para.
      concatenate '-' lv_para into lv_para.
    endif.

    data  lv_statutext type string.

    case ls_s001_cari-mstat.

      when '1'.
        lv_statutext = 'ok-sign yellow'.

      when '2'.
        lv_statutext = 'flag green'.

      when '3'.
        lv_statutext = 'flag red'.

      when '5'.
        lv_statutext = 'remove-sign red'.

      when '7'.
        lv_statutext = 'ok-sign blue'.

      when '6'.
        lv_statutext = 'remove'.

      when '4'.
        lv_statutext = 'user yellow'.

      when others.
    endcase.

    ls_s056-accno = ls_s001_cari-accno.

    clear:ls_s003.
    if i_koart eq 'd'.
      select single a1~customername as name1,
                    a1~taxnumber1   as stcd1,
                    a1~taxnumber2   as stcd2,
                    a1~creationdate as erdat
        from i_customer as a1
        inner join i_customercompany as b1
          on b1~customer eq a1~customer
        where a1~customer eq @ls_s001_cari-accno
        into corresponding fields of @ls_s003.
    else.
      select single a1~suppliername as name1,
                    a1~taxnumber1   as stcd1,
                    a1~taxnumber2   as stcd2,
                    a1~creationdate as erdat
        from i_supplier as a1
        inner join i_suppliercompany as b1
          on b1~supplier eq a1~supplier
        where a1~supplier eq @ls_s001_cari-accno
        into corresponding fields of @ls_s003.
    endif.


    case ls_s001_cari-perio.
      when 01.

        if ls_s003-erdat(4) eq  i_gjahr .
          lv_ocak_adet = lv_ocak_adet + 1.
        endif.

        ls_s056-janmstattxt = lv_statutext.
        ls_s056-janmstat = ls_s001_cari-mstat.
        ls_s056-jannettr = lv_para.
        ls_s056-janshkzg = ls_s001_cari-shkzg.
        ls_s056-waers = ls_s001_cari-waers.
      when 02.

        if ls_s003-erdat(4) eq  i_gjahr .
          lv_subat_adet = lv_subat_adet + 1.
        endif.

        ls_s056-febmstattxt = lv_statutext.
        ls_s056-febmstat = ls_s001-mstat.
        ls_s056-febnettr = lv_para.
        ls_s056-febshkzg = ls_s001_cari-shkzg.
        ls_s056-waers = ls_s001_cari-waers.

      when 03.

        if ls_s003-erdat(4) eq  i_gjahr .
          lv_mart_adet = lv_mart_adet + 1.
        endif.

        ls_s056-marmstat =  ls_s001_cari-mstat.
        ls_s056-marmstattxt = lv_statutext.
        ls_s056-marnettr = lv_para.
        ls_s056-marshkzg = ls_s001_cari-shkzg.
        ls_s056-waers = ls_s001_cari-waers.

      when 04.

        if ls_s003-erdat(4) eq  i_gjahr .
          lv_nisan_adet = lv_nisan_adet + 1.
        endif.
        ls_s056-aprmstattxt = lv_statutext.
        ls_s056-aprmstat =  ls_s001_cari-mstat.
        ls_s056-aprnettr = lv_para.
        ls_s056-aprshkzg = ls_s001_cari-shkzg.
        ls_s056-waers = ls_s001_cari-waers.
      when 05.

        if ls_s003-erdat(4) eq  i_gjahr .
          lv_mayis_adet = lv_mayis_adet + 1.
        endif.
        ls_s056-maymstat = ls_s001_cari-mstat.
        ls_s056-maymstattxt = lv_statutext.
        ls_s056-maynettr = lv_para.
        ls_s056-waers = ls_s001_cari-waers.
      when 06.
        if ls_s003-erdat(4) eq  i_gjahr .
          lv_haziran_adet = lv_haziran_adet + 1.
        endif.
        ls_s056-junmstattxt = lv_statutext.
        ls_s056-junmstat =  ls_s001_cari-mstat.
        ls_s056-junnettr = lv_para.
        ls_s056-junshkzg = ls_s001_cari-shkzg.
        ls_s056-waers = ls_s001_cari-waers.
      when 07.

        if ls_s003-erdat(4) eq  i_gjahr .
          lv_temmuz_adet = lv_temmuz_adet + 1.
        endif.
        ls_s056-julmstattxt = lv_statutext.
        ls_s056-julmstat =  ls_s001_cari-mstat.
        ls_s056-julnettr = lv_para.
        ls_s056-julshkzg = ls_s001_cari-shkzg.
        ls_s056-waers = ls_s001_cari-waers.
      when 08.

        if ls_s003-erdat(4) eq  i_gjahr .
          lv_agustos_adet  = lv_agustos_adet  + 1.
        endif.
        ls_s056-augmstattxt = lv_statutext.
        ls_s056-augmstat =  ls_s001_cari-mstat.
        ls_s056-augnettr = lv_para.
        ls_s056-augshkzg = ls_s001_cari-shkzg.
        ls_s056-waers = ls_s001_cari-waers.
      when 09.

        if ls_s003-erdat(4) eq  i_gjahr .
          lv_eylul_adet = lv_eylul_adet + 1.
        endif.
        ls_s056-sepmstat =  ls_s001_cari-mstat.
        ls_s056-sepmstattxt = lv_statutext.
        ls_s056-sepnettr = lv_para.
        ls_s056-sepshkzg = ls_s001_cari-shkzg.
        ls_s056-waers = ls_s001_cari-waers.
      when 10.

        if ls_s003-erdat(4) eq  i_gjahr .
          lv_ekim_adet = lv_ekim_adet + 1.
        endif.
        ls_s056-octmstattxt = lv_statutext.
        ls_s056-octmstat = ls_s001_cari-mstat.
        ls_s056-octnettr = lv_para.
        ls_s056-octshkzg = ls_s001_cari-shkzg.
        ls_s056-waers = ls_s001_cari-waers.
      when 11.

        if ls_s003-erdat(4) eq  i_gjahr .
          lv_kasim_adet = lv_kasim_adet + 1.
        endif.
        ls_s056-novmstattxt = lv_statutext.
        ls_s056-novmstat = ls_s001_cari-mstat.
        ls_s056-novnettr = lv_para.
        ls_s056-novshkzg = ls_s001_cari-shkzg.
        ls_s056-waers = ls_s001_cari-waers.
      when 12.

        if ls_s003-erdat(4) eq  i_gjahr .
          lv_aralik_adet = lv_aralik_adet + 1.
        endif.
        ls_s056-decmstattxt = lv_statutext.
        ls_s056-decmstat = ls_s001_cari-mstat.
        ls_s056-decnettr = lv_para.
        ls_s056-decshkzg = ls_s001_cari-shkzg.
        ls_s056-waers = ls_s001_cari-waers.
    endcase.

    concatenate ls_s003-erdat+6(2) '.' ls_s003-erdat+4(2) '.' ls_s003-erdat(4) into lv_erdat_txt.
    concatenate ls_s003-name1 ls_s003-name2 into ls_s056-unvan1 separated by space.
    ls_s056-erdat = lv_erdat_txt.
    ls_s056-stcd1 = ls_s003-stcd1.
    ls_s056-stcd2 = ls_s003-stcd2.

    if lv_tabix is not initial.
      modify lt_t056 from ls_s056  index lv_tabix.
    else.
      append ls_s056 to lt_t056 .
    endif.
  endloop.

  move lt_t056[] to e_liste[].

  e_adet-ocak = lv_ocak_adet.
  e_adet-subat = lv_subat_adet.
  e_adet-mart = lv_mart_adet.
  e_adet-nisan = lv_agustos_adet.
  e_adet-mayis = lv_mayis_adet.
  e_adet-haziran = lv_haziran_adet.
  e_adet-temmuz = lv_temmuz_adet.
  e_adet-agustos = lv_agustos_adet.
  e_adet-eylul = lv_eylul_adet.
  e_adet-ekim = lv_ekim_adet.
  e_adet-kasim = lv_kasim_adet.
  e_adet-aralik = lv_aralik_adet.


endfunction.
