function zem_f001_27.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_MTYPE) TYPE  ZEM_DE_002 OPTIONAL
*"     VALUE(I_BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(I_BUDAT) TYPE  ZEM_TT023 OPTIONAL
*"     VALUE(I_ACCNO) TYPE  ZEM_TT001 OPTIONAL
*"     VALUE(I_MSTAT) TYPE  ZEM_DE_062 OPTIONAL
*"     VALUE(I_ERDAT) TYPE  ZEM_TT023 OPTIONAL
*"     VALUE(I_SUSER) TYPE  UNAME OPTIONAL
*"     VALUE(I_GSBER) TYPE  GSBER OPTIONAL
*"     VALUE(I_RESDT) TYPE  ZEM_TT023 OPTIONAL
*"     VALUE(I_VKN) TYPE  ZEM_TT012 OPTIONAL
*"  EXPORTING
*"     REFERENCE(E_RSTAT) TYPE  ZEM_TT022
*"----------------------------------------------------------------------
  types: begin of ty_satir,
           formn type zem_t010-formn,
           seqno type zem_t010-seqno,
         end of ty_satir.

         types: BEGIN OF ty_lt_t03_sel,
            ACCNO type zem_t003-accno,
 BUDAT  type zem_t003-budat,
 CTYPE type zem_t003-ctype,
 ERDAT type zem_t003-erdat,
 ERNAM type zem_t003-ernam,
 FERNAM type zem_t003-fernam,
 FORMN type zem_t003-formn,
 MSTAT type zem_t003-mstat,
 MTYPE type zem_t003-mtype,
 MUMSK type zem_t003-mumsk,
 NETTR type zem_t003-nettr,
 NETTR2 type zem_t003-nettr2,
 NETWR type zem_t003-netwr,
 NETWR2 type zem_t003-netwr2,
 ODKTP type zem_t003-odktp,
 SEQEN type zem_t003-seqen,
 SEQNO type zem_t003-seqno,
 SEQTR type zem_t003-seqtr,
 SHKZG type zem_t003-shkzg,
 SHKZG2 type zem_t003-shkzg2,
 SHKZGR type zem_t003-shkzgr,
 SHKZT type zem_t003-shkzt,
 STCD2 type zem_t003-stcd2,
 WAERS type zem_t003-waers,
           END OF ty_lt_t03_sel.

           types: BEGIN OF ty_t003_compat,
        accno   type zem_t003-accno,
        budat   type zem_t003-budat,
        ctype   type zem_t003-ctype,
        erdat   type zem_t003-erdat,
        ernam   type zem_t003-ernam,
        fernam  type zem_t003-fernam,
        formn   type zem_t003-formn,
        mstat   type zem_t003-mstat,
        mtype   type zem_t003-mtype,
        mumsk   type zem_t003-mumsk,
        nettr   type zem_t003-nettr,
        nettr2  type zem_t003-nettr2,
        netwr   type zem_t003-netwr,
        netwr2  type zem_t003-netwr2,
        odktp   type zem_t003-odktp,
        seqen   type zem_t003-seqen,
        seqno   type zem_t003-seqno,
        seqtr   type zem_t003-seqtr,
        shkzg   type zem_t003-shkzg,
        shkzg2  type zem_t003-shkzg2,
        shkzgr  type zem_t003-shkzgr,
        shkzt   type zem_t003-shkzt,
        stcd2   type zem_t003-stcd2,
        waers   type zem_t003-waers,
       END OF ty_t003_compat.

data: lt_t003_compat type standard table of ty_t003_compat.

  data: ls_rstat      type zem_s023,
       " la_rstat      type zem_s023,
        ls_s001       type zem_s001,
        lv_guid       type zem_de_022,
        lv_btype(1)   type c,
        lv_mstat      type zem_de_006,
"        lv_count      type int4,
"        lv_formn      type zem_de_001,
       " ls_satir      type ty_satir,
        lt_satir      type standard table of ty_satir,
