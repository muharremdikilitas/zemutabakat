function zem_f001_52.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(T_FIELDS) TYPE  TIHTTPNVP OPTIONAL
*"  EXPORTING
*"     VALUE(RESPONSE) TYPE  STRING
*"----------------------------------------------------------------------

  types : begin of ty_satir,
            stcd1 type c length 16,
            stcd2 type c length 11,
            telf1 type c length 30,
            telfx type c length 31,
            land1 type land1,
          end of ty_satir.

  data : ls_fields     type ihttpnvp,
"         lv_jsonrequest   type string,
         lv_responsejson  type string,
         lv_responsejson2 type string,
         lv_responsejson3 type string,
         lv_responsejson4 type string,
         ls_t003       type zem_t003,
         ls_t005       type zem_t005,
         lv_accno         type zem_de_020,
        " ls_t050       type zem_t050,
        " ls_t051       type zem_t051,
         ls_t010       type                   zem_t010,
         lv_date(10)   type c,
         lv_stcd1      type                   stcd1,
"         lv_chemn      type xfeld,
"         lv_adrnr      type                   adrnr,
         lv_telnr      type                   ad_tlnmbr,
         lv_faxnr      type                   ad_fxnmbr,
         lv_sender     type emnam,
         lv_appnm(100),
         ls_t001       type zem_t001,
         lv_formn      type zem_t003-formn,
      "   lv_t003_formn type zem_t003-formn,
         ls_satir      type ty_satir,
"         lt_dd07v      type standard table of dd07v,
         begin of ls_dd07v,
           domainvaluetext type c length 60,
         end of ls_dd07v.


  sort t_fields by name.
  read table t_fields into ls_fields with  key name = 'formn' binary search.
  if sy-subrc = 0.
    lv_formn =  ls_fields-value.
  endif.


  select  ACCNO
BUDAT
BUKRS
ERDAT
ERNAM
ERZET
FORMN
GJAHR
MSTAT
MTYPE
PERIO
SEQNO
     into CORRESPONDING FIELDS OF ls_t003 from zem_t003 up to 1 rows where formn = lv_formn and seqno = ( select max( seqno ) from zem_t003 where formn = lv_formn  ) ORDER BY PRIMARY KEY.
    ENDSELECT.
  "select single * from zem_t005 into ls_t005 where bukrs eq ls_t003-bukrs.  "#EC CI_ALL_FIELDS_NEEDED
  move sy-datum to lv_date.
  if ls_t003-mtype eq '03'.
*    select  * from zem_t051 into ls_t051  UP TO 1 ROWS where stcd2 eq ls_t003-stcd2 and bukrs eq ls_t003-bukrs ORDER BY PRIMARY KEY. "#EC CI_ALL_FIELDS_NEEDED
*      ENDSELECT.
*    lv_accno = ls_t051-accno.


  elseif ls_t003-mtype eq '04'.
*    select * from zem_t050 into ls_t050 UP TO 1 ROWS where stcd2 eq ls_t003-stcd2 and bukrs eq ls_t003-bukrs ORDER BY PRIMARY KEY.   "#EC CI_ALL_FIELDS_NEEDED
*      ENDSELECT.
*    lv_accno = ls_t050-accno.

  elseif ls_t003-mtype eq '01' or ls_t003-mtype eq '02'.
    lv_accno = ls_t003-accno.
  endif.



