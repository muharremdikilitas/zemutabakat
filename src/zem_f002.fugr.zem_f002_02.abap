function zem_f002_02 .
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(FORMN) TYPE  ZEM_DE_001 OPTIONAL
*"     VALUE(GUID) TYPE  SYSUUID_C OPTIONAL
*"     VALUE(LOGINID) TYPE  SYSUUID_C OPTIONAL
*"     VALUE(PARNR) TYPE  PARNR OPTIONAL
*"     VALUE(SEQNO) TYPE  SEQNO OPTIONAL
*"     VALUE(ERRORHANDLER) TYPE  STRING OPTIONAL
*"     VALUE(REMOTE_IP) TYPE  STRING OPTIONAL
*"     VALUE(LV_CLIENT_IP) TYPE  STRING OPTIONAL
*"     VALUE(LV_IPADR) TYPE  IPADDRESS OPTIONAL
*"     VALUE(I_FORM_PDF) TYPE  CHAR1 OPTIONAL
*"  EXPORTING
*"     VALUE(NAVIGATION) TYPE  STRING
*"     VALUE(S_REQUIRED) TYPE  ZEM_S043
*"     VALUE(E_CHANGE) TYPE  ZEM_TT045
*"     VALUE(RAPTAR) TYPE  CHAR10
*"     VALUE(KDAT1) TYPE  CHAR10
*"     VALUE(CHKTX) TYPE  TEXT255
*"     VALUE(T_TOPLAM) TYPE  ZEM_TT032
*"     VALUE(ACCNO) TYPE  ZEM_DE_005
*"     VALUE(EXTRC) TYPE  XFELD
*"     VALUE(EXTRX) TYPE  XFELD
*"     VALUE(WEBSITE) TYPE  ZEM_DE_024
*"     VALUE(NAME1) TYPE  TEXT255
*"     VALUE(ADRESS) TYPE  TEXT255
*"     VALUE(STCD1) TYPE  STCD1
*"     VALUE(LV_LAND1) TYPE  LAND1
*"     VALUE(SPRAS) TYPE  LANGU
*"     VALUE(RECDT) TYPE  ZEM_TT018
*"     VALUE(RECDT3) TYPE  ZEM_TT018
*"     VALUE(RECDT2) TYPE  ZEM_TT018
*"     VALUE(RECEIVERINFO) TYPE  ZEM_S009
*"     VALUE(SENDERINFO) TYPE  ZEM_S008
*"     VALUE(MINFO) TYPE  ZEM_S010
*"     VALUE(SUBRC) TYPE  SY-SUBRC
*"     VALUE(COUNT) TYPE  INT4
*"     VALUE(LS_T005) TYPE  ZEM_T005
*"     VALUE(SPIMG) TYPE  ZEM_DE_008
*"     VALUE(LOGO) TYPE  ZEM_DE_008
*"     VALUE(DARKLOGO) TYPE  ZEM_DE_008
*"     VALUE(EKXWR) TYPE  ZEM_T010-EKXWR
*"     VALUE(ATTVIEW) TYPE  CHAR1
*"     VALUE(REJECT) TYPE  CHAR1
*"     VALUE(E_BKYBS) TYPE  CHAR1
*"     VALUE(E_BKYBS_T) TYPE  ZEM_TT044
*"     VALUE(I_ONAYZI) TYPE  STRING
*"     VALUE(E_EKSTRE_EKRAN) TYPE  ZEM_T031
*"     VALUE(E_CARIEKRAN) TYPE  ZEM_T032
*"     VALUE(E_CARITUTAR) TYPE  CHAR1
*"     VALUE(FILES) TYPE  ZEM_TT050
*"     VALUE(E_IMZA) TYPE  CHAR1
*"     VALUE(E_UPB) TYPE  waers
*"     VALUE(E_FORMAT) TYPE  ZEM_DE_201
*"     VALUE(RECDT4) TYPE  ZEM_TT018
*"----------------------------------------------------------------------

  data : "ls_t001         type zem_t001,
    lv_spras        type c length 2 value 'TR',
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
    begin of ls_adrc,
      city1      type c length 40,
      city2      type c length 40,
      name1      type c length 40,
      name2      type c length 40,
      name3      type c length 40,
      name4      type c length 40,
      post_code1 type c length 10,
    end of ls_adrc,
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
     from zem_t010 into corresponding fields of ls_t010 up to 1 rows where formn = formn and seqno = seqno.
  endselect.

  ekxwr = ls_t010-ekxwr .
  translate ekxwr to upper  case .

  if  ls_t010-statu = '6' and i_form_pdf is initial.
    navigation = 'a004.htm?errorhandler=statu' . exit .
  endif.

  if i_form_pdf is initial.
    call function 'ZEM_F001_23'
      exporting
        i_formn = formn
        i_guuid = guid
        i_parnr = parnr
        i_seqno = seqno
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
           not1  from zem_t003 up to 1 rows  into corresponding fields of ls_info where formn eq formn
                                                                                    and seqno eq seqno.
    endselect.



    select currency from i_companycode into e_upb up to 1 rows where companycode = ls_info-bukrs.
    endselect.

    if e_upb is initial.
      e_upb = 'TRY'.
    endif.





