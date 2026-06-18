function zem_f001_06.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(NAME1) TYPE  c length 35 OPTIONAL
*"     VALUE(ROWS) TYPE  INT4 OPTIONAL
*"     VALUE(STYPE) TYPE  STRING OPTIONAL
*"     VALUE(BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(USERSPRAS) TYPE  ZEM_DE_181 OPTIONAL
*"  EXPORTING
*"     REFERENCE(SH_JSON) TYPE  STRING
*"----------------------------------------------------------------------
  types:begin of ty_satir,
          accno(11) type c,
          name      type c length 35,
          land      type land1,
        end of ty_satir.

        types: begin of ty_kna1_sel,
          kunnr type kunnr,
          name1 type  c length 35,
          land1 type land1,
          END OF TY_KNA1_SEL.

          types: BEGIN OF ty_but00_sel,
            partner type bu_partner,
            name_org1 type c length 40,
            end of TY_BUT00_SEL.

           types: BEGIN OF tt_lfa_sel,
             lifnr type lifnr,
             name1 type c length 35,
             land1 type land1,
             end of tt_lfa_sel.

             types: BEGIN OF tt_dd07t_sel,
               domainvaluetext  type c length 60,
               domainvalue type c length 10,
               domainvalueposition     type n length 4,
               end of tt_dd07t_sel.

               types: BEGIN OF tt_tgsbt_Sel,
               gsber type gsber,
                gtext type c length 30,
                 end of tt_tgsbt_Sel .

                 types: BEGIN OF tt_t005_sel,
                   bukrs type zem_t005-BUKRS,
                   butxt type c length 25,
                   END OF tt_t005_sel.



      types: BEGIN OF tt_t016t_sel,
        brsch type brsch,
        brtxt type c length 20,
        end of tt_t016t_sel.




  data : lt_kna1   type TABLE OF TY_KNA1_SEL ,
        ls_kna1    type TY_KNA1_SEL,
         lt_dd07t  type TABLE OF tt_dd07t_sel ,
         ls_dd07t  type tt_dd07t_sel,
         lt_lfa1   type table of  tt_lfa_sel,
         ls_lfa1   type tt_lfa_sel,
         lt_t005   type TABLE OF tt_t005_sel,
         ls_t005  type tt_t005_sel,
         lv_name1  type c length 35,
         lv_count  type i,
         lv_json   type string,
         lt_tgsbt  type table of  tT_TGSBT_SEL,
         ls_tgsbt type tT_TGSBT_SEL,
         lt_t016t  type table of tt_t016t_sel,
         ls_t016t type tt_t016t_sel,
         ls_satir  type ty_satir,
         lt_satir  type standard table of ty_satir,
         lt_but000 type standard table of TY_BUT00_SEL,
         ls_but000 type TY_BUT00_SEL.



  data lr_bukrs_opt type range of bukrs.
  data ls_bukrs_opt like line of lr_bukrs_opt.

  ls_bukrs_opt-sign = 'I'.
  ls_bukrs_opt-option = 'EQ'.
  ls_bukrs_opt-low = bukrs.
  append ls_bukrs_opt to lr_bukrs_opt.


  lv_name1 = name1.
  replace all occurrences of '*' in lv_name1 with '%'.
  concatenate '%' lv_name1 '%' into lv_name1 .


  if stype eq 'BPID'.


    if bukrs is not initial.