"        lv_loop(1)    type c,
        ls_t003       type zem_t003,
        ls_t003_table type zem_t003,
        lt_t003       type standard table of ty_lt_t03_sel,
        lt_t003_table type standard table of ty_lt_t03_sel.


  data : lv_user_spras_first type zem_t009-spras,
         lv_spras_out_first  type c.
 "        lv_sirkod              type bukrs,
"         ls_t500             type zem_t500.
"         lt_t500             type standard table of  zem_t500.
"         lv_user_spras_scd   type zem_t009-spras.
"         lv_spras_out_scd    type c.


  select  spras from zem_t009 into lv_user_spras_first  up to 1 rows where uname eq sy-uname
                                                                       and bukrs eq i_bukrs.
  endselect.


  if lv_user_spras_first is initial .
    lv_user_spras_first = 'TR'.
  endif.

  call function 'CONVERSION_EXIT_ISOLA_INPUT'
    exporting
      input  = lv_user_spras_first
    importing
      output = lv_spras_out_first.

  if i_mstat lt 10.
    move i_mstat to lv_mstat.
  endif.

  if i_suser is not initial.
    gr_suser_opt-sign = 'I'.
    gr_suser_opt-option = 'EQ'.
    gr_suser_opt-low = i_suser.
    append gr_suser_opt.
  endif.

  select aprpg from zem_t005 into CORRESPONDING FIELDS OF zem_t005 UP TO 1 rows  where bukrs eq i_bukrs ORDER BY PRIMARY KEY.
    ENDSELECT.

  if i_accno is not initial.

    loop at i_accno into ls_s001.

      call function 'CONVERSION_EXIT_ALPHA_INPUT'
        exporting
          input  = ls_s001-low
        importing
          output = ls_s001-low.

      if ls_s001-high is not initial.

        call function 'CONVERSION_EXIT_ALPHA_INPUT'
          exporting
            input  = ls_s001-high
          importing
            output = ls_s001-high.

      endif.

*

      modify i_accno from ls_s001.
      clear ls_s001.

    endloop.


    if i_mtype eq '08'.
       clear: lt_t003 , ls_t003  .

select accno budat ctype erdat ernam fernam formn mstat mtype mumsk
       nettr nettr2 netwr netwr2 odktp seqen seqno seqtr shkzg shkzg2 shkzgr shkzt
       stcd2 waers
  from zem_t003 as zm03
  into corresponding fields of table lt_t003_compat
  where zm03~mtype eq i_mtype
    and zm03~bukrs eq i_bukrs
    and zm03~budat in i_budat
    and zm03~erdat in i_erdat
    and zm03~gsber eq i_gsber.
       loop at lt_t003_compat into data(ls_tmp).
  clear ls_rstat.
  move-corresponding ls_tmp to ls_rstat.
  append ls_rstat to e_rstat.
endloop.


    else.
           clear: lt_t003 , ls_t003  .
select accno budat ctype erdat ernam fernam formn mstat mtype mumsk
       nettr nettr2 netwr netwr2 odktp seqen seqno seqtr shkzg shkzg2 shkzgr shkzt
       stcd2 waers
  from zem_t003 as zm03
  into corresponding fields of table lt_t003_compat
  where zm03~mtype eq i_mtype
    and zm03~bukrs eq i_bukrs
    and zm03~budat in i_budat
    and zm03~erdat in i_erdat
    and zm03~gsber eq i_gsber.
  clear ls_tmp.
       loop at lt_t003_compat into ls_tmp.
  clear ls_rstat.
  move-corresponding ls_tmp to ls_rstat.
  append ls_rstat to e_rstat.
endloop.

    endif.
  else.
    if i_mtype ne '08'.
           clear: lt_t003 , ls_t003  .
select accno budat ctype erdat ernam fernam formn mstat mtype mumsk
       nettr nettr2 netwr netwr2 odktp seqen seqno seqtr shkzg shkzg2 shkzgr shkzt
       stcd2 waers
  from zem_t003 as zm03
  into corresponding fields of table lt_t003_compat
  where zm03~mtype eq i_mtype
    and zm03~bukrs eq i_bukrs
    and zm03~budat in i_budat
    and zm03~erdat in i_erdat
    and zm03~gsber eq i_gsber.
  clear ls_tmp.
       loop at lt_t003_compat into ls_tmp.
  clear ls_rstat.
  move-corresponding ls_tmp to ls_rstat.
  append ls_rstat to e_rstat.
