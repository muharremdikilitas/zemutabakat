function zem_f002_02 .
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_FORMN) TYPE  ZEM_DE_001 OPTIONAL
*"     VALUE(I_GUID) TYPE  SYSUUID_C OPTIONAL
*"     VALUE(I_LOGINID) TYPE  SYSUUID_C OPTIONAL
*"     VALUE(I_PARNR) TYPE  PARNR OPTIONAL
*"     VALUE(I_SEQNO) TYPE  SEQNO OPTIONAL
*"     VALUE(I_ERRORHANDLER) TYPE  STRING OPTIONAL
*"     VALUE(I_REMOTE_IP) TYPE  STRING OPTIONAL
*"     VALUE(IV_CLIENT_IP) TYPE  STRING OPTIONAL
*"     VALUE(IV_IPADR) TYPE  IPADDRESS OPTIONAL
*"     VALUE(I_FORM_PDF) TYPE  CHAR1 OPTIONAL
*"  EXPORTING
*"     VALUE(E_NAVIGATION) TYPE  STRING
*"     VALUE(E_REQUIRED) TYPE  ZEM_S043
*"     VALUE(E_CHANGE) TYPE  ZEM_TT045
*"     VALUE(E_RAPTAR) TYPE  CHAR10
*"     VALUE(E_KDAT1) TYPE  CHAR10
*"     VALUE(E_CHKTX) TYPE  TEXT255
*"     VALUE(E_TOPLAM) TYPE  ZEM_TT032
*"     VALUE(E_ACCNO) TYPE  ZEM_DE_005
*"     VALUE(E_EXTRC) TYPE  XFELD
*"     VALUE(E_EXTRX) TYPE  XFELD
*"     VALUE(E_WEBSITE) TYPE  ZEM_DE_024
*"     VALUE(E_NAME1) TYPE  TEXT255
*"     VALUE(E_ADRESS) TYPE  TEXT255
*"     VALUE(E_STCD1) TYPE  STCD1
*"     VALUE(EV_LAND1) TYPE  LAND1
*"     VALUE(E_SPRAS) TYPE  LANGU
*"     VALUE(E_RECDT) TYPE  ZEM_TT018
*"     VALUE(E_RECDT3) TYPE  ZEM_TT018
*"     VALUE(E_RECDT2) TYPE  ZEM_TT018
*"     VALUE(E_RECEIVERINFO) TYPE  ZEM_S009
*"     VALUE(E_SENDERINFO) TYPE  ZEM_S008
*"     VALUE(E_MINFO) TYPE  ZEM_S010
*"     VALUE(E_SUBRC) TYPE  SY-SUBRC
*"     VALUE(E_COUNT) TYPE  INT4
*"     VALUE(E_LS_T005) TYPE  ZEM_T005
*"     VALUE(E_SPIMG) TYPE  ZEM_DE_008
*"     VALUE(E_LOGO) TYPE  ZEM_DE_008
*"     VALUE(E_DARKLOGO) TYPE  ZEM_DE_008
*"     VALUE(E_EKXWR) TYPE  ZEM_T010-EKXWR
*"     VALUE(E_ATTVIEW) TYPE  CHAR1
*"     VALUE(E_REJECT) TYPE  CHAR1
*"     VALUE(E_BKYBS) TYPE  CHAR1
*"     VALUE(E_BKYBS_T) TYPE  ZEM_TT044
*"     VALUE(E_ONAYZI) TYPE  STRING
*"     VALUE(E_EKSTRE_EKRAN) TYPE  ZEM_T031
*"     VALUE(E_CARIEKRAN) TYPE  ZEM_T032
*"     VALUE(E_CARITUTAR) TYPE  CHAR1
*"     VALUE(E_FILES) TYPE  ZEM_TT050
*"     VALUE(E_IMZA) TYPE  CHAR1
*"     VALUE(E_UPB) TYPE  WAERS
*"     VALUE(E_FORMAT) TYPE  ZEM_DE_201
*"     VALUE(E_RECDT4) TYPE  ZEM_TT018
*"----------------------------------------------------------------------


  TYPES: BEGIN OF ty_address,
         city1      TYPE string,
         city2      TYPE string,
         name1      TYPE string,
         name2      TYPE string,
         name3      TYPE string,
         name4      TYPE string,
         post_code1 TYPE string,
       END OF ty_address.

  data : "ls_t001         type zem_t001,
    lv_spras        type langu value 'T',
    lv_accno        type zem_de_005,
    " ls_attachcount     type i,
    ls_satir        type zem_s047,
    "         lv_kdate        type char10,
    "         lv_keydate         type datum,
    "         ls_xdetail         type xfeld,
    "         ls_s001         type zem_s001,
    "         lt_s001         type zem_tt001,
    "         ls_s002         type zem_s001,
    "      lt_s002         type zem_tt001,
    "       lv_count        type i,
    "         lv_netwr(20)    type c,
    "         lv_shkzx(1)     type c,
    "         lv_shtxt        type string,
    "         lv_bldat        type char10,
    "         lv_cpudt        type char10,
    "         lv_str1         type string,
    "         lv_responsejson    type string,
    lv_bukrs        type bukrs,
    lv_adrnr        type adrnr,
    ls_adrc         type ty_address,
    "         ls_adr2         type adr2,
    "         ls_adr3         type adr3,
    "         lv_wblnk        type zem_de_024,
    ls_t010         type zem_t010,
    lv_subrc        type sy-subrc,
    "         ls_items        type bapi3008_2,
    "         lt_items        like table of ls_items,
    "         ls_itms         type bapi3007_2,
    "         lt_itms         like table of ls_itms,
    lt_split        type table of string,
    lv_begda        type begda,
    ls_t010_display type zem_t010_display,
    ls_split        type string.


  data : begin of ls_info,
           accno type zem_de_005,
           stcd2 type stcd2,
           bukrs type bukrs,
           mstat type zem_de_006,
           kdat1 type zem_de_077,
           budat type char10,
           mtype type zem_de_002,
           not1  type char255,
         end of ls_info.



  select
    ekxwr