*
*      if  rows is initial and lv_name1 is not initial.
*        select a1~supplier as lifnr, a1~suppliername as name1, a1~country as land1 into corresponding fields of table @lt_lfa1 from i_supplier as a1
*                                                                                   inner join i_suppliercompany as b1 on ( a1~supplier eq b1~supplier )
*                                                           where a1~name1 like @lv_name1
*                                                             and b1~bukrs in @lr_bukrs_opt.
*      elseif rows is not initial and lv_name1 is initial.
*        select a1~supplier as lifnr, a1~suppliername as name1, a1~country as land1 into corresponding fields of table @lt_lfa1 up to @rows rows from i_supplier as a1
*                                                                                                    inner join i_suppliercompany as b1 on ( a1~supplier eq b1~supplier )
*                                                           where b1~bukrs in @lr_bukrs_opt.
*      elseif rows is initial and lv_name1 is initial.
*        select a1~supplier as lifnr, a1~suppliername as name1, a1~country as land1 into corresponding fields of table @lt_lfa1 from i_supplier as a1
*                                                                                   inner join i_suppliercompany as b1 on ( a1~supplier eq b1~supplier )
*                                                    where b1~bukrs in @lr_bukrs_opt.
*      elseif rows is not initial and lv_name1 is not initial.
*        select a1~supplier as lifnr, a1~suppliername as name1, a1~country as land1 into corresponding fields of table @lt_lfa1 up to @rows rows from i_supplier as a1
*                                                                                                    inner join i_suppliercompany as b1 on ( a1~supplier eq b1~supplier )
*                                                           where a1~name1 like @lv_name1
*                                                             and b1~bukrs in @lr_bukrs_opt.
*      endif.

    elseif bukrs is initial.

      if  rows is initial and lv_name1 is not initial.
      "  select * from lfa1 into corresponding fields of table lt_lfa1  "#EC CI_ALL_FIELDS_NEEDED
      "     where name1 like lv_name1. "#EC CI_NOFIELD
      elseif rows is not initial and lv_name1 is initial.
        select supplier     as lifnr,
               suppliername as name1,
               country      as land1
          from i_supplier
          where supplier is not initial
          order by primary key
          into corresponding fields of table @lt_lfa1
          up to @rows rows.
      elseif rows is initial and lv_name1 is initial.
        select supplier     as lifnr,
               suppliername as name1,
               country      as land1
          from i_supplier
          where supplier is not initial
          order by primary key
          into corresponding fields of table @lt_lfa1.
      elseif rows is not initial and lv_name1 is not initial.
      "  select lifnr  name1 land1 from lfa1 into corresponding fields of table lt_lfa1 up to rows rows where name1 like lv_name1. "#EC CI_NOFIELD
      endif.

    endif.






    if bukrs is not initial.

      if  rows is initial and lv_name1 is not initial.

        select a1~customer     as kunnr,
               a1~customername as name1,
               a1~country      as land1
          from i_customer as a1
          inner join i_customercompany as b1
            on a1~customer eq b1~customer
          where a1~customername like @lv_name1
            and b1~companycode in @lr_bukrs_opt
          into corresponding fields of table @lt_kna1.


      elseif rows is not initial and lv_name1 is initial.

        select a1~customer     as kunnr,
               a1~customername as name1,
               a1~country      as land1
          from i_customer as a1
          inner join i_customercompany as b1
            on a1~customer eq b1~customer
          where b1~companycode in @lr_bukrs_opt
          into corresponding fields of table @lt_kna1
          up to @rows rows.
      elseif rows is initial and lv_name1 is initial.

        select a1~customer     as kunnr,
               a1~customername as name1,
               a1~country      as land1
          from i_customer as a1
          inner join i_customercompany as b1
            on a1~customer eq b1~customer
          where b1~companycode in @lr_bukrs_opt
          into corresponding fields of table @lt_kna1.
      elseif rows is not initial and lv_name1 is not initial.

        select a1~customer     as kunnr,
               a1~customername as name1,
               a1~country      as land1
          from i_customer as a1
          inner join i_customercompany as b1
            on a1~customer eq b1~customer
          where a1~customername like @lv_name1
            and b1~companycode in @lr_bukrs_opt
          into corresponding fields of table @lt_kna1
          up to @rows rows.
      endif.

    elseif bukrs is initial.

      if  rows is initial and lv_name1 is not initial.
"        select kunnr  name1 land1 from kna1 into corresponding fields of table lt_kna1 where name1 like lv_name1.  "#EC CI_NOFIELD
      elseif rows is not initial and lv_name1 is initial.
        select customer     as kunnr,
               customername as name1,
               country      as land1
          from i_customer
          where customer is not initial
          order by primary key
          into corresponding fields of table @lt_kna1
          up to @rows rows.
      elseif rows is initial and lv_name1 is initial.
        select customer     as kunnr,
               customername as name1,
               country      as land1
          from i_customer
          where customer is not initial
          order by primary key
          into corresponding fields of table @lt_kna1.