endloop.



    else.
      clear: lt_t003 , ls_t003  .
select accno budat ctype erdat ernam fernam formn mstat mtype mumsk
       nettr nettr2 netwr netwr2 odktp seqen seqno seqtr shkzg shkzg2 shkzgr shkzt
       stcd2 waers
  from zem_t003 as zm03
  into corresponding fields of table lt_t003_compat
  where zm03~mtype eq i_mtype
    and zm03~bukrs eq i_bukrs
    and zm03~budat in i_budat
    and zm03~erdat in i_erdat
    and zm03~gsber eq i_gsber.
      clear ls_tmp.
       loop at lt_t003_compat into ls_tmp.
  clear ls_rstat.
  move-corresponding ls_tmp to ls_rstat.
  append ls_rstat to e_rstat.
endloop.
    endif.

  endif.

  if i_resdt is not initial.

    if e_rstat is not initial.
      select
ACCNO
FORMN
SEQNO
NETWR
WAERS
APPDT
APPUZ
RPLYN
URESN
STCD2
         from zem_t010 into corresponding fields of table lt_satir
        for all entries in e_rstat
        where formn eq e_rstat-formn
          and seqno eq e_rstat-seqno
          and appdt in i_resdt.
    endif.

    sort lt_satir by formn seqno.

    loop at e_rstat into ls_rstat.
      read table lt_satir TRANSPORTING NO FIELDS with key formn = ls_rstat-formn seqno = ls_rstat-seqno binary search.
      if sy-subrc ne 0.
        delete e_rstat where formn = ls_rstat-formn and seqno = ls_rstat-seqno. "#EC CI_STDSEQ
      endif.
    endloop.

  endif.




  if i_mstat ne '12'.
    sort e_rstat by formn ascending seqno descending.
  else.

    select