statu
     from zem_t010 into corresponding fields of ls_t010 up to 1 rows where formn = i_formn and seqno = i_seqno.  "#EC CI_NOORDER
  endselect.

  e_ekxwr = ls_t010-ekxwr .
  translate e_ekxwr to upper  case .

  if  ls_t010-statu = '6' and i_form_pdf is initial.
    e_navigation = 'a004.htm?errorhandler=statu' . exit .
  endif.

  if i_form_pdf is initial.
    call function 'ZEM_F001_23'
      exporting
        i_formn = i_formn
        i_guuid = i_guid
        i_parnr = i_parnr
        i_seqno = i_seqno
      importing
        e_subrc = lv_subrc.

  endif.
  if lv_subrc ne 1.

*    if i_form_pdf is initial .
*      select count( * ) from zem_t014 into ls_attachcount where  formn eq formn
*                                                          and seqno eq seqno
*                                                          and parnr eq parnr.
*    endif.
    select accno
           stcd2
           bukrs
           mstat
           kdat1
           budat
           mtype
           not1  from zem_t003 up to 1 rows  into corresponding fields of ls_info where formn eq i_formn
                                                                                    and seqno eq i_seqno.  "#EC CI_NOORDER
    endselect.



    select currency from i_companycode into @e_upb up to 1 rows where companycode = @ls_info-bukrs.  "#EC CI_NOORDER
    endselect.

    if e_upb is initial.
      e_upb = 'TRY'.
    endif.





