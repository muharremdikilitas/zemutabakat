function zem_f001_59.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_FORMN) TYPE  ZEM_DE_001 OPTIONAL
*"  EXPORTING
*"     VALUE(E_JSON) TYPE  STRING
*"----------------------------------------------------------------------

  data lv_veri type string.
  types : begin of ty_mut_form,
            formn type zem_t003-formn,
            seqno type zem_t003-seqno,
            lgnid type zem_t008-lgnid,
            guuid type zem_t008-guuid,
            parnr type zem_t010-parnr,
          end of ty_mut_form.

  data ls_mut_form type ty_mut_form.

  select zem_t003~formn
         zem_t003~seqno
         zem_t008~lgnid
         zem_t008~guuid
         zem_t010~parnr from zem_t003
         inner join  zem_t008 on zem_t008~formn eq zem_t003~formn and  zem_t008~seqno eq zem_t003~seqno
         inner join  zem_t010 on zem_t010~formn eq zem_t003~formn and  zem_t010~seqno eq zem_t003~seqno

    into corresponding fields of  ls_mut_form up to 1 rows
    where zem_t003~formn eq i_formn
      and zem_t003~seqno eq ( select max( seqno ) from zem_t003 where formn eq i_formn ).

  endselect.


  data : ls_formn          type  zem_de_001,
         ls_guid           type  sysuuid_c,
         ls_loginid        type  sysuuid_c,
        ls_parnr          type  parnr,
         ls_seqno          type  seqno,
         ls_errorhandler   type  string,
"         ls_remote_ip      type  string,
"         lv_client_ip   type  string,
"         lv_ipadr       type  ipaddress,
"         ls_form_pdf     type  char1,
"         ls_navigation     type  string,
         ls_required     type  zem_s043,
         lt_change       type  zem_tt045,
         ls_raptar         type  char10,
         lv_kdat1          type  char10,
         ls_chktx          type  text255,
         lt_toplam       type  zem_tt032,
         ls_accno          type  zem_de_005,
         ls_extrc          type  xfeld,
         ls_extrx          type  xfeld,
         ls_website        type  zem_de_024,
         ls_name1          type  text255,
         ls_adress         type  text255,
         ls_stcd1          type  stcd1,
         lv_land1       type  land1,
         ls_spras          type  langu,
         lt_recdt          type  zem_tt018,
         lt_recdt3         type  zem_tt018,
         lt_recdt2         type  zem_tt018,
         ls_receiverinfo   type  zem_s009,
         ls_senderinfo     type  zem_s008,
         ls_minfo          type  zem_s010,
         ls_subrc          type  sy-subrc,
         ls_count          type  int4,
         ls_t005        type  zem_t005,
         ls_spimg          type  zem_de_008,
         ls_logo           type  zem_de_008,
         ls_darklogo       type  zem_de_008,
         ls_ekxwr          type  zem_t010-ekxwr,
         ls_attview        type  char1,
         ls_reject         type  char1,
         ls_bkybs        type  char1,
        " lt_bkybs_t      type  zem_tt044,
"         ls_onayzi       type  string,
"         lt_ekstre_ekran type  zem_t031,
"         lt_cariekran    type  zem_t032,
"         ls_caritutar    type  char1,
        " lt_files          type  zem_tt050,
         ls_imza         type  char1.