ACCNO
BUDAT
CTYPE
ERDAT
ERNAM
FERNAM
FORMN
MSTAT
MSTAT
MTYPE
MUMSK
NETTR
NETTR2
NETWR
NETWR2
ODKTP
SEQEN
SEQNO
SEQTR
SHKZG
SHKZG2
SHKZGR
SHKZT
STCD2
WAERS
       from zem_t003 into CORRESPONDING FIELDS OF table lt_t003_table where  seqno ne '001'
                                                        and budat in i_budat
                                                        and erdat in i_erdat
                                                        and bukrs eq i_bukrs
                                                        and ( accno in i_accno or stcd2 in i_vkn )
                                                        and mtype eq i_mtype order by formn seqno descending.

    delete adjacent duplicates from lt_t003_table comparing  formn  .

    loop at lt_t003_table into ls_t003_table where mstat ne '5' and  mstat ne '6'. "#EC CI_STDSEQ
      append ls_t003_table to lt_t003.
    endloop.


    data: lt_e_data type zem_tt022,
          ls_e_data like line of lt_e_data.
    clear: ls_t003.

    loop at lt_t003 into ls_t003.
      move-corresponding ls_t003 to ls_e_data.
      append ls_e_data to lt_e_data.
    endloop.

    e_rstat =  lt_e_data.
  endif.



  if gr_suser_opt-low is not initial.
    delete e_rstat where ernam ne gr_suser_opt-low.  "#EC CI_STDSEQ
  endif.

  if i_mstat eq '1'.
    delete e_rstat where mstat ne lv_mstat and mstat ne '7' and  mstat ne '2' and mstat ne '3' and mstat ne '4' and mstat ne '6'.   "#EC CI_STDSEQ
  elseif i_mstat eq '10'.
    delete e_rstat where mstat ne '2' and mstat ne '3' and mstat ne '4' and mstat ne '6'. "#EC CI_STDSEQ
  elseif i_mstat eq '11'.
    delete e_rstat where mstat ne '1' and mstat ne '7'  .   "#EC CI_STDSEQ
  elseif i_mstat eq '12'.

  elseif i_mstat ne ''.
    delete e_rstat where mstat ne lv_mstat. "#EC CI_STDSEQ
  endif.





  loop at e_rstat into ls_rstat.

    select max( seqno ) from zem_t003 into gv_seqno
                       where formn eq ls_rstat-formn
                       and   gsber eq i_gsber .

    if ls_rstat-seqno ne gv_seqno.

      delete e_rstat where formn eq ls_rstat-formn and seqno ne gv_seqno. "#EC CI_STDSEQ
    else.

        if i_resdt is not initial and ( ls_rstat-mstat ne '2' and  ls_rstat-mstat ne '3' ) .
          delete e_rstat where formn eq ls_rstat-formn and seqno eq gv_seqno. "#EC CI_STDSEQ
        elseif i_resdt is not initial and ls_rstat-seqno eq '999'   .
          delete e_rstat where formn eq ls_rstat-formn and seqno eq gv_seqno. "#EC CI_STDSEQ
        else.




          if lv_spras_out_first is initial.
            select ddtext into ls_rstat-mtext from dd07t up to 1 rows
                                                         where domname    eq 'ZEM_DE_002'
                                                         and   domvalue_l eq ls_rstat-mtype
                                                         and   ddlanguage eq 'E' order by primary key.
            endselect.
          else.
            select ddtext into ls_rstat-mtext from dd07t up to 1 rows
                                             where domname    eq 'ZEM_DE_002'
                                             and   domvalue_l eq ls_rstat-mtype
                                             and   ddlanguage eq lv_spras_out_first order by primary key.
            endselect.
          endif.

          if lv_spras_out_first is initial.
            select ddtext into ls_rstat-mstxt from dd07t up to 1 rows
                                              where domname eq 'ZEM_DE_006'
                                              and   domvalue_l eq ls_rstat-mstat
                                              and   ddlanguage eq 'T' order by primary key.
            endselect.
          else.
            select ddtext into ls_rstat-mstxt from dd07t up to 1 rows
                                                     where domname eq 'ZEM_DE_006'
                                                     and   domvalue_l eq ls_rstat-mstat
                                                     and   ddlanguage eq lv_spras_out_first order by primary key.
            endselect.
          endif.

          if ls_rstat-mstat eq 1.

            select
              ACCNO
APPDT
APPUZ
EMAIL
FORMN
LIFNR
PARNR
REASN
RPLYN
SEQNO
STCD2
URESN
               from zem_t010 into CORRESPONDING FIELDS OF zem_t010  up to 1 rows where formn eq ls_rstat-formn
                                                  and seqno eq ls_rstat-seqno
                                                  and gsber eq i_gsber order by primary key.
            endselect.

          elseif ls_rstat-mstat eq 2 or ls_rstat-mstat eq 3 .

            select ACCNO
APPDT
APPUZ
EMAIL
FORMN
LIFNR
PARNR
REASN
RPLYN
SEQNO
STCD2
URESN
 from zem_t010 into CORRESPONDING FIELDS OF zem_t010  up to 1 rows where formn eq ls_rstat-formn "#EC CI_ALL_FIELDS_NEEDED
                                                and   seqno eq ls_rstat-seqno
                                                and ( statu eq '2' or statu eq '3' )
                                                and   gsber eq i_gsber order by primary key.
            endselect.

          else.

            select
               ACCNO