*      elseif rows is not initial and lv_name1 is not initial.
*        select kunnr  name1 land1 from kna1 into corresponding fields of table lt_kna1 up to rows rows where name1 like lv_name1. "#EC CI_NOFIELD
      endif.

    endif.


    loop at  lt_kna1 into ls_kna1.
      ls_satir-accno = ls_kna1-kunnr.
      ls_satir-name  = ls_kna1-name1.
      ls_satir-land  = ls_kna1-land1.
      append ls_satir to lt_satir.
    endloop.
    loop at  lt_lfa1 into ls_lfa1.
      ls_satir-accno = ls_lfa1-lifnr.
      ls_satir-name  = ls_lfa1-name1.
      ls_satir-land  = ls_lfa1-land1.
      append ls_satir to lt_satir.
    endloop.

    sort lt_satir ascending by accno.
    delete adjacent duplicates from lt_satir comparing accno.

    describe table lt_satir lines lv_count.
    loop at lt_satir into ls_satir.

      replace all occurrences of regex '[[:punct:]]' in : ls_satir-name with space .


      replace all occurrences of : cl_abap_char_utilities=>horizontal_tab in ls_satir-name with space,
                                   cl_abap_char_utilities=>newline        in ls_satir-name with space,
                                   cl_abap_char_utilities=>cr_lf          in ls_satir-name with space,
                                   cl_abap_char_utilities=>horizontal_tab in ls_satir-name with space,
                                   cl_abap_char_utilities=>newline        in ls_satir-name with space,
                                   cl_abap_char_utilities=>cr_lf          in ls_satir-name with space.
      if lv_count ne sy-tabix.
        concatenate lv_json '{"accno":"' ls_satir-accno
                           '","land1":"' ls_satir-land
                           '","name1":"' ls_satir-name '"},' into lv_json.
      else.
        concatenate lv_json '{"accno":"' ls_satir-accno
                           '","land1":"' ls_satir-land
                           '","name1":"' ls_satir-name '"}' into lv_json.
      endif.
    endloop.

    concatenate  '[' lv_json ']' into sh_json.




  elseif stype eq 'KUNNR'.



    if bukrs is not initial.

      if  rows is initial and lv_name1 is not initial.

        select a1~customer     as kunnr,
               a1~customername as name1,
               a1~country      as land1
          from i_customer as a1
          inner join i_customercompany as b1
            on a1~customer eq b1~customer
          where a1~customername like @lv_name1
            and b1~companycode in @lr_bukrs_opt
          into corresponding fields of table @lt_kna1.


      elseif rows is not initial and lv_name1 is initial.

        select a1~customer     as kunnr,
               a1~customername as name1,
               a1~country      as land1
          from i_customer as a1
          inner join i_customercompany as b1
            on a1~customer eq b1~customer
          where b1~companycode in @lr_bukrs_opt
          into corresponding fields of table @lt_kna1
          up to @rows rows.
      elseif rows is initial and lv_name1 is initial.

        select a1~customer     as kunnr,
               a1~customername as name1,
               a1~country      as land1
          from i_customer as a1
          inner join i_customercompany as b1
            on a1~customer eq b1~customer
          where b1~companycode in @lr_bukrs_opt
          into corresponding fields of table @lt_kna1.
      elseif rows is not initial and lv_name1 is not initial.

        select a1~customer     as kunnr,
               a1~customername as name1,
               a1~country      as land1
          from i_customer as a1
          inner join i_customercompany as b1
            on a1~customer eq b1~customer
          where a1~customername like @lv_name1
            and b1~companycode in @lr_bukrs_opt
          into corresponding fields of table @lt_kna1
          up to @rows rows.
      endif.

    elseif bukrs is initial.

      if  rows is initial and lv_name1 is not initial.
        "select * from kna1 into corresponding fields of table lt_kna1  "#EC CI_ALL_FIELDS_NEEDED
         " where name1 like lv_name1. "#EC CI_NOFIELD
      elseif rows is not initial and lv_name1 is initial.
        select customer     as kunnr,
               customername as name1,
               country      as land1
          from i_customer
          where customer is not initial
          order by primary key
          into corresponding fields of table @lt_kna1
          up to @rows rows.
      elseif rows is initial and lv_name1 is initial.
        select customer     as kunnr,
               customername as name1,
               country      as land1
          from i_customer
          where customer is not initial
          order by primary key
          into corresponding fields of table @lt_kna1.
      elseif rows is not initial and lv_name1 is not initial.