*      ekstre alanları
    if ls_info-mtype = '01' or ls_info-mtype = '02'  and i_form_pdf is initial .

      select * from zem_t031 up to 1 rows into e_ekstre_ekran where bukrs = ls_info-bukrs and mtype = ls_info-mtype. "#EC CI_ALL_FIELDS_NEEDED
      endselect.  "#EC CI_NOORDER

      select * from zem_t032 up to 1 rows into e_cariekran    where bukrs = ls_info-bukrs and mtype = ls_info-mtype. "#EC CI_ALL_FIELDS_NEEDED
      endselect.  "#EC CI_NOORDER

    endif.


    select zfrmt from zem_t039 into e_format where bukrs = ls_info-bukrs and mtype = ls_info-mtype.  "#EC CI_NOORDER
    endselect.


    data : ls_params type zem_t005,
           ls_t008   type zem_t008.

    select * from zem_t005 up to 1 rows into ls_params where bukrs eq ls_info-bukrs.endselect.    "#EC CI_ALL_FIELDS_NEEDED

    if ls_params-login eq 'X'.  "#EC CI_NOORDER
      select  lgnid lgend from zem_t008 up to 1 rows into corresponding fields of ls_t008 where formn eq i_formn.endselect.  "#EC CI_NOORDER
      if ls_t008-lgnid ne i_loginid or i_loginid is initial or sy-datum gt ls_t008-lgend.
        e_navigation = 'a004.htm?errorhandler=nopassword' . exit .
      endif.
    endif.

    if ( ls_info-mtype eq '03' or ls_info-mtype eq '04' ) and ( ls_params-rejrq eq '3' or ls_params-rejrq eq '1' ). " BA/BS Mutabakatı
      e_required-reason = 'X'.
    elseif ( ls_info-mtype eq '01' or ls_info-mtype eq '02' ) and ( ls_params-rejrq eq '3' or ls_params-rejrq eq '2' ). " Cari Mutabakat
      e_required-reason = 'X'.
    else.
      e_required-reason = '' .
    endif.


    if ls_params-repln = 'X'.
      e_required-repliedby = 'X'. "SAPECC-454 cbastaci
    else.
      e_required-repliedby = space.
    endif.


*bsbakiye yetkisi

    if ( ls_params-bkybs = '3'
   and ( ls_info-mtype = '03' or  ls_info-mtype = '04'  )  ) or (  ls_info-mtype = '04' and  ls_params-bkybs = '2') or (  ls_info-mtype = '03' and  ls_params-bkybs = '1').


      e_bkybs = 'X'.

      split ls_info-not1  at '|'  into table lt_split.
      if lt_split is not initial.
        loop at lt_split into ls_split.  "#EC CI_NESTED
          split ls_split at '+' into ls_satir-netwr ls_satir-waers.
          append ls_satir to e_bkybs_t.
        endloop.
      endif.

    endif.


    move ls_info-budat to e_raptar." Extre detaylarında rapor tarihini belirliyoruz.
    if ls_info-kdat1+0(1) ne '0'.
      concatenate ls_info-kdat1+6(2) '.' ls_info-kdat1+4(2) '.' ls_info-kdat1+0(4) into e_kdat1. " Extre detaylarında rapor başlangıç tarihini belirliyoruz.
    endif.

    select  mandt into sy-mandt from zem_t005 up to 1 rows where bukrs eq ls_info-bukrs and chemn eq 'X'. "#EC WRITE_OK
    endselect.  "#EC CI_NOORDER

    if sy-subrc eq 0.

      concatenate ls_info-budat+6(4) ls_info-budat+3(2) ls_info-budat+0(2) into lv_begda.

      if ls_info-mtype eq '01'.

        call function 'ZEM_F001_38'
          exporting
            i_bukrs  = ls_info-bukrs
            i_kunnr  = ls_info-accno
            i_begda  = lv_begda
          importing
            e_text   = e_chktx
          tables
            t_toplam = e_toplam.

      elseif ls_info-mtype eq '02'.

        call function 'ZEM_F001_38'
          exporting
            i_bukrs  = ls_info-bukrs
            i_lifnr  = ls_info-accno
            i_begda  = lv_begda
          importing
            e_text   = e_chktx
          tables
            t_toplam = e_toplam.

      endif.

    endif.


    if ls_info-mstat eq '1' and i_form_pdf is initial.
      update zem_t003
         set mstat = '7'
       where formn eq i_formn
         and seqno eq i_seqno.

      update zem_t010
         set statu = '7'
             appdt = sy-datum
             appuz = sy-uzeit
       where formn eq i_formn
         and seqno eq i_seqno
         and parnr eq i_parnr.

    endif.

    if ls_info-mstat eq '1'  or ls_info-mstat eq '7'.
      """"       mutabakat gorontelenme log işlem kısmı başlangıc sarslan

      select * from zem_t010_display into ls_t010_display up to 1 rows where formn eq i_formn and seqno eq i_seqno  and parnr eq i_parnr  order by proc_seqno descending.endselect. "#EC CI_ALL_FIELDS_NEEDED
      if sy-subrc ne 0.

        move :   i_formn     to ls_t010_display-formn,
                 i_seqno     to ls_t010_display-seqno,
                 i_parnr     to ls_t010_display-parnr,
                 sy-datum  to ls_t010_display-appdt,
                 sy-uzeit  to ls_t010_display-appuz,
                 iv_ipadr  to ls_t010_display-ipadr,
                 '001'     to ls_t010_display-proc_seqno.
      else.
        ls_t010_display-proc_seqno = ls_t010_display-proc_seqno + 1 .

        unpack ls_t010_display-proc_seqno to ls_t010_display-proc_seqno .

        move :   sy-datum  to ls_t010_display-appdt,
                 sy-uzeit  to ls_t010_display-appuz,
                 iv_ipadr  to ls_t010_display-ipadr.

      endif.
      modify zem_t010_display from  ls_t010_display.
      """"       mutabakat gorontelenme log işlem kısmı bitiş     sarslan

    endif.
    move ls_info-accno to lv_accno.
    move ls_info-accno to e_accno.
    move ls_info-bukrs to lv_bukrs.