*****  case ls_t003-mtype.
*****
*****    when '03' or '04'  .
*****
*****      move sy-datum to lv_date.
*****      concatenate lv_date+6(2) '.' lv_date+4(2) '.' lv_date+0(4) into lv_date.
*****      if ls_t003-mtype eq '03'.
*****        select single * from zem_t051 into ls_t051 where stcd2 eq ls_t003-stcd2 and bukrs eq ls_t003-bukrs.
*****        lv_accno = ls_t051-lv_accno.
*****        lv_dork = ls_t051-btype.
*****      elseif ls_t003-mtype eq '04'.
*****        select single * from zem_t050 into ls_t050 where stcd2 eq ls_t003-stcd2 and bukrs eq ls_t003-bukrs.
*****        lv_accno = ls_t050-lv_accno.
*****        lv_dork = ls_t050-btype.
*****      endif.
*****
*****      call function 'CONVERSION_EXIT_ALPHA_INPUT'
*****        exporting
*****          input  = lv_accno
*****        importing
*****          output = lv_kunnr.
*****
********
********      if lv_dork eq 'D'.
********        select single telf1 telfx from zemtgw_t001 into (lv_telnrlg,lv_faxnrlg)
********          where lv_accno eq lv_kunnr
********          and   bukid eq lv_bukid .
********      elseif lv_dork eq 'K'.
********        select single telf1 telfx from zemtgw_t002 into (lv_telnrlg,lv_faxnrlg)
********          where lv_accno eq lv_kunnr
********          and   bukid eq lv_bukid .
********      endif.
*****
*****
*****
******      select single chemn telnr telfx from zem_t005 into (lv_chemn , lv_telnr , lv_faxnr )  where bukrs eq ls_t003-bukrs.
******      select single chemn telnr telfx from zem_t005 into (lv_chemn , lv_telnr , lv_faxnr )  where bukrs eq ls_t003-bukrs.
*****
*****      select single adrnr from t001 into lv_adrnr where bukrs eq ls_t003-bukrs.
*****      select single chemn from zem_t005 into lv_chemn where bukrs eq ls_t003-bukrs.
*****      select single tel_number from adr2 into lv_telnr where addrnumber eq lv_adrnr.
*****      select single fax_number from adr3 into lv_faxnr where addrnumber eq lv_adrnr.
*****
*****      concatenate lv_responsejson '{"stcd1":"'   lv_stcd1
*****                                '","dlogo":"' ls_t005-dlogo
*****                                '","spimg":"' ls_t005-spimg
*****                                '","wblnk":"' ls_t005-wblnk
*****                                '","adrc1":"' ls_t005-adrc1
*****                                '","name1":"' ls_t005-name1
*****                                '","sicil":"' ls_t005-sicil
*****                                '","telnr":"' lv_telnr
*****                                '","faxnr":"' lv_faxnr
*****                                '","date":"'  lv_date
*****                                '"}' into lv_responsejson.
*****      concatenate '[' lv_responsejson',"mtype"' lv_responsejson2 ', ' lv_responsejson3 ']' into lv_responsejson.


**    when '01' or '02'  ..



****  call function 'ZEM_F001_35'
****    exporting
****      i_spras = 'T'
****    importing
****      e_json  = lv_responsejson2.
****  call function 'ZEM_F001_35'
****    exporting
****      i_spras = 'E'
****    importing
****      e_json  = lv_responsejson3.
***      move sy-datum to lv_date.
***  concatenate lv_date+6(2) '.' lv_date+4(2) '.' lv_date+0(4) into lv_date.
***
***      read table lt_fields into ls_fields with  key name = 'formn'.
***      select single * from zem_t003 into ls_t003
***            where formn =  ls_fields-value and
***                  seqno = (  select max( seqno ) from zem_t003 where formn eq ls_fields-value ).
***  if sy-subrc = 0.

  call function 'CONVERSION_EXIT_ALPHA_INPUT'
    exporting
      input  = lv_accno
    importing
      output = lv_accno.

  if ls_t003-mtype eq '01' or ls_t003-mtype eq '03'.
    select single taxnumber1   as stcd1,
                  taxnumber2   as stcd2,
                  country      as land1
      from i_customer
      where customer eq @lv_accno
      into corresponding fields of @ls_satir.
  elseif ls_t003-mtype eq '02' or ls_t003-mtype eq '04'.
    select single taxnumber1   as stcd1,
                  taxnumber2   as stcd2,
                  country      as land1
      from i_supplier
      where supplier eq @lv_accno
      into corresponding fields of @ls_satir.
  endif.

  data ls_yanit type zem_t015 .
  select  appdt appuz conid email ipadr parnr from zem_t010 into CORRESPONDING FIELDS OF ls_t010 UP TO 1 ROWS where formn =  ls_t003-formn and seqno =  ls_t003-seqno ORDER BY PRIMARY KEY.
    ENDSELECT.
  select single name1 namev from zem_t015 into CORRESPONDING FIELDS OF ls_yanit where parnr = ls_t010-parnr.
***  lv_appnm = ls_yanit-name1 && | | && ls_yanit-namev.
  concatenate ls_yanit-name1 ' ' ls_yanit-namev into lv_appnm .
  if ls_t003-ernam is not initial.
    select single ename from zem_t009 into lv_sender where uname =  ls_t003-ernam and
                                                           bukrs = ls_t003-bukrs.
  endif.
  case ls_t003-mstat.
    when 2.
      clear ls_t001. select single textl from zem_t001 into ls_t001 where  seqnr = 171 and spras = ls_satir-land1.
    when 3.
      clear ls_t001. select single textl from zem_t001 into ls_t001 where  seqnr = 172 and spras = ls_satir-land1.
    when 4.
      clear ls_t001. select textl from zem_t001 into ls_t001 UP TO 1 ROWS where  seqnr = 271 and spras = ls_satir-land1 ORDER BY PRIMARY KEY.
        ENDSELECT.
  endcase.