"        select kunnr name1 land1 from kna1 into corresponding fields of table lt_kna1 up to rows rows where name1 like lv_name1.  "#EC CI_NOFIELD
      endif.

    endif.


    loop at  lt_kna1 into ls_kna1.
      ls_satir-accno = ls_kna1-kunnr.
      ls_satir-name = ls_kna1-name1.
      ls_satir-land = ls_kna1-land1.
      append ls_satir to lt_satir.
    endloop.

***    Abone tarafı başlangıç

    condense lv_name1 .
    translate lv_name1 using '*%+_'.
    translate lv_name1 to upper case.

    if  rows is initial and lv_name1 is not initial.
*
*      exec sql.
*        open deneme1 for
*            select * from but000
*        where  len(partner) > 5
*        and upper(name_org1) like :lv_name1.
*      endexec.
*
*      uline.
*      do.
*        exec sql.
*          FETCH NEXT DENEME1 INTO :LS_BUT000.
*        endexec.
*        if sy-subrc ne 0.
*          exit.
*        else.
*          append ls_but000 to lt_but000.
*        endif.
*      enddo.
*      exec sql.
*        CLOSE DENEME1.
*      endexec.

   "   select partner name_org1 from but000 into corresponding fields of table lt_but000 where name_org1 like lv_name1.  "#EC CI_NOFIELD
    elseif rows is not initial and lv_name1 is initial.
      select businesspartner     as partner,
             businesspartnername as name_org1
        from i_businesspartner
        where businesspartner is not initial
        order by primary key
        into corresponding fields of table @lt_but000
        up to @rows rows.
    elseif rows is initial and lv_name1 is initial.
      select businesspartner     as partner,
             businesspartnername as name_org1
        from i_businesspartner
        where businesspartner is not initial
        order by primary key
        into corresponding fields of table @lt_but000.
*    elseif rows is not initial and lv_name1 is not initial.
*      select partner name_org1 from but000 into corresponding fields of table lt_but000 up to rows rows where name_org1 like lv_name1.  "#EC CI_NOFIELD
*      exec sql.
*        OPEN deneme FOR
*            SELECT top rows * FROM BUT000
*        WHERE  UPPER(NAME_ORG1) like :lv_name1
*      endexec.
*      uline.
*      do.
*        exec sql.
*          FETCH NEXT deneme INTO :ls_but000
*        endexec.
*        if sy-subrc ne 0.
*          exit.
*        else.
*          append ls_but000 to lt_but000.
*        endif.
*      enddo.
*      exec sql.
*        CLOSE deneme
*      endexec.
    endif.

*    describe table lt_kna1 lines lv_count.
*    if lt_but000 is not initial.
*      data: begin of lt_tcno occurs 0,
*              partner  like but0id-partner,
*              type     like but0id-type,
*              idnumber like but0id-idnumber,
*            end of lt_tcno,
*
*            begin of lt_vergi occurs 0,
*              partner like but020-partner,
*              taxnum  like dfkkbptaxnum-taxnum,
*              taxtype like dfkkbptaxnum-taxtype,
*            end of lt_vergi.
*
*
*        select partner
*               type
*               idnumber
*          from but0id into table lt_tcno
*          FOR ALL ENTRIES IN lt_but000
*         where partner = lt_but000-partner
*           and type    in ('TCNO', 'PASNO').
*
*
**-- Vergi no ve dairesi
*
*        select partner
*               taxtype
*               taxnum
*          from dfkkbptaxnum into corresponding fields of table lt_vergi
*          FOR ALL ENTRIES IN lt_but000
*         where partner = lt_but000-partner.

    loop at  lt_but000 into ls_but000.

      ls_satir-accno = ls_but000-partner.
      ls_satir-name  = ls_but000-name_org1.
      ls_satir-land  = 'TR'.
      append ls_satir to lt_satir.

    endloop.