*      ekstre alanları
    if ls_info-mtype = '01' or ls_info-mtype = '02'  and i_form_pdf is initial .

      select * from zem_t031 up to 1 rows into e_ekstre_ekran where bukrs = ls_info-bukrs and mtype = ls_info-mtype. "#EC CI_ALL_FIELDS_NEEDED
      endselect.

      select * from zem_t032 up to 1 rows into e_cariekran    where bukrs = ls_info-bukrs and mtype = ls_info-mtype. "#EC CI_ALL_FIELDS_NEEDED
      endselect.

    endif.


    select zfrmt from zem_t039 into e_format where bukrs = ls_info-bukrs and mtype = ls_info-mtype.
    endselect.


    data : ls_params type zem_t005,
           ls_t008   type zem_t008.

    select * from zem_t005 up to 1 rows into ls_params where bukrs eq ls_info-bukrs.endselect.

    if ls_params-login eq 'X'.
      select  lgnid lgend from zem_t008 up to 1 rows into corresponding fields of ls_t008 where formn eq formn.endselect.
      if ls_t008-lgnid ne loginid or loginid is initial or sy-datum gt ls_t008-lgend.
        navigation = 'a004.htm?errorhandler=nopassword' . exit .
      endif.
    endif.

    if ( ls_info-mtype eq '03' or ls_info-mtype eq '04' ) and ( ls_params-rejrq eq '3' or ls_params-rejrq eq '1' ). " BA/BS Mutabakatı
      s_required-reason = 'X'.
    elseif ( ls_info-mtype eq '01' or ls_info-mtype eq '02' ) and ( ls_params-rejrq eq '3' or ls_params-rejrq eq '2' ). " Cari Mutabakat
      s_required-reason = 'X'.
    else.
      s_required-reason = '' .
    endif.


    if ls_params-repln = 'X'.
      s_required-repliedby = 'X'. "SAPECC-454 cbastaci
    else.
      s_required-repliedby = space.
    endif.


*bsbakiye yetkisi

    if ( ls_params-bkybs = '3'
   and ( ls_info-mtype = '03' or  ls_info-mtype = '04'  )  ) or (  ls_info-mtype = '04' and  ls_params-bkybs = '2') or (  ls_info-mtype = '03' and  ls_params-bkybs = '1').


      e_bkybs = 'X'.

      split ls_info-not1  at '|'  into table lt_split.
      if lt_split is not initial.
        loop at lt_split into ls_split.
          split ls_split at '+' into ls_satir-netwr ls_satir-waers.
          append ls_satir to e_bkybs_t.
        endloop.
      endif.

    endif.


    move ls_info-budat to raptar." Extre detaylarında rapor tarihini belirliyoruz.
    if ls_info-kdat1+0(1) ne '0'.
      concatenate ls_info-kdat1+6(2) '.' ls_info-kdat1+4(2) '.' ls_info-kdat1+0(4) into kdat1. " Extre detaylarında rapor başlangıç tarihini belirliyoruz.
    endif.

    select  mandt into sy-mandt from zem_t005 up to 1 rows where bukrs eq ls_info-bukrs and chemn eq 'X'. "#EC WRITE_OK
    endselect.

    if sy-subrc eq 0.

      concatenate ls_info-budat+6(4) ls_info-budat+3(2) ls_info-budat+0(2) into lv_begda.

      if ls_info-mtype eq '01'.

        call function 'ZEM_F001_38'
          exporting
            i_bukrs  = ls_info-bukrs
            i_kunnr  = ls_info-accno
            i_begda  = lv_begda
          importing
            e_text   = chktx
          tables
            t_toplam = t_toplam.

      elseif ls_info-mtype eq '02'.

        call function 'ZEM_F001_38'
          exporting
            i_bukrs  = ls_info-bukrs
            i_lifnr  = ls_info-accno
            i_begda  = lv_begda
          importing
            e_text   = chktx
          tables
            t_toplam = t_toplam.

      endif.

    endif.


    if ls_info-mstat eq '1' and i_form_pdf is initial.
      update zem_t003
         set mstat = '7'
       where formn eq formn
         and seqno eq seqno.

      update zem_t010
         set statu = '7'
             appdt = sy-datum
             appuz = sy-uzeit
       where formn eq formn
         and seqno eq seqno
         and parnr eq parnr.

    endif.

    if ls_info-mstat eq '1'  or ls_info-mstat eq '7'.
      """"       mutabakat gorontelenme log işlem kısmı başlangıc sarslan

      select * from zem_t010_display into ls_t010_display up to 1 rows where formn eq formn and seqno eq seqno  and parnr eq parnr  order by proc_seqno descending.endselect. "#EC CI_ALL_FIELDS_NEEDED
      if sy-subrc ne 0.

        move :   formn     to ls_t010_display-formn,
                 seqno     to ls_t010_display-seqno,
                 parnr     to ls_t010_display-parnr,
                 sy-datum  to ls_t010_display-appdt,
                 sy-uzeit  to ls_t010_display-appuz,
                 lv_ipadr  to ls_t010_display-ipadr,
                 '001'     to ls_t010_display-proc_seqno.
      else.
        ls_t010_display-proc_seqno = ls_t010_display-proc_seqno + 1 .

        unpack ls_t010_display-proc_seqno to ls_t010_display-proc_seqno .

        move :   sy-datum  to ls_t010_display-appdt,
                 sy-uzeit  to ls_t010_display-appuz,
                 lv_ipadr  to ls_t010_display-ipadr.

      endif.
      modify zem_t010_display from  ls_t010_display.
      """"       mutabakat gorontelenme log işlem kısmı bitiş     sarslan

    endif.
    move ls_info-accno to lv_accno.
    move ls_info-accno to accno.
    move ls_info-bukrs to lv_bukrs.

    clear lv_adrnr.
    select wblnk extrx extrc from zem_t005 up to 1 rows into (website,extrx,extrc) where bukrs eq lv_bukrs.endselect.


    clear ls_adrc.