SELECT SINGLE
       AddressID
  FROM I_CompanyCode
  WHERE CompanyCode = @lv_bukrs
  INTO @lv_adrnr.
    select wblnk extrx extrc from zem_t005 up to 1 rows into (e_website,e_extrx,e_extrc) where bukrs eq lv_bukrs.endselect.  "#EC CI_NOORDER


SELECT SINGLE
       CityName             AS city1,
       District             AS city2,
       BusinessPartnerName1 AS name1,
       BusinessPartnerName2 AS name2,
       BusinessPartnerName3 AS name3,
       BusinessPartnerName4 AS name4,
       PostalCode           AS post_code1
  FROM i_address
  WHERE AddressID = @lv_adrnr
  INTO CORRESPONDING FIELDS OF @ls_adrc.

*    select * from adr2 up to 1 rows into corresponding fields of ls_adr2 where addrnumber eq lv_adrnr.  endselect. "#EC CI_ALL_FIELDS_NEEDED
*    select * from adr3 up to 1 rows into corresponding fields of ls_adr3 where addrnumber eq lv_adrnr.  endselect. "#EC CI_ALL_FIELDS_NEEDED
    concatenate ls_adrc-name1 ls_adrc-name2 into e_name1  separated by space.
    concatenate ls_adrc-name3 ls_adrc-name4 ls_adrc-city2 ls_adrc-post_code1 ls_adrc-city1 into e_adress separated by space.



 CLEAR: e_stcd1, ev_land1.

IF ls_info-mtype = '01' OR ls_info-mtype = '06'.

  SELECT SINGLE
         TaxNumber1,
         Country
    FROM I_Customer
    WHERE Customer = @lv_accno
    INTO (@e_stcd1, @ev_land1).

ELSEIF ls_info-mtype = '02' OR ls_info-mtype = '07'.

  SELECT SINGLE
         TaxNumber1,
         Country
    FROM I_Supplier
    WHERE Supplier = @lv_accno
    INTO (@e_stcd1, @ev_land1).

ELSE.

  SELECT SINGLE
         TaxNumber1,
         Country
    FROM I_Customer
    WHERE Customer = @lv_accno
    INTO (@e_stcd1, @ev_land1).

  IF e_stcd1 IS INITIAL AND ev_land1 IS INITIAL.

    SELECT SINGLE
           TaxNumber1,
           Country
      FROM I_Supplier
      WHERE Supplier = @lv_accno
      INTO (@e_stcd1, @ev_land1).

  ENDIF.

ENDIF.




********      dil işlemleri
    data : ls_t500 type zem_t500.

    select * from zem_t500 into ls_t500 up to 1 rows where bukrs eq ls_info-bukrs.endselect. "#EC CI_ALL_FIELDS_NEEDED

    if ls_t500 is initial .  "#EC CI_NOORDER
      if ev_land1 is not initial.
        if ev_land1 eq 'TR'.
          lv_spras = 'TR'.
        else.
          lv_spras = 'EN'.
        endif.
      endif.
    else.
      if ls_t500-compn = ev_land1.
        lv_spras = ls_t500-langu.
      else.
        lv_spras = ls_t500-other_langu.
      endif.
    endif.