***    Abone tarafı bitiş
    describe table lt_satir lines lv_count.
    loop at lt_satir into ls_satir.
      replace all occurrences of regex '[[:punct:]]' in : ls_satir-name with space .

      replace all occurrences of : cl_abap_char_utilities=>horizontal_tab in ls_satir-name with space,
                                   cl_abap_char_utilities=>newline        in ls_satir-name with space,
                                   cl_abap_char_utilities=>cr_lf          in ls_satir-name with space,
                                   cl_abap_char_utilities=>horizontal_tab in ls_satir-name with space,
                                   cl_abap_char_utilities=>newline        in ls_satir-name with space,
                                   cl_abap_char_utilities=>cr_lf          in ls_satir-name with space.
      if lv_count ne sy-tabix.
        concatenate lv_json '{"kunnr":"' ls_satir-accno
                           '","land1":"' ls_satir-land
                           '","name1":"' ls_satir-name '"},' into lv_json.
      else.
        concatenate lv_json '{"kunnr":"' ls_satir-accno
                           '","land1":"' ls_satir-land
                           '","name1":"' ls_satir-name '"}' into lv_json.
      endif.
    endloop.

    concatenate  '[' lv_json ']' into sh_json.


  elseif stype eq 'ABN'.

***    Abone tarafı başlangıç

    condense lv_name1 .
    translate lv_name1 using '*%+_'.
    translate lv_name1 to upper case.

    if  rows is initial and lv_name1 is not initial.

     " select partner name_org1 from but000 into corresponding fields of table lt_but000 where name_org1 like lv_name1.  "#EC CI_NOFIELD
    elseif rows is not initial and lv_name1 is initial.
      select businesspartner     as partner,
             businesspartnername as name_org1
        from i_businesspartner
        where businesspartner is not initial
        order by primary key
        into corresponding fields of table @lt_but000
        up to @rows rows.
    elseif rows is initial and lv_name1 is initial.
      select businesspartner     as partner,
             businesspartnername as name_org1
        from i_businesspartner
        where businesspartner is not initial
        order by primary key
        into corresponding fields of table @lt_but000.
    elseif rows is not initial and lv_name1 is not initial.
    "  select partner name_org1 from but000 into corresponding fields of table lt_but000 up to rows rows where name_org1 like lv_name1. "#EC CI_NOFIELD
    endif.

    loop at  lt_but000 into ls_but000.

      ls_satir-accno = ls_but000-partner.
      ls_satir-name  = ls_but000-name_org1.
      ls_satir-land  = 'TR'.
      append ls_satir to lt_satir.
    endloop.

***    Abone tarafı bitiş
    describe table lt_satir lines lv_count.
    loop at lt_satir into ls_satir.
      replace all occurrences of regex '[[:punct:]]' in : ls_satir-name with space .

      replace all occurrences of : cl_abap_char_utilities=>horizontal_tab in ls_satir-name with space,
                                   cl_abap_char_utilities=>newline        in ls_satir-name with space,
                                   cl_abap_char_utilities=>cr_lf          in ls_satir-name with space,
                                   cl_abap_char_utilities=>horizontal_tab in ls_satir-name with space,
                                   cl_abap_char_utilities=>newline        in ls_satir-name with space,
                                   cl_abap_char_utilities=>cr_lf          in ls_satir-name with space.
      if lv_count ne sy-tabix.
        concatenate lv_json '{"kunnr":"' ls_satir-accno
                           '","land1":"' ls_satir-land
                           '","name1":"' ls_satir-name '"},' into lv_json.
      else.
        concatenate lv_json '{"kunnr":"' ls_satir-accno
                           '","land1":"' ls_satir-land
                           '","name1":"' ls_satir-name '"}' into lv_json.
      endif.
    endloop.

    concatenate  '[' lv_json ']' into sh_json.

  elseif stype eq 'LIFNR'.

    if bukrs is not initial.

      if  rows is initial and lv_name1 is not initial.
        select a1~supplier     as lifnr,
               a1~suppliername as name1,
               a1~country      as land1
          from i_supplier as a1
          inner join i_suppliercompany as b1
            on a1~supplier eq b1~supplier
          where a1~suppliername like @lv_name1
            and b1~companycode in @lr_bukrs_opt
          into corresponding fields of table @lt_lfa1.
      elseif rows is not initial and lv_name1 is initial.
        select a1~supplier     as lifnr,
               a1~suppliername as name1,
               a1~country      as land1
          from i_supplier as a1
          inner join i_suppliercompany as b1
            on a1~supplier eq b1~supplier
          where b1~companycode in @lr_bukrs_opt
          into corresponding fields of table @lt_lfa1
          up to @rows rows.
      elseif rows is initial and lv_name1 is initial.
        select a1~supplier     as lifnr,
               a1~suppliername as name1,
               a1~country      as land1
          from i_supplier as a1
          inner join i_suppliercompany as b1
            on a1~supplier eq b1~supplier
          where b1~companycode in @lr_bukrs_opt
          into corresponding fields of table @lt_lfa1.
      elseif rows is not initial and lv_name1 is not initial.
        select a1~supplier     as lifnr,
               a1~suppliername as name1,
               a1~country      as land1
          from i_supplier as a1
          inner join i_suppliercompany as b1
            on a1~supplier eq b1~supplier
          where a1~suppliername like @lv_name1
            and b1~companycode in @lr_bukrs_opt
          into corresponding fields of table @lt_lfa1
          up to @rows rows.
      endif.

    elseif bukrs is initial.

      if  rows is initial and lv_name1 is not initial.