*    select * from adr2 up to 1 rows into corresponding fields of ls_adr2 where addrnumber eq lv_adrnr.  endselect. "#EC CI_ALL_FIELDS_NEEDED
*    select * from adr3 up to 1 rows into corresponding fields of ls_adr3 where addrnumber eq lv_adrnr.  endselect. "#EC CI_ALL_FIELDS_NEEDED
    concatenate ls_adrc-name1 ls_adrc-name2 into name1  separated by space.
    concatenate ls_adrc-name3 ls_adrc-name4 ls_adrc-city2 ls_adrc-post_code1 ls_adrc-city1 into adress separated by space.



    clear : stcd1,lv_land1.
    if ls_info-mtype = '01' or ls_info-mtype = '06'.
      select single taxnumber1,
                    country
        from i_customer
        where customer eq @lv_accno
        into (@stcd1, @lv_land1).
    elseif ls_info-mtype = '02'  or ls_info-mtype = '07'.
      select single taxnumber1,
                    country
        from i_supplier
        where supplier eq @lv_accno
        into (@stcd1, @lv_land1).
    else.
      select single taxnumber1
        from i_customer
        where customer eq @lv_accno
        into @stcd1.
      if stcd1 is initial.
        select single taxnumber1
          from i_supplier
          where supplier eq @lv_accno
          into @stcd1.
      endif.

      select single country
        from i_customer
        where customer eq @lv_accno
        into @lv_land1.
      if lv_land1 is initial.
        select single country
          from i_supplier
          where supplier eq @lv_accno
          into @lv_land1.
      endif.
    endif.




********      dil işlemleri
    data : ls_t500 type zem_t500.

    select * from zem_t500 into ls_t500 up to 1 rows where bukrs eq ls_info-bukrs.endselect. "#EC CI_ALL_FIELDS_NEEDED

    if ls_t500 is initial .
      if lv_land1 is not initial.
        if lv_land1 eq 'TR'.
          lv_spras = 'TR'.
        else.
          lv_spras = 'EN'.
        endif.
      endif.
    else.
      if ls_t500-compn = lv_land1.
        lv_spras = ls_t500-langu.
      else.
        lv_spras = ls_t500-other_langu.
      endif.
    endif.





***********
    spras = lv_spras.
    call function 'ZEM_F001_45'
      exporting
        i_form = formn
        i_lang = spras
      importing
        e_list = e_change.

    clear : recdt[] , recdt2[] , minfo , receiverinfo , senderinfo , subrc .

    call function 'ZEM_F001_07'
      exporting
        i_formn        = formn
        i_guuid        = guid
        i_parnr        = parnr
        i_seqno        = seqno
        i_spras        = lv_spras
        i_bukrs        = lv_bukrs
        i_upb          = e_upb
        i_form_pdf     = i_form_pdf
      importing
        e_subrc        = subrc
        e_senderinfo   = senderinfo
        e_receiverinfo = receiverinfo
        e_minfo        = minfo
        e_recdt        = recdt
        e_recdt2       = recdt2
        e_recdt3       = recdt3
        e_recdt4       = recdt4.


    describe table recdt lines count.


    if i_form_pdf is initial .
      if subrc eq 1 or subrc eq 3.
        navigation = 'a004.htm?errorhandler=reconciliation' . exit .
      elseif subrc eq 4.

        navigation = 'a004.htm?errorhandler=oldseqno' . exit .
      endif.
    endif.