*
*  data : begin of ls_info,
*           accno type zem_de_005,
*           bukrs type bukrs,
*           mstat type zem_de_006,
*           lv_kdat1 type zem_de_077,
*           budat type char10,
*           mtype type zem_de_002,
*         end of ls_info.


  ls_formn     = ls_mut_form-formn.
  ls_guid      = ls_mut_form-guuid.
  ls_loginid   = ls_mut_form-lgnid.
  ls_parnr     = ls_mut_form-parnr.
  ls_seqno     = ls_mut_form-seqno.

  data lv_form_pdf type char1.
  lv_form_pdf = 'X'.

  data lv_rdest       type zem_de_104.
  "data lv_navigation type  string .
  call function 'ZEM_F002_02' destination lv_rdest
    exporting
      formn        = ls_formn
      guid         = ls_guid
      loginid      = ls_loginid
      parnr        = ls_parnr
      seqno        = ls_seqno
      errorhandler = ls_errorhandler
      i_form_pdf   = lv_form_pdf
    importing
      s_required   = ls_required
      raptar       = ls_raptar
      kdat1        = lv_kdat1
      chktx        = ls_chktx
      t_toplam     = lt_toplam
      accno        = ls_accno
      extrc        = ls_extrc
      extrx        = ls_extrx
      website      = ls_website
      name1        = ls_name1
      adress       = ls_adress
      stcd1        = ls_stcd1
      lv_land1     = lv_land1
      spras        = ls_spras
      recdt        = lt_recdt
      recdt2       = lt_recdt2
      recdt3       = lt_recdt3
      receiverinfo = ls_receiverinfo
      senderinfo   = ls_senderinfo
      minfo        = ls_minfo
      subrc        = ls_subrc
      count        = ls_count
      ls_t005      = ls_t005
      spimg        = ls_spimg
      logo         = ls_logo
      attview      = ls_attview
      reject       = ls_reject
      darklogo     = ls_darklogo
      e_bkybs      = ls_bkybs
      e_change     = lt_change
      e_imza       = ls_imza
      ekxwr        = ls_ekxwr
      exceptions
        COMMUNICATION_FAILURE = 1
        SYSTEM_FAILURE = 2
        OTHERS        = 3.

  create object go_serializer
    exporting
      iv_data = ls_required.

  go_serializer->serialize( ).

  lv_veri = go_serializer->get_data( ).
  concatenate  '"required":'   lv_veri into e_json .

  if ls_errorhandler is initial.
    ls_errorhandler = ''.
  endif.

  if ls_formn is initial.
    ls_errorhandler = 'a004.htm?errorhandler=reconciliation'.
  endif.

  create object go_serializer
    exporting
      iv_data = ls_errorhandler.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"errorhandler":'   lv_veri into e_json .

***  e_json = e_json && ',"errorhandler":' &&  go_serializer->get_data( ) ..

  create object go_serializer
    exporting
      iv_data = ls_raptar.
  go_serializer->serialize( ).



  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"raptar":'   lv_veri into e_json .
***  e_json = e_json && ',"raptar":' &&  go_serializer->get_data( ) ..


  create object go_serializer
    exporting
      iv_data = lv_kdat1.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"lv_kdat1":'   lv_veri into e_json .


***  e_json = e_json && ',"lv_kdat1":' &&   go_serializer->get_data( ) .


  create object go_serializer
    exporting
      iv_data = ls_ekxwr.
  go_serializer->serialize( ).

  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"ekxwr":'   lv_veri into e_json .


***  e_json = e_json && ',"ekxwr":' &&   go_serializer->get_data( ) .


  create object go_serializer
    exporting
      iv_data = ls_imza.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"eimza":'   lv_veri into e_json .



***  e_json = e_json && ',"eimza":' &&   go_serializer->get_data( ) .



  create object go_serializer
    exporting
      iv_data = ls_chktx.
  go_serializer->serialize( ).

  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"chktx":'   lv_veri into e_json .

***  e_json = e_json && ',"chktx":' &&    go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = lt_toplam.
  go_serializer->serialize( ).

  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"ttoplam":'   lv_veri into e_json .

***  e_json =  e_json && ',"ttoplam":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_accno.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"accno":'   lv_veri into e_json .

***  e_json =  e_json && ',"accno":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_extrc.
  go_serializer->serialize( ).

  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"extrc":'   lv_veri into e_json .

***  e_json =  e_json && ',"extrc":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_extrx.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"extrx":'   lv_veri into e_json .


***  e_json =  e_json && ',"extrx":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_website.
  go_serializer->serialize( ).



  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"website":'   lv_veri into e_json .

***  e_json =  e_json && ',"website":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_name1.
  go_serializer->serialize( ).




  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"name1":'   lv_veri into e_json .