"        select lifnr name1 land1 from lfa1 into corresponding fields of table lt_lfa1 where name1 like lv_name1.  "#EC CI_NOFIELD
      elseif rows is not initial and lv_name1 is initial.
        select supplier     as lifnr,
               suppliername as name1,
               country      as land1
          from i_supplier
          where supplier is not initial
          order by primary key
          into corresponding fields of table @lt_lfa1
          up to @rows rows.
      elseif rows is initial and lv_name1 is initial.
        select supplier     as lifnr,
               suppliername as name1,
               country      as land1
          from i_supplier
          where supplier is not initial
          order by primary key
          into corresponding fields of table @lt_lfa1.
      elseif rows is not initial and lv_name1 is not initial.
"        select lifnr name1 land1 from lfa1 into corresponding fields of table lt_lfa1 up to rows rows where name1 like lv_name1.  "#EC CI_NOFIELD
      endif.

    endif.
    describe table lt_lfa1 lines lv_count.

    loop at  lt_lfa1 into ls_lfa1.

      replace all occurrences of regex '[[:punct:]]' in : ls_lfa1-name1 with space .


      replace all occurrences of : cl_abap_char_utilities=>horizontal_tab in ls_lfa1-name1 with space,
                                   cl_abap_char_utilities=>newline        in ls_lfa1-name1 with space,
                                   cl_abap_char_utilities=>cr_lf          in ls_lfa1-name1 with space,
                                   cl_abap_char_utilities=>horizontal_tab in ls_lfa1-name1 with space,
                                   cl_abap_char_utilities=>newline        in ls_lfa1-name1 with space,
                                   cl_abap_char_utilities=>cr_lf          in ls_lfa1-name1 with space.
      if lv_count ne sy-tabix.
        concatenate lv_json '{"lifnr":"' ls_lfa1-lifnr
                           '","land1":"' ls_lfa1-land1
                           '","name1":"' ls_lfa1-name1 '"},' into lv_json.
      else.
        concatenate lv_json '{"lifnr":"' ls_lfa1-lifnr
                           '","land1":"' ls_lfa1-land1
                           '","name1":"' ls_lfa1-name1 '"}' into lv_json.
      endif.
    endloop.

    concatenate  '[' lv_json ']' into sh_json.

  elseif stype eq 'BUKRS'.

    if  rows is initial and lv_name1 is not initial.
      select t5~bukrs,
             c1~companycodename as butxt
        from zem_t005 as t5
        inner join i_companycode as c1
          on t5~bukrs eq c1~companycode
        where c1~companycodename like @lv_name1
        into corresponding fields of table @lt_t005.
    elseif rows is not initial and lv_name1 is initial.
      select t5~bukrs,
             c1~companycodename as butxt
        from zem_t005 as t5
        inner join i_companycode as c1
          on t5~bukrs eq c1~companycode
        where t5~bukrs is not initial
        into corresponding fields of table @lt_t005
        up to @rows rows.
    elseif rows is initial and lv_name1 is initial.
      select t5~bukrs,
             c1~companycodename as butxt
        from zem_t005 as t5
        inner join i_companycode as c1
          on t5~bukrs eq c1~companycode
        where t5~bukrs is not initial
        into corresponding fields of table @lt_t005.
    elseif rows is not initial and lv_name1 is not initial.
      select t5~bukrs,
             c1~companycodename as butxt
        from zem_t005 as t5
        inner join i_companycode as c1
          on t5~bukrs eq c1~companycode
        where c1~companycodename like @lv_name1
        into corresponding fields of table @lt_t005
        up to @rows rows.
    endif.

    describe table lt_t005 lines lv_count.

    loop at  lt_t005 into ls_t005.

      replace all occurrences of regex '[[:punct:]]' in : ls_t005-butxt with space .


      replace all occurrences of : cl_abap_char_utilities=>horizontal_tab in ls_t005-butxt with space,
                                   cl_abap_char_utilities=>newline        in ls_t005-butxt with space,
                                   cl_abap_char_utilities=>cr_lf          in ls_t005-butxt with space,
                                   cl_abap_char_utilities=>horizontal_tab in ls_t005-butxt with space,
                                   cl_abap_char_utilities=>newline        in ls_t005-butxt with space,
                                   cl_abap_char_utilities=>cr_lf          in ls_t005-butxt with space.
      if lv_count ne sy-tabix.
        concatenate lv_json '{"bukrs":"' ls_t005-bukrs
                           '","butxt":"' ls_t005-butxt '"},' into lv_json.
      else.
        concatenate lv_json '{"bukrs":"' ls_t005-bukrs
                           '","butxt":"' ls_t005-butxt '"}' into lv_json.
      endif.
    endloop.

    concatenate  '[' lv_json ']' into sh_json.

  elseif stype eq 'MSTAT'.

    select text as domainvaluetext, value_low as domainvalue, value_position as domainvalueposition from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DE_006' ) into corresponding fields of table lt_dd07t where language = @userspras.
    if lt_dd07t is initial.
      select text as domainvaluetext, value_low as domainvalue, value_position as domainvalueposition from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DE_006' ) into corresponding fields of table lt_dd07t where language =  'E'.
    endif.


    describe table lt_dd07t lines lv_count.
    sort lt_dd07t by domainvalueposition.
    loop at  lt_dd07t into ls_dd07t.

      if lv_count ne sy-tabix.
        concatenate lv_json '{"domainvaluetext":"' ls_dd07t-domainvaluetext
                           '","ddvalue":"' ls_dd07t-domainvalue '"},' into lv_json.
      else.
        concatenate lv_json '{"domainvaluetext":"' ls_dd07t-domainvaluetext
                           '","ddvalue":"' ls_dd07t-domainvalue '"}' into lv_json.
      endif.
    endloop.



    concatenate  '[' lv_json ']' into sh_json.

  elseif stype eq 'BMSTAT'.

    select text as domainvaluetext, value_low as domainvalue, value_position as domainvalueposition from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DO_032' ) into corresponding fields of table lt_dd07t where language = @userspras.
    if lt_dd07t is initial.
      select text as domainvaluetext, value_low as domainvalue, value_position as domainvalueposition from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DO_032' ) into corresponding fields of table lt_dd07t where language =  'E'.
    endif.

    describe table lt_dd07t lines lv_count.

    loop at  lt_dd07t into  ls_dd07t.

      if lv_count ne sy-tabix.
        concatenate lv_json '{"domainvaluetext":"' ls_dd07t-domainvaluetext
                           '","ddvalue":"' ls_dd07t-domainvalue '"},' into lv_json.
      else.
        concatenate lv_json '{"domainvaluetext":"' ls_dd07t-domainvaluetext
                           '","ddvalue":"' ls_dd07t-domainvalue '"}' into lv_json.
      endif.
    endloop.



    concatenate  '[' lv_json ']' into sh_json.

  elseif stype eq 'GSBER' .


    data : lv_txt1 type string, "İş alanı
           lv_txt2 type string,  "sektör
           lv_txt3 type string,  "iletişim
           lv_txt4 type string.  "Abone kalemeleri.
    select gsber gtext from tgsbt into corresponding fields of table lt_tgsbt where spras eq userspras  .
    describe table lt_tgsbt lines lv_count.
    select single @abap_true from zem_t004 into @data(lv_t004_exists) "#EC CI_NOFIELD
      where gsbev <> @space.
    "hana added end eozturk 12.06.2018

    if sy-subrc = 0.
      concatenate lv_json '{"domainvaluetext":"Tümü","ddvalue":""},' into lv_json.
      loop at lt_tgsbt into ls_tgsbt.
        if lv_count ne sy-tabix.
          concatenate lv_json '{"domainvaluetext":"'   ls_tgsbt-gtext
                              '","ddvalue":"' ls_tgsbt-gsber '"},' into lv_json.
        else .
          concatenate lv_json '{"domainvaluetext":"'   ls_tgsbt-gtext
                              '","ddvalue":"' ls_tgsbt-gsber '"}' into lv_json.
        endif .
      endloop .
    endif.
    concatenate  '[' lv_json ']' into lv_txt1.