* Kaşe ve İmza
    select * from zem_t005 up to 1 rows into corresponding fields of ls_t005 where bukrs eq lv_bukrs.endselect. "#EC CI_ALL_FIELDS_NEEDED

    data : ls_t032  type  zem_t032.
    select * from zem_t032 into ls_t032 up to 1 rows where tcurr = 'X' and bukrs = lv_bukrs and  mtype = minfo-mtype.endselect. "#EC CI_ALL_FIELDS_NEEDED
    if ls_t032 is not initial .
      clear : ls_t005-rejbc ,ls_t005-rejbv.
    endif.
    e_caritutar = ls_t005-rejbc.
    if minfo-mtype = '02'.
      e_caritutar = ls_t005-rejbv.
    endif.


    if ls_t005-dpref is not initial.

*      ONYAZI
      data: begin of lt_lines occurs 0,
              tdformat type c length 2,
              tdline   type c length 132,
            end of lt_lines.
      call function 'READ_TEXT'
        exporting
          id       = 'ST'
          language = 'T'
          name     = ls_t005-dpref
          object   = 'TEXT'
        tables
          lines    = lt_lines.
      clear : i_onayzi.

      data : lv_add_chek      type c,
             lv_abap_chek     type c,
             lv_spras_chek    type c,
             lv_mtype_chek    type c,
             lv_control_mtype type char20,
             lv_control_spras type char20.
      "             lv_add_control   type c value '0'. " bu abapsız metinlerin içeriye alınması


      concatenate 'minfo-mtype_eq_' minfo-mtype into lv_control_mtype.
      concatenate 'spras_eq_' spras  into lv_control_spras .
      if spras ne 'T'.
        concatenate 'spras_ne_' spras  into lv_control_spras .
      endif.

      loop at lt_lines .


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
            lt_lines-tdline = receiverinfo-name1.
            concatenate   i_onayzi  lt_lines-tdline into i_onayzi.
          elseif   lt_lines-tdline ne 'abapend'.
            concatenate   i_onayzi  lt_lines-tdline into i_onayzi.
          endif.
        endif.

      endloop.

    endif.
*      ONYAZI

    move ls_t005-spimg to spimg.
    if minfo-mtype = '02'. "satıcı ise ayrı yerden kaşe imza çekeceğim
      move ls_t005-kpimg to spimg.
      ls_t005-spimg = ls_t005-kpimg.
    endif.
    "move ls_t005-blogo to logo.
    "move ls_t005-dlogo to darklogo.

    reject = ''.
    if ( ls_t005-rejec = 3 ) or
       ( ls_t005-rejec = 2   and ( minfo-mtype <>  '03' and minfo-mtype <>  '04' and  minfo-mtype <>  '05') ) or
       ( ls_t005-rejec = 1   and ( minfo-mtype <>  '01' and minfo-mtype <>  '02') ) .
      reject = 'X'.
    else.
      reject =''.
    endif.



*ek alan gorunumu.

    if  ls_t005-aview = 0.
      attview = ''.
    elseif ls_t005-aview = 3.
      attview = 'X'.
    elseif ls_t005-aview = 2 and ( minfo-mtype =   '01' or minfo-mtype =   '02').
      attview = 'X'.
    elseif ls_t005-aview = 1 and ( minfo-mtype =   '03' or minfo-mtype =   '04' or   minfo-mtype =  '05').
      attview = 'X'.
    else.
      attview = ''.
    endif.

*ek alan gozukmuyorsa zorunluluk kalkıyor
    if attview is not initial.

      if ls_t005-obadf = 0 .
        s_required-obadf = ''.
      elseif ( ls_t005-obadf = 2 and ( minfo-mtype <>  '03' and minfo-mtype <>  '04' and  minfo-mtype <>  '05') ) or
        ( ls_t005-obadf = 1 and ( minfo-mtype <>  '01' and minfo-mtype <>  '02') ) or ( ls_t005-obadf = 3 ).
        s_required-obadf = attview = 'X'.
      else.
        s_required-obadf = ''.
      endif.

    else.
      s_required-obadf = ''.
    endif.

  else.
    if i_form_pdf is initial .
      navigation = 'a004.htm?errorhandler=reconciliation' . exit .
    endif.

  endif.


****dosya kontrolu

  if i_form_pdf is initial .
    if minfo-mstat eq 7 or  minfo-mstat eq 1.
      delete from zem_t014 where formn = formn.
    endif.

****dosya kontrolu
    select * from zem_t014 into corresponding fields of table files where formn = formn. "#EC CI_ALL_FIELDS_NEEDED
  endif.
****dosya kontrolu
endfunction.