***  e_json =  e_json && ',"name1":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_adress.
  go_serializer->serialize( ).



  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"chktx":'   lv_veri into e_json .
***  e_json =  e_json && ',"chktx":' &&   go_serializer->get_data( ).

  create object go_serializer
    exporting
      iv_data = ls_stcd1.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"stcd1":'   lv_veri into e_json .

***  e_json =   e_json && ',"stcd1":' &&  go_serializer->get_data( ).

  create object go_serializer
    exporting
      iv_data = lv_land1.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"land1":'   lv_veri into e_json .
***  e_json =  e_json && ',"land1":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_spras.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"spras":'   lv_veri into e_json .

***  e_json =  e_json && ',"spras":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = lt_recdt.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"recdt":'   lv_veri into e_json .
***  e_json =  e_json && ',"recdt":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = lt_recdt2.
  go_serializer->serialize( ).



  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"recdt2":'   lv_veri into e_json .
***  e_json =  e_json && ',"recdt2":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = lt_recdt3.
  go_serializer->serialize( ).




  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"recdt3":'   lv_veri into e_json .
***  e_json =  e_json && ',"recdt3":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_receiverinfo.
  go_serializer->serialize( ).



  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"receiverinfo":'   lv_veri into e_json .
***  e_json =  e_json && ',"receiverinfo":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_senderinfo.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"senderinfo":'   lv_veri into e_json .
***  e_json =  e_json && ',"senderinfo":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_minfo.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"minfo":'   lv_veri into e_json .

***  e_json =  e_json && ',"minfo":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_subrc.
  go_serializer->serialize( ).



  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"subrc":'   lv_veri into e_json .
***  e_json =  e_json && ',"subrc":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_count.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"count":'   lv_veri into e_json .
***  e_json =  e_json && ',"count":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_t005.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"t005":'   lv_veri into e_json .
***  e_json =  e_json && ',"t005":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_spimg.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"spimg":'   lv_veri into e_json .
***  e_json =  e_json && ',"spimg":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_logo.
  go_serializer->serialize( ).



  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"logo":'   lv_veri into e_json .
***  e_json =  e_json && ',"logo":' &&  go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_attview.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"attview":'   lv_veri into e_json .

***  e_json = e_json && ',"attview":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_reject.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"reject":'   lv_veri into e_json .
***  e_json = e_json && ',"reject":' &&  go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_darklogo.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"darklogo":'   lv_veri into e_json .
***  e_json =  e_json && ',"darklogo":' &&  go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_bkybs.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"ebkybs":'   lv_veri into e_json .

***  e_json = e_json && ',"ebkybs":' &&   go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = ls_bkybs.
  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"tbkybs":'   lv_veri into e_json .
***  e_json =  e_json && ',"tbkybs":' &&  go_serializer->get_data( ).


  create object go_serializer
    exporting
      iv_data = lt_change.
  go_serializer->serialize( ).



  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"change":'   lv_veri into e_json .
***  e_json = e_json && ',"change":' &&   go_serializer->get_data( ).
*
*  create object go_serializer
*    exporting
*      data = lt_dosya.
*  go_serializer->serialize( ).


  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"dosya":'   lv_veri into e_json .
***  e_json = e_json && ',"dosya":' &&   go_serializer->get_data( ).


  data :lt_t001 type  zem_tt019.
  data :ls_t001 type zem_t001.
  data :ls_021  type  zem_s021.

  select MANDT