***********
    e_spras = lv_spras.
    call function 'ZEM_F001_45'
      exporting
        i_form = i_formn
        i_lang = e_spras
      importing
        e_list = e_change.

    clear : e_recdt[] , e_recdt2[] , e_minfo , e_receiverinfo , e_senderinfo , e_subrc .

    call function 'ZEM_F001_07'
      exporting
        i_formn        = i_formn
        i_guuid        = i_guid
        i_parnr        = i_parnr
        i_seqno        = i_seqno
        i_spras        = lv_spras
        i_bukrs        = lv_bukrs
        i_upb          = e_upb
        i_form_pdf     = i_form_pdf
      importing
        e_subrc        = e_subrc
        e_senderinfo   = e_senderinfo
        e_receiverinfo = e_receiverinfo
        e_minfo        = e_minfo
        e_recdt        = e_recdt
        e_recdt2       = e_recdt2
        e_recdt3       = e_recdt3
        e_recdt4       = e_recdt4.


    describe table e_recdt lines e_count.


    if i_form_pdf is initial .
      if e_subrc eq 1 or e_subrc eq 3.
        e_navigation = 'a004.htm?errorhandler=reconciliation' . exit .
      elseif e_subrc eq 4.

        e_navigation = 'a004.htm?errorhandler=oldseqno' . exit .
      endif.
    endif.

* Kaşe ve İmza
    select * from zem_t005 up to 1 rows into corresponding fields of e_ls_t005 where bukrs eq lv_bukrs.endselect. "#EC CI_ALL_FIELDS_NEEDED

    data : ls_t032  type  zem_t032.  "#EC CI_NOORDER
    select * from zem_t032 into ls_t032 up to 1 rows where tcurr = 'X' and bukrs = lv_bukrs and  mtype = e_minfo-mtype.endselect. "#EC CI_ALL_FIELDS_NEEDED
    if ls_t032 is not initial .  "#EC CI_NOORDER
      clear : e_ls_t005-rejbc ,e_ls_t005-rejbv.
    endif.
    e_caritutar = e_ls_t005-rejbc.
    if e_minfo-mtype = '02'.
      e_caritutar = e_ls_t005-rejbv.
    endif.


    if e_ls_t005-dpref is not initial.

*      ONYAZI
      data lt_lines  type tlinetab with header line.
      call function 'READ_TEXT'
        exporting
          id       = 'ST'
          language = 'T'
          name     = e_ls_t005-dpref
          object   = 'TEXT'
        tables
          lines    = lt_lines.
      clear : e_onayzi.

      data : lv_add_chek      type c,
             lv_abap_chek     type c,
             lv_spras_chek    type c,
             lv_mtype_chek    type c,
             lv_control_mtype type char20,
             lv_control_spras type char20.
      "             lv_add_control   type c value '0'. " bu abapsız metinlerin içeriye alınması


      concatenate 'minfo-mtype_eq_' e_minfo-mtype into lv_control_mtype.
      concatenate 'spras_eq_' e_spras  into lv_control_spras .
      if e_spras ne 'T'.
        concatenate 'spras_ne_' e_spras  into lv_control_spras .
      endif.

      loop at lt_lines .  "#EC CI_NESTED


        clear:  lv_add_chek.
        if lv_abap_chek = ''.
          lv_add_chek  = 'X'.
        endif.
        if lt_lines-tdline = 'abapstart'.
          lv_abap_chek = 'X'.
          lv_add_chek = ''.
        elseif lt_lines-tdline = 'abapend'.
          lv_abap_chek = ''.
          lv_add_chek  = 'X'.
        endif.

        if  lv_abap_chek = 'X'. " abap kodu başladı mı


          find 'minfo-mtype'  in lt_lines-tdline.  "burda mutabakat tipini kontrol ettim.
          if  sy-subrc eq 0 .
            if lt_lines-tdline = lv_control_mtype.
              lv_mtype_chek = 'X'.
            else.
              clear :  lv_mtype_chek , lv_spras_chek.
            endif.
          endif.



          if lv_mtype_chek = 'X'.     "mtype doruysa dile bakıcam
            find 'spras'  in lt_lines-tdline.
            if  sy-subrc eq 0 .
              if lt_lines-tdline = lv_control_spras.
                lv_spras_chek = 'X'.
              else.
                clear lv_spras_chek.
              endif.
            endif.

          endif.

          if lv_spras_chek eq 'X' and  lv_mtype_chek = 'X'. "hem dil hem tip uydugunda
            lv_add_chek = 'X'.
            if lt_lines-tdline = lv_control_spras or lt_lines-tdline = lv_control_mtype .
              continue.
            endif.

          endif.
        endif.

        if lv_add_chek eq 'X' or lv_abap_chek is initial .