APPDT
APPUZ
EMAIL
FORMN
LIFNR
PARNR
REASN
RPLYN
SEQNO
STCD2
URESN

               from zem_t010 into CORRESPONDING FIELDS OF zem_t010  up to 1 rows where formn eq ls_rstat-formn "#EC CI_ALL_FIELDS_NEEDED
                                                  and seqno eq ls_rstat-seqno
                                                  and statu ne '1'
                                                  and gsber eq i_gsber order by primary key.
            endselect.

          endif.

          condense ls_rstat-netwr no-gaps.
          condense ls_rstat-netwr2 no-gaps.

          move : zem_t010-appdt to ls_rstat-appdt ,
                 zem_t010-reasn to ls_rstat-apprs ,
                 zem_t010-email to ls_rstat-appem ,
                 zem_t010-uresn to ls_rstat-uresn ,
                 zem_t010-rplyn to ls_rstat-rplyn ,
                 zem_t010-appuz to ls_rstat-appuz .


          select count( * ) from zem_t014 into ls_rstat-appacnt where formn eq zem_t010-formn
                                                                 and  seqno eq zem_t010-seqno.

          select single guuid from zem_t008 into lv_guid where formn eq zem_t010-formn
                                                           and seqno eq zem_t010-seqno
                                                           and gsber eq i_gsber .

          concatenate 'a005.htm?formn=' zem_t010-formn '&seqno=' zem_t010-seqno '&parnr=' zem_t010-parnr '&guid=' lv_guid into ls_rstat-appsrc.

          concatenate zem_t005-aprpg 'formn=' zem_t010-formn '&seqno=' zem_t010-seqno '&parnr=' zem_t010-parnr '&guid=' lv_guid into ls_rstat-appurl.

          date  ls_rstat-appdt ls_rstat-appdt.
          date  ls_rstat-erdat ls_rstat-erdat.
          uzeit ls_rstat-appuz ls_rstat-appuz.

          if zem_t010-accno is initial.


            select accno from zem_t003 into CORRESPONDING FIELDS OF zem_t003 up to 1 rows where formn eq ls_rstat-formn
                                                  and seqno eq ls_rstat-seqno
                                                  and gsber eq i_gsber  order by primary key.
            endselect.


            move zem_t003-accno to zem_t010-accno.

          endif.

          call function 'ZEM_F001_39'
            exporting
              i_accno = zem_t010-accno
            importing
              e_accno = zem_t010-accno.

          if ls_rstat-mtype eq '01' or ls_rstat-mtype eq '08' and ls_rstat-name1 is initial.
            lv_btype = 'D'.
            select single name1  from kna1 into ls_rstat-name1 where kunnr eq zem_t010-accno.

            if ls_rstat-name1 is initial.
              select single name1  from kna1 into ls_rstat-name1 where      kunnr eq zem_t010-accno
                                                                        and stcd2 eq zem_t010-stcd2.
            endif.

          endif.

          if ls_rstat-mtype eq '02' or ls_rstat-mtype eq '08' and ls_rstat-name1 is initial.
            lv_btype = 'K'.
            select single name1  from lfa1 into ls_rstat-name1 where lifnr eq zem_t010-accno .

            if ls_rstat-name1 is initial.
              select single name1  from lfa1 into ls_rstat-name1 where stcd2 eq zem_t010-stcd2
                                                                      and lifnr eq zem_t010-LIFNR.
            endif.
          endif.

          perform user_exit_account_name(zem_p000) using  lv_btype  "#EC PF_NUM_ARG
                                                          zem_t010-accno
                                                 changing ls_rstat-name1 .


          select
                  NAME1
                  NAMEV from zem_t015 into CORRESPONDING FIELDS OF zem_t015 up to 1 rows where parnr eq zem_t010-parnr ORDER BY PRIMARY KEY .
            ENDSELECT.

          concatenate zem_t015-name1 zem_t015-namev into ls_rstat-appnm separated by space.
          "eger tabloda form yoksa modfıy ıle tabloya eklenmesın tekrar.
          "ımutlu 25.03.25
          read table e_rstat TRANSPORTING NO FIELDS with key formn = ls_rstat-formn binary search.
          if sy-subrc is initial.
            modify e_rstat from ls_rstat.
          endif.

        endif.

    endif.

    replace all occurrences of '\' in ls_rstat-mumsk with '/' .
    "eger tabloda form yoksa modfıy ıle tabloya eklenmesın tekrar.
    "ımutlu 25.03.25
    read table e_rstat TRANSPORTING NO FIELDS with key formn = ls_rstat-formn binary search.
    if sy-subrc is initial.
      modify e_rstat from ls_rstat.
    endif.


    clear: ls_rstat, zem_t010, gv_seqno.

  endloop.

endfunction.