*Sektor
    select brsch brtxt from t016t into corresponding fields of table lt_t016t where spras eq userspras  order by primary key.

    if lt_t016t[] is initial.
      select brsch brtxt from t016t into corresponding fields of table lt_t016t where spras eq 'E'  order by primary key.
    endif.

    describe table lt_t016t lines lv_count.
    clear : lv_json.
    concatenate lv_json '{"domainvaluetext":"Tümü","ddvalue":"00"},' into lv_json.
    loop at lt_t016t into ls_t016t .
      if lv_count ne sy-tabix.
        concatenate lv_json '{"domainvaluetext":"'   ls_t016t-brtxt
                            '","ddvalue":"' ls_t016t-brsch '"},' into lv_json.
      else .
        concatenate lv_json '{"domainvaluetext":"'   ls_t016t-brtxt
                            '","ddvalue":"' ls_t016t-brsch '"}' into lv_json.
      endif .
    endloop .
    concatenate  '[' lv_json ']' into lv_txt2.

types:BEGIN OF tt_07v_sel ,
   domainvaluetext type c length 60,
  domainvalue type c length 10,
  end of tt_07v_sel.


*    İletişim
    data:lt_cont type standard table of tt_07v_sel,
         ls_cont type  tt_07v_sel.

    select text as domainvaluetext, value_low as domainvalue from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DO_105' ) into corresponding fields of table lt_cont where language = @userspras.

    if lt_cont is initial.
      select text as domainvaluetext, value_low as domainvalue from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DO_105' ) into corresponding fields of table lt_cont where language = 'E'.
    endif.


    clear : lv_json.
    describe table lt_cont lines lv_count.
    loop at lt_cont into ls_cont .
      if lv_count ne sy-tabix.
        concatenate lv_json '{"domainvaluetext":"'   ls_cont-domainvaluetext
                            '","ddvalue":"' ls_cont-domainvalue '"},' into lv_json.
      else .
        concatenate lv_json '{"domainvaluetext":"'   ls_cont-domainvaluetext
                            '","ddvalue":"' ls_cont-domainvalue '"}' into lv_json.
      endif .
    endloop .
    concatenate  '[' lv_json ']' into lv_txt3.


    "Abone kalemleri



    clear: lt_cont , ls_cont,lv_json.
    select text as domainvaluetext, value_low as domainvalue from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DO_115' ) into corresponding fields of table lt_cont where value_low <> '00' and language = @userspras.
    if lt_cont is initial.
      select text as domainvaluetext, value_low as domainvalue from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DO_115' ) into corresponding fields of table lt_cont where value_low <> '00' and language = 'E'.
    endif.




    describe table lt_cont lines lv_count.

    loop at lt_cont into ls_cont .
      if lv_count ne sy-tabix.
        concatenate lv_json '{"domainvaluetext":"'   ls_cont-domainvaluetext
                            '","ddvalue":"' ls_cont-domainvalue '"},' into lv_json.
      else .
        concatenate lv_json '{"domainvaluetext":"'   ls_cont-domainvaluetext
                            '","ddvalue":"' ls_cont-domainvalue '"}' into lv_json.
      endif .
    endloop .
    concatenate  '[' lv_json ']' into lv_txt4.




*SONUC
    concatenate  '{"GSBER":' lv_txt1 ',"BRSCH":' lv_txt2 ',"CONTACT":' lv_txt3 ',"SUBFL": ' lv_txt4 '}' into sh_json.
  endif.

endfunction.