*            IF lt_lines-tdline = '&name'.
*              lt_lines-tdline = receiverinfo-name1.
*            ENDIF.

          if lt_lines-tdline eq '&name'.
            lt_lines-tdline = e_receiverinfo-name1.
            concatenate   e_onayzi  lt_lines-tdline into e_onayzi.
          elseif   lt_lines-tdline ne 'abapend'.
            concatenate   e_onayzi  lt_lines-tdline into e_onayzi.
          endif.
        endif.

      endloop.

    endif.
*      ONYAZI

    move e_ls_t005-spimg to e_spimg.
    if e_minfo-mtype = '02'. "satıcı ise ayrı yerden kaşe imza çekeceğim
      move e_ls_t005-kpimg to e_spimg.
      e_ls_t005-spimg = e_ls_t005-kpimg.
    endif.
    "move ls_t005-blogo to logo.
    "move ls_t005-dlogo to darklogo.

    e_reject = ''.
    if ( e_ls_t005-rejec = 3 ) or
       ( e_ls_t005-rejec = 2   and ( e_minfo-mtype <>  '03' and e_minfo-mtype <>  '04' and  e_minfo-mtype <>  '05') ) or
       ( e_ls_t005-rejec = 1   and ( e_minfo-mtype <>  '01' and e_minfo-mtype <>  '02') ) .
      e_reject = 'X'.
    else.
      e_reject =''.
    endif.



*ek alan gorunumu.

    if  e_ls_t005-aview = 0.
      e_attview = ''.
    elseif e_ls_t005-aview = 3.
      e_attview = 'X'.
    elseif e_ls_t005-aview = 2 and ( e_minfo-mtype =   '01' or e_minfo-mtype =   '02').
      e_attview = 'X'.
    elseif e_ls_t005-aview = 1 and ( e_minfo-mtype =   '03' or e_minfo-mtype =   '04' or   e_minfo-mtype =  '05').
      e_attview = 'X'.
    else.
      e_attview = ''.
    endif.

*ek alan gozukmuyorsa zorunluluk kalkıyor
    if e_attview is not initial.

      if e_ls_t005-obadf = 0 .
        e_required-obadf = ''.
      elseif ( e_ls_t005-obadf = 2 and ( e_minfo-mtype <>  '03' and e_minfo-mtype <>  '04' and  e_minfo-mtype <>  '05') ) or
        ( e_ls_t005-obadf = 1 and ( e_minfo-mtype <>  '01' and e_minfo-mtype <>  '02') ) or ( e_ls_t005-obadf = 3 ).
        e_required-obadf = e_attview = 'X'.
      else.
        e_required-obadf = ''.
      endif.

    else.
      e_required-obadf = ''.
    endif.

  else.
    if i_form_pdf is initial .
      e_navigation = 'a004.htm?errorhandler=reconciliation' . exit .
    endif.

  endif.


****dosya kontrolu

  if i_form_pdf is initial .
    if e_minfo-mstat eq 7 or  e_minfo-mstat eq 1.
      delete from zem_t014 where formn = i_formn.
    endif.

****dosya kontrolu
    select * from zem_t014 into corresponding fields of table e_files where formn = i_formn. "#EC CI_ALL_FIELDS_NEEDED
  endif.  "#EC CI_NOORDER
****dosya kontrolu
endfunction.