SEQNR
SPRAS
TEXTL from zem_t001 into table lt_t001 where spras eq ls_spras and seqnr gt 142 .

  clear: ls_t001.

  sort lt_t001 by seqnr ascending .

  loop at lt_t001 into ls_t001.
    case sy-tabix.
      when 1.   move ls_t001-textl to ls_021-001.
      when 2.   move ls_t001-textl to ls_021-002.
      when 3.   move ls_t001-textl to ls_021-003.
      when 4.   move ls_t001-textl to ls_021-004.
      when 5.   move ls_t001-textl to ls_021-005.
      when 6.   move ls_t001-textl to ls_021-006.
      when 7.   move ls_t001-textl to ls_021-007.
      when 8.   move ls_t001-textl to ls_021-008.
      when 9.   move ls_t001-textl to ls_021-009.
      when 10.  move ls_t001-textl to ls_021-010.
      when 11.  move ls_t001-textl to ls_021-011.
      when 12.  move ls_t001-textl to ls_021-012.
      when 13.  move ls_t001-textl to ls_021-013.
      when 14.  move ls_t001-textl to ls_021-014.
      when 15.  move ls_t001-textl to ls_021-015.
      when 16.  move ls_t001-textl to ls_021-016.
      when 17.  move ls_t001-textl to ls_021-017.
      when 18.  move ls_t001-textl to ls_021-018.
      when 19.  move ls_t001-textl to ls_021-019.
      when 20.  move ls_t001-textl to ls_021-020.
      when 21.  move ls_t001-textl to ls_021-021.
      when 22.  move ls_t001-textl to ls_021-022.
      when 23.  move ls_t001-textl to ls_021-023.
      when 24.  move ls_t001-textl to ls_021-024.
      when 25.  move ls_t001-textl to ls_021-025.
      when 26.  move ls_t001-textl to ls_021-026.
      when 27.  move ls_t001-textl to ls_021-027.
      when 28.  move ls_t001-textl to ls_021-028.
      when 29.  move ls_t001-textl to ls_021-029.
      when 30.  move ls_t001-textl to ls_021-030.
      when 31.  move ls_t001-textl to ls_021-031.
      when 32.  move ls_t001-textl to ls_021-032.
      when 33.  move ls_t001-textl to ls_021-033.
      when 34.  move ls_t001-textl to ls_021-034.
      when 35.  move ls_t001-textl to ls_021-035.
      when 36.  move ls_t001-textl to ls_021-036.
      when 37.  move ls_t001-textl to ls_021-037.
      when 38.  move ls_t001-textl to ls_021-038.
      when 39.  move ls_t001-textl to ls_021-039.
      when 40.  move ls_t001-textl to ls_021-040.
      when 41.  move ls_t001-textl to ls_021-041.
      when 42.  move ls_t001-textl to ls_021-042.
      when 43.  move ls_t001-textl to ls_021-043.
      when 44.  move ls_t001-textl to ls_021-044.
      when 45.  move ls_t001-textl to ls_021-045.
      when 46.  move ls_t001-textl to ls_021-046.
      when 47.  move ls_t001-textl to ls_021-047.
      when 48.  move ls_t001-textl to ls_021-048.
      when 49.  move ls_t001-textl to ls_021-049.
      when 50.  move ls_t001-textl to ls_021-050.
      when 51.  move ls_t001-textl to ls_021-051.
      when 52.  move ls_t001-textl to ls_021-052.
      when 53.  move ls_t001-textl to ls_021-053.
      when 54.  move ls_t001-textl to ls_021-054.
      when 55.  move ls_t001-textl to ls_021-055.
      when 56.  move ls_t001-textl to ls_021-056.
      when 57.  move ls_t001-textl to ls_021-057.
      when 58.  move ls_t001-textl to ls_021-058.
      when 59.  move ls_t001-textl to ls_021-059.
      when 60.  move ls_t001-textl to ls_021-060.
      when 61.  move ls_t001-textl to ls_021-061.
      when 62.  move ls_t001-textl to ls_021-062.
      when 63.  move ls_t001-textl to ls_021-063.
      when 64.  move ls_t001-textl to ls_021-064.
      when 65.  move ls_t001-textl to ls_021-065.
      when 66.  move ls_t001-textl to ls_021-066.
      when 67.  move ls_t001-textl to ls_021-067.
      when 68.  move ls_t001-textl to ls_021-068.
      when 69.  move ls_t001-textl to ls_021-069.
      when 70.  move ls_t001-textl to ls_021-070.
      when 71.  move ls_t001-textl to ls_021-071.
      when 72.  move ls_t001-textl to ls_021-072.
      when 73.  move ls_t001-textl to ls_021-073.
      when 74.  move ls_t001-textl to ls_021-074.
      when 75.  move ls_t001-textl to ls_021-075.
      when 76.  move ls_t001-textl to ls_021-076.
      when 77.  move ls_t001-textl to ls_021-077.
      when 78.  move ls_t001-textl to ls_021-078.
      when 79.  move ls_t001-textl to ls_021-079.
      when 80.  move ls_t001-textl to ls_021-080.
      when 81.  move ls_t001-textl to ls_021-081.
      when 82.  move ls_t001-textl to ls_021-082.
      when 83.  move ls_t001-textl to ls_021-083.
      when 84.  move ls_t001-textl to ls_021-084.
      when 85.  move ls_t001-textl to ls_021-085.
      when 86.  move ls_t001-textl to ls_021-086.
      when 87.  move ls_t001-textl to ls_021-087.
      when 88.  move ls_t001-textl to ls_021-088.
      when 89.  move ls_t001-textl to ls_021-089.
      when 90.  move ls_t001-textl to ls_021-090.
      when 91.  move ls_t001-textl to ls_021-091.
      when 92.  move ls_t001-textl to ls_021-092.
      when 93.  move ls_t001-textl to ls_021-093.
      when 94.  move ls_t001-textl to ls_021-094.
      when 95.  move ls_t001-textl to ls_021-095.
      when 96.  move ls_t001-textl to ls_021-096.
      when 97.  move ls_t001-textl to ls_021-097.
      when 98.  move ls_t001-textl to ls_021-098.
      when 99.  move ls_t001-textl to ls_021-099.
      when 100. move ls_t001-textl to ls_021-100.
      when 101. move ls_t001-textl to ls_021-101.
      when 102. move ls_t001-textl to ls_021-102.
      when 103. move ls_t001-textl to ls_021-103.
      when 104. move ls_t001-textl to ls_021-104.
      when 105. move ls_t001-textl to ls_021-105.
      when 106. move ls_t001-textl to ls_021-106.
      when 107. move ls_t001-textl to ls_021-107.
      when 108. move ls_t001-textl to ls_021-108.
      when 109. move ls_t001-textl to ls_021-109.
      when 110. move ls_t001-textl to ls_021-110.
      when 111. move ls_t001-textl to ls_021-111.
      when 112. move ls_t001-textl to ls_021-112.
      when 113. move ls_t001-textl to ls_021-113.
      when 114. move ls_t001-textl to ls_021-114.
      when 115. move ls_t001-textl to ls_021-115.
      when 116. move ls_t001-textl to ls_021-116.
      when 117. move ls_t001-textl to ls_021-117.
      when 118. move ls_t001-textl to ls_021-118.
      when 119. move ls_t001-textl to ls_021-119.
      when 120. move ls_t001-textl to ls_021-120.
      when 121. move ls_t001-textl to ls_021-121.
      when 122. move ls_t001-textl to ls_021-122.
      when 123. move ls_t001-textl to ls_021-123.
      when 124. move ls_t001-textl to ls_021-124.
      when 125. move ls_t001-textl to ls_021-125.
      when 126. move ls_t001-textl to ls_021-126.
      when 127. move ls_t001-textl to ls_021-127.
      when 128. move ls_t001-textl to ls_021-128.
      when 129. move ls_t001-textl to ls_021-129.
      when 130. move ls_t001-textl to ls_021-130.
      when 131. move ls_t001-textl to ls_021-131.
      when 132. move ls_t001-textl to ls_021-132.
      when 133. move ls_t001-textl to ls_021-133.
      when 134. move ls_t001-textl to ls_021-134.
      when 135. move ls_t001-textl to ls_021-135.
      when 136. move ls_t001-textl to ls_021-136.
      when 137. move ls_t001-textl to ls_021-137.
      when 138. move ls_t001-textl to ls_021-138.
      when 139. move ls_t001-textl to ls_021-139.
      when 140. move ls_t001-textl to ls_021-140.
      when 141. move ls_t001-textl to ls_021-141.
      when 142. move ls_t001-textl to ls_021-142.
      when 143. move ls_t001-textl to ls_021-143.
      when 144. move ls_t001-textl to ls_021-144.
      when 145. move ls_t001-textl to ls_021-145.
      when 146. move ls_t001-textl to ls_021-146.
      when 147. move ls_t001-textl to ls_021-147.
      when 148. move ls_t001-textl to ls_021-148.
      when 149. move ls_t001-textl to ls_021-149.
      when 150. move ls_t001-textl to ls_021-150.
      when 151. move ls_t001-textl to ls_021-151.
      when 152. move ls_t001-textl to ls_021-152.
      when 153. move ls_t001-textl to ls_021-153.
      when 154. move ls_t001-textl to ls_021-154.
      when 155. move ls_t001-textl to ls_021-155.
      when 156. move ls_t001-textl to ls_021-156.
      when 157. move ls_t001-textl to ls_021-157.
      when 158. move ls_t001-textl to ls_021-158.
      when 159. move ls_t001-textl to ls_021-159.
      when 160. move ls_t001-textl to ls_021-160.
      when 161. move ls_t001-textl to ls_021-161.
      when 162. move ls_t001-textl to ls_021-162.
      when 163. move ls_t001-textl to ls_021-163.
      when 164. move ls_t001-textl to ls_021-164.
      when 165. move ls_t001-textl to ls_021-165.
      when 166. move ls_t001-textl to ls_021-166.
      when 167. move ls_t001-textl to ls_021-167.
      when 168. move ls_t001-textl to ls_021-168.
      when 169. move ls_t001-textl to ls_021-169.
      when 170. move ls_t001-textl to ls_021-170.
      when 171. move ls_t001-textl to ls_021-171.
      when 172. move ls_t001-textl to ls_021-172.
      when 173. move ls_t001-textl to ls_021-173.
      when 174. move ls_t001-textl to ls_021-174.
      when 175. move ls_t001-textl to ls_021-175.
      when 176. move ls_t001-textl to ls_021-176.
      when 177. move ls_t001-textl to ls_021-177.
      when 178. move ls_t001-textl to ls_021-178.
      when 179. move ls_t001-textl to ls_021-179.
      when 180. move ls_t001-textl to ls_021-180.
      when 181. move ls_t001-textl to ls_021-181.
      when 182. move ls_t001-textl to ls_021-182.
      when 183. move ls_t001-textl to ls_021-183.
      when 184. move ls_t001-textl to ls_021-184.
      when 185. move ls_t001-textl to ls_021-185.
      when 186. move ls_t001-textl to ls_021-186.
      when 187. move ls_t001-textl to ls_021-187.
      when 188. move ls_t001-textl to ls_021-188.
      when 189. move ls_t001-textl to ls_021-189.
      when 190. move ls_t001-textl to ls_021-190.
      when 191. move ls_t001-textl to ls_021-191.
      when 192. move ls_t001-textl to ls_021-192.
      when 193. move ls_t001-textl to ls_021-193.
      when 194. move ls_t001-textl to ls_021-194.
      when 195. move ls_t001-textl to ls_021-195.
      when 196. move ls_t001-textl to ls_021-196.
      when 197. move ls_t001-textl to ls_021-197.
      when 198. move ls_t001-textl to ls_021-198.
      when 199. move ls_t001-textl to ls_021-199.
      when 200. move ls_t001-textl to ls_021-200.
    endcase.
  endloop.

 " data ls_telnumber  type  text255.
*  concatenate ls_021-073 ':' ls_senderinfo-telno  ls_021-074 ':'
*  ls_senderinfo-faxno into ls_telnumber separated by space.


  create object go_serializer
    exporting
      iv_data = ls_021.
  go_serializer->serialize( ).

  lv_veri = go_serializer->get_data( ).
  concatenate e_json  ',"s021":'   lv_veri into e_json .

***  e_json =  e_json && ',"s021":' &&   go_serializer->get_data( )  ..
**  e_json = '{' && e_json && '}'.

  concatenate '{'  e_json '}' into e_json .

endfunction.