*endif.
 " select single * from zem_t005 into ls_t005 where bukrs eq ls_t003-bukrs.  "#EC CI_ALL_FIELDS_NEEDED
  move sy-datum to lv_date.
  concatenate lv_date+6(2) '.' lv_date+4(2) '.' lv_date+0(4) into lv_date.

  data : lv_erdatx(50),
         lv_budat2(50),
         lv_durum(10),
         lv_manuel(1).
  clear:lv_manuel.
  if ls_t010-conid is not initial.
    select text from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DO_105' ) into  ls_dd07v UP TO 1 ROWS where language  = 'T' and value_low = @ls_t010-conid ORDER BY PRIMARY KEY.
      ENDSELECT.
    lv_manuel = 'X'.
  endif.
*  lv_erdatx = ls_t003-erdat+6(2) && '.'  && ls_t003-erdat+4(2) && '.' && ls_t003-erdat+0(4) && |-| && ls_t003-erzet+0(2) && ':' && ls_t003-erzet+2(2) && ':' && ls_t003-erzet+4(2).
  concatenate ls_t003-erdat+6(2) '.' ls_t003-erdat+4(2) '.' ls_t003-erdat+0(4) '-' ls_t003-erzet+0(2) ':' ls_t003-erzet+2(2) ':' ls_t003-erzet+4(2) into lv_erdatx .
*  lv_durum = ls_t003-gjahr && |/| && ls_t003-perio && '- '.
  concatenate ls_t003-gjahr  '/' ls_t003-perio '- ' into lv_durum .
*  lv_budat2 = ls_t010-appdt+6(2) && '.'  && ls_t010-appdt+4(2) && '.' && ls_t010-appdt+0(4) && |-| && ls_t010-appuz+0(2) && ':' && ls_t010-appuz+2(2) && ':' && ls_t010-appuz+4(2).
  concatenate ls_t010-appdt+6(2) '.' ls_t010-appdt+4(2) '.' ls_t010-appdt+0(4) '-' ls_t010-appuz+0(2) ':' ls_t010-appuz+2(2) ':' ls_t010-appuz+4(2) into lv_budat2 .
  .
  concatenate lv_responsejson '{"stcd1":"'   lv_stcd1
                        '","dlogo":"'     ls_t005-dlogo
                        '","name":"'      ls_t005-name1
                        '","stcd1":"'     ls_t005-stcd1
                        '","stcd2":"'     ls_t005-stcd2
                        '","spimg":"'     ls_t005-spimg
                        '","upbdr":"'     ls_t005-upbdr
                        '","wblnk":"'     ls_t005-wblnk
                        '","adrc1":"'     ls_t005-adrc1
                        '","name1":"'     ls_t005-name1
                        '","sicil":"'     ls_t005-sicil
                        '","telnr":"'     lv_telnr
                        '","faxnr":"'     lv_faxnr
                        '","date":"'      lv_date
                        '","chemn":"'     ls_t005-chemn
                        '"}' into lv_responsejson.


  concatenate lv_responsejson2 '{"stcd1":"'  ls_satir-stcd1
                           '","stcd2":"'  ls_satir-stcd2
                           '","land1":"'  ls_satir-land1
                           '","telno":"'  ls_satir-telf1
                              '","ip":"'  ls_t010-ipadr
                          '","sender":"'  lv_sender
                           '","appnm":"'  lv_appnm
                           '","mstxt":"'  ls_t001-textl
                           '","erdatx":"' lv_erdatx
                           '","durum":"'  lv_durum
                           '","cevap":"'  ls_dd07v-domainvaluetext
                           '","manuel":"' lv_manuel
                           '","budat":"'  ls_t003-budat
                           '","budat2":"'  lv_budat2
                           '","sdate":"'  ls_t003-erdat
                           '","email":"'  ls_t010-email
                            '","dork":"'  ls_t003-mtype
                            '"}' into lv_responsejson4.
  concatenate '[' lv_responsejson',' lv_responsejson2 ', ' lv_responsejson3 ', ' lv_responsejson4']' into lv_responsejson.

***  endcase.
response =    lv_responsejson.
endfunction.

