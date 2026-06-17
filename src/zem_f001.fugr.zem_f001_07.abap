function zem_f001_07.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_FORMN) TYPE  ZEM_DE_001 OPTIONAL
*"     VALUE(I_GUUID) TYPE  SYSUUID_C OPTIONAL
*"     VALUE(I_PARNR) TYPE  PARNR OPTIONAL
*"     VALUE(I_SEQNO) TYPE  SEQNO OPTIONAL
*"     VALUE(I_SPRAS) TYPE  LANGU OPTIONAL
*"     VALUE(I_BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(I_UPB) TYPE  T001-WAERS OPTIONAL
*"     VALUE(I_FORM_PDF) TYPE  CHAR1 OPTIONAL
*"  EXPORTING
*"     VALUE(E_SUBRC) TYPE  SY-SUBRC
*"     VALUE(E_SENDERINFO) TYPE  ZEM_S008
*"     VALUE(E_RECEIVERINFO) TYPE  ZEM_S009
*"     VALUE(E_MINFO) TYPE  ZEM_S010
*"     VALUE(E_RECDT) TYPE  ZEM_TT018
*"     VALUE(E_RECDT2) TYPE  ZEM_TT018
*"     VALUE(E_RECDT3) TYPE  ZEM_TT018
*"     VALUE(E_RECDT4) TYPE  ZEM_TT018
*"----------------------------------------------------------------------



  types: BEGIN OF ty_t003_compat,
        accno  type zem_t003-accno,
        budat  type zem_t003-budat,
        dcoun  type zem_t003-dcoun,
        odktp  type zem_t003-odktp,
        ernam  type zem_t003-ernam,
        formn  type zem_t003-formn,
        gjahr  type zem_t003-gjahr,
        mstat  type zem_t003-mstat,
        mtype  type zem_t003-mtype,
        netwr  type zem_t003-netwr,
        perio  type zem_t003-perio,
        seqtr  type zem_t003-seqtr,
        seqen  type zem_t003-seqen,
        seqno  type zem_t003-seqno,
        shkzg  type zem_t003-shkzg,
        shkzt  type zem_t003-shkzt,
        waers  type zem_t003-waers,
       END OF ty_t003_compat.


  data : ls_recdt             type zem_s019,
          ls_recdt_denetim     type zem_s019,
         ls_toplam            type zem_s019,
         ls_toplam_odk        type zem_s019,
         ls_toplam_genel      type zem_s019,
         ls_t001              type zem_t001,
         lt_t001              like table of ls_t001,
         lv_sumnt_cari        type netwr,
         lv_sumnt_odk         type netwr,
         lv_sumnt_general     type netwr,
         lv_sum               type netwr,
         lv_sum_nettr         type netwr,
         lv_sum_netwr         type netwr,
         lv_sumntbuffer       type netwr,
         lv_sumntbuffer_netwr type netwr,
         lv_sum_count         type netwr,
         lv_shkzx             type char1,
         lt_general_recdt     type zem_tt018,
         lv_para              type webtr,
         ls_cost(7)           type p decimals 2,
         lt_t003              type standard table of zem_t003,
         ls_t003              type zem_t003,
         ls_t039              type zem_t039,
         ls_t005              type zem_t005,
         lv_webtr             type webtr,
         lv_webtr_txt         type char20.


  select
GENTO
TODKT
TOODK
TOROW
TOTPB
     from zem_t005 into ls_t005 up to 1 rows where bukrs = i_bukrs .
 endselect.

  select * from zem_t001 into corresponding fields of ls_t001 where spras eq i_spras and seqnr gt 142. "#EC CI_ALL_FIELDS_NEEDED
    append ls_t001 to lt_t001.
  endselect.

  sort lt_t001 by seqnr spras.
  clear: ls_t001.

  perform control_form using  i_formn i_guuid i_parnr i_seqno changing e_subrc .

  if i_form_pdf is not initial.
    e_subrc = 0.
  endif.

  check e_subrc ne 1 .

  perform get_form_data using i_formn
                              i_parnr
                              i_seqno
                              i_spras
                              i_bukrs
                     changing e_senderinfo
                              e_receiverinfo
                              e_minfo.


  select zfrmt from zem_t039 into corresponding fields of ls_t039 up to 1 rows where bukrs = i_bukrs and mtype = e_minfo-mtype. endselect.

  if e_minfo-mtype eq '01' or e_minfo-mtype eq '02'  or e_minfo-mtype eq '06' or e_minfo-mtype eq '07' or e_minfo-mtype eq '08'.
*  if e_minfo-mtype eq '01' or e_minfo-mtype eq '02'.

****    select * from zem_t003  where formn eq i_formn and seqno eq i_seqno and gsber eq gv_gsber.
select accno budat dcoun odktp ernam formn seqtr seqen gjahr mstat mtype netwr perio seqno shkzg shkzt waers
 from zem_t003 into CORRESPONDING FIELDS OF table lt_t003 where formn eq  i_formn and seqno eq i_seqno and gsber eq gv_gsber.
    sort lt_t003 by odktp ascending.
    loop at lt_t003 into ls_t003.


      clear:ls_recdt,ls_recdt_denetim.
      move-corresponding ls_t003 to ls_recdt.
      move-corresponding ls_t003 to ls_recdt_denetim.

      if ls_recdt-shkzg eq 'H' and ls_recdt-netwr ne '0.0000'.
        clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '153' binary search.
        ls_recdt-shtxt = ls_t001-textl.
        ls_recdt-shkzx = '-'.
      elseif ls_recdt-shkzg eq 'S' and ls_recdt-netwr ne '0.0000'.
        clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '152' binary search.
        ls_recdt-shtxt = ls_t001-textl.
        ls_recdt-shkzx = ''.
      endif.

*      denetim
      if ls_recdt-shkzg2 eq 'S' and ls_recdt-netwr ne '0.0000'.
        clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '153' binary search.
        ls_recdt-shtxt2 = ls_t001-textl.
        ls_recdt-shkzx2 = '-'.
      elseif ls_recdt-shkzg2 eq 'H' and ls_recdt-netwr ne '0.0000'.
        clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '152' binary search.
        ls_recdt-shtxt2 = ls_t001-textl.
        ls_recdt-shkzx2 = ''.
      endif.

      if e_minfo-mtype eq '07' and ls_recdt_denetim-netwr2 is not initial .


        if ls_recdt_denetim-shkzg2 eq 'S'." and ls_recdt-netwr ne '0.0000'.
          clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '153' binary search.
          ls_recdt_denetim-shtxt2 = ls_t001-textl.
          ls_recdt_denetim-shkzx2 = '-'.
        elseif ls_recdt_denetim-shkzg2 eq 'H'." and ls_recdt-netwr ne '0.0000'.
          clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '152' binary search.
          ls_recdt_denetim-shtxt2 = ls_t001-textl.
          ls_recdt_denetim-shkzx2 = ''.
        endif.

        ls_recdt_denetim-shkzg = ls_recdt_denetim-shkzg2 .
        ls_recdt_denetim-shtxt = ls_recdt_denetim-shtxt2 .

        if ls_recdt_denetim-netwr2 is  not initial.
          clear ls_cost.
*          replace all occurrences of space in ls_recdt_denetim-netwr2  with space.
          condense ls_recdt_denetim-netwr2 no-gaps.
          ls_cost = ls_recdt_denetim-netwr2.
          ls_recdt_denetim-netwr2 = ls_cost.
          clear ls_cost.
        endif.
        netwr ls_recdt_denetim-netwr2 ls_recdt_denetim-netwr2.

        if ls_recdt_denetim-nettr2 is  not initial.
          clear ls_cost.
*          replace all occurrences of space in ls_recdt_denetim-nettr2  with space.
          condense ls_recdt_denetim-nettr2 no-gaps.
          ls_cost = ls_recdt_denetim-nettr2.
          ls_recdt_denetim-nettr2 = ls_cost.
          clear ls_cost.
        endif.

        netwr ls_recdt_denetim-nettr2 ls_recdt_denetim-nettr2.
        if  ( e_minfo-mtype eq '06' or e_minfo-mtype eq '07' ).

          if ls_recdt_denetim-odktp = 'I'.
            ls_recdt_denetim-ctype = '3'.
          endif.
          ls_recdt_denetim-seqtr = ls_recdt_denetim-fseqtr.
          ls_recdt_denetim-seqen = ls_recdt_denetim-fseqen.

        endif.
        concatenate ls_recdt_denetim-shkzx ls_recdt_denetim-nettr2 into ls_recdt_denetim-nettr2 separated by space.
        concatenate ls_recdt_denetim-shkzx ls_recdt_denetim-netwr2 into ls_recdt_denetim-netwr2 separated by space.
        append ls_recdt_denetim to e_recdt4.
      endif.

*      denetim

* para convert ondalık hatası : sarslan :  28062017
      clear ls_cost.
      ls_cost = ls_recdt-netwr.
      ls_recdt-netwr = ls_cost.
      clear ls_cost.
      ls_cost = ls_recdt-nettr.
      ls_recdt-nettr = ls_cost.
      clear ls_cost.
      ls_cost = ls_recdt-valtr.
      ls_recdt-valtr = ls_cost.
      clear ls_cost.

      if ls_recdt-netwr2 is  not initial.
        clear ls_cost.
"        data ls_exref type ref to cx_root.

        try.
*            replace all occurrences of ' ' in ls_recdt-netwr2  with space.
            condense ls_recdt-netwr2 no-gaps .

          catch cx_root .
            return.


        endtry.
        condense ls_recdt-netwr2 no-gaps.
        ls_cost = ls_recdt-netwr2.
        ls_recdt-netwr2 = ls_cost.
        clear ls_cost.
      endif.

      clear:lv_para.
      lv_para = ls_recdt-netwr .
      call function 'ZEM_F001_49'
        exporting
          i_webtr  = lv_para
          i_frmt   = ls_t039-zfrmt
        importing
          e_sonuc_ = ls_recdt-netwr.

      clear:lv_para.
      lv_para = ls_recdt-netwr2 .
      call function 'ZEM_F001_49'
        exporting
          i_webtr  = lv_para
          i_frmt   = ls_t039-zfrmt
        importing
          e_sonuc_ = ls_recdt-netwr2.

      clear:lv_para.
      lv_para = ls_recdt-nettr .
      call function 'ZEM_F001_49'
        exporting
          i_webtr  = lv_para
          i_frmt   = ls_t039-zfrmt
        importing
          e_sonuc_ = ls_recdt-nettr.

      clear:lv_para.
      lv_para = ls_recdt-valtr .
      call function 'ZEM_F001_49'
        exporting
          i_webtr  = lv_para
          i_frmt   = ls_t039-zfrmt
        importing
          e_sonuc_ = ls_recdt-valtr.


**      netwr ls_recdt-netwr ls_recdt-netwr.
*      netwr ls_recdt-netwr2 ls_recdt-netwr2.
*      netwr ls_recdt-nettr ls_recdt-nettr.
*      netwr ls_recdt-valtr ls_recdt-valtr.

      concatenate ls_recdt-shkzx ls_recdt-netwr into ls_recdt-netwr separated by space.
      concatenate ls_recdt-shkzx ls_recdt-valtr into ls_recdt-valtr separated by space.

      if ls_t003-shkzt eq 'H' .
        concatenate ls_recdt-shkzx ls_recdt-nettr into ls_recdt-nettr separated by space.
      endif .

      if  ( e_minfo-mtype eq '06' or e_minfo-mtype eq '07' ).

        if ls_recdt-odktp = 'I'.
          ls_recdt-ctype = '3'.
        endif.
        ls_recdt-seqtr = ls_recdt-fseqtr.
        ls_recdt-seqen = ls_recdt-fseqen.

      endif.
      append ls_recdt to e_recdt.
      if  ( e_minfo-mtype eq '06' or e_minfo-mtype eq '07' ) and ls_recdt-fernam is not initial .
        append ls_recdt to e_recdt3.
      endif.

****    endselect.
    endloop.
  endif.

"  perform user_exit_approve_screen(zem_p000)  .      "#EC PF_TAB_CAT


*****  değerlenmiş bakiye yeniden düzenlenmesi

  data : ls_t032  type  zem_t032,
         lt_tcurr type standard table of tcurr,
         ls_tcurr type tcurr,
         lv_tabix type sy-tabix.
  clear ls_t032.
  select * from zem_t032 into ls_t032 up to 1 rows where tcurr = 'X' and bukrs = i_bukrs and  mtype = e_minfo-mtype.endselect. "#EC CI_ALL_FIELDS_NEEDED



  loop at e_recdt into ls_recdt where odktp is initial. "#EC CI_STDSEQ
    lv_tabix = sy-tabix.

    if ls_recdt-shkzg eq 'H' and ls_recdt-netwr ne '0.0000'.
      clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '153' binary search.
      ls_recdt-shtxt = ls_t001-textl.
      ls_recdt-shkzx = '-'.
    elseif ls_recdt-shkzg eq 'S' and ls_recdt-netwr ne '0.0000'.
      clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '152' binary search.
      ls_recdt-shtxt = ls_t001-textl.
      ls_recdt-shkzx = ''.
    endif.


*      denetim
    if ls_recdt-shkzg2 eq 'S' and ls_recdt-netwr ne '0.0000'.
      clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '153' binary search.
      ls_recdt-shtxt2 = ls_t001-textl.
      ls_recdt-shkzx2 = '-'.
    elseif ls_recdt-shkzg2 eq 'H' and ls_recdt-netwr ne '0.0000'.
      clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '152' binary search.
      ls_recdt-shtxt2 = ls_t001-textl.
      ls_recdt-shkzx2 = ''.
    endif.
*      denetim

****    netwrconvert   ls_recdt-nettr ls_recdt-nettr.
****    netwrconvert   ls_recdt-netwr ls_recdt-netwr.
****    netwrconvert   ls_recdt-netwr2 ls_recdt-netwr2.
**


***    clear:lv_para.
***    lv_para = ls_recdt-nettr .
***    call function 'ZEM_F001_49'
***      exporting
***        i_webtr  = lv_para
***      importing
***        e_sonuc_ = ls_recdt-nettr.
***
***
***
***    clear:lv_para.
***    lv_para = ls_recdt-netwr .
***    call function 'ZEM_F001_49'
***      exporting
***        i_webtr  = lv_para
***      importing
***        e_sonuc_ = ls_recdt-netwr.
***
***
***
***    clear:lv_para.
***    lv_para = ls_recdt-netwr2 .
***    call function 'ZEM_F001_49'
***      exporting
***        i_webtr  = lv_para
***      importing
***        e_sonuc_ = ls_recdt-netwr2.




* para convert ondalık hatası : sarslan :  28062017



    clear:lv_webtr,lv_webtr_txt.
    lv_webtr_txt = ls_recdt-netwr.
    call function 'ZEM_F001_49'
      exporting
        i_webtr_txt = lv_webtr_txt
        i_frmt      = ls_t039-zfrmt
      importing
        e_webtr     = lv_webtr.

    ls_recdt-netwr = lv_webtr.




    clear:lv_webtr,lv_webtr_txt.
    lv_webtr_txt = ls_recdt-nettr.
    call function 'ZEM_F001_49'
      exporting
        i_webtr_txt = lv_webtr_txt
        i_frmt      = ls_t039-zfrmt
      importing
        e_webtr     = lv_webtr.


    ls_recdt-nettr = lv_webtr.


    clear:lv_webtr,lv_webtr_txt.
    lv_webtr_txt = ls_recdt-nettr2.
    call function 'ZEM_F001_49'
      exporting
        i_webtr_txt = lv_webtr_txt
        i_frmt      = ls_t039-zfrmt
      importing
        e_webtr     = lv_webtr.


    ls_recdt-nettr2 = lv_webtr.


    clear:lv_webtr,lv_webtr_txt.
    lv_webtr_txt = ls_recdt-netwr2.
    call function 'ZEM_F001_49'
      exporting
        i_webtr_txt = lv_webtr_txt
        i_frmt      = ls_t039-zfrmt
      importing
        e_webtr     = lv_webtr.


    ls_recdt-netwr2 = lv_webtr.
******    clear ls_cost.
******    ls_cost = ls_recdt-netwr.
******    ls_recdt-netwr = ls_cost.
******    clear ls_cost.
******    ls_cost = ls_recdt-nettr.
******    ls_recdt-nettr = ls_cost.
******    clear ls_cost.


    if ls_t032 is not initial.

      data: lv_chdat(8)   type c,
            lv_houtput(8) type n,      "Hilfsfeld zum Aufbereiten der Jahre>=9000
            lv_datum      like sy-datum.
"            lv_fehler(1)  type c.

      concatenate e_minfo-budat+6(4) e_minfo-budat+3(2) e_minfo-budat+0(2) into lv_datum.

      move lv_datum to lv_chdat.
      lv_houtput = 99999999 - lv_chdat.


      select * from tcurr into table lt_tcurr  where kurst = 'M' and tcurr = i_upb . "#EC CI_ALL_FIELDS_NEEDED " and gdatu = lv_houtput.
      delete lt_tcurr where gdatu ne lv_houtput. "#EC CI_STDSEQ
      sort lt_tcurr by fcurr. "#EC CI_SORTLOOP

      if ls_recdt-waers = i_upb.
        ls_recdt-valtr = ls_recdt-netwr.
      else.
        clear:ls_tcurr.
        read table lt_tcurr into ls_tcurr with key fcurr = ls_recdt-waers binary search.
        if ls_tcurr is not initial.
          ls_recdt-valtr = ls_recdt-netwr * ls_tcurr-ukurs.
        endif.
      endif.

    endif.

    condense ls_recdt-valtr no-gaps.
    if ls_recdt-valtr is initial or ls_recdt-valtr = '0,00' or  ls_recdt-valtr = '-0,00'.
      ls_recdt-valtr = '0.00'.
    endif.


    ls_cost = ls_recdt-netwr.
    if ls_cost < 0 .
      ls_recdt-netwr  = ls_recdt-netwr * - 1.
    endif.

    ls_cost = ls_recdt-nettr.
    if ls_cost < 0 .
      ls_recdt-nettr  = ls_recdt-nettr * - 1.
    endif.

    ls_cost = ls_recdt-valtr.
    ls_recdt-valtr = ls_cost.
    if ls_cost < 0 .
      ls_recdt-valtr  = ls_recdt-valtr * - 1.
    endif.

    ls_cost = ls_recdt-netwr2.
    if ls_cost < 0 .
      ls_recdt-netwr2  = ls_recdt-netwr2 * - 1.
    endif.

    replace all occurrences of '-' in ls_recdt-netwr  with space .
    replace all occurrences of '-' in ls_recdt-nettr  with space .
    replace all occurrences of '-' in ls_recdt-valtr  with space .
    replace all occurrences of '-' in ls_recdt-netwr2 with space .


    clear:lv_para.
    lv_para = ls_recdt-netwr .
    call function 'ZEM_F001_49'
      exporting
        i_webtr  = lv_para
        i_frmt   = ls_t039-zfrmt
      importing
        e_sonuc_ = ls_recdt-netwr.

    clear:lv_para.
    lv_para = ls_recdt-netwr2 .
    call function 'ZEM_F001_49'
      exporting
        i_webtr  = lv_para
        i_frmt   = ls_t039-zfrmt
      importing
        e_sonuc_ = ls_recdt-netwr2.

    clear:lv_para.
    lv_para = ls_recdt-nettr .
    call function 'ZEM_F001_49'
      exporting
        i_webtr  = lv_para
        i_frmt   = ls_t039-zfrmt
      importing
        e_sonuc_ = ls_recdt-nettr.

    clear:lv_para.
    lv_para = ls_recdt-valtr .
    call function 'ZEM_F001_49'
      exporting
        i_webtr  = lv_para
        i_frmt   = ls_t039-zfrmt
      importing
        e_sonuc_ = ls_recdt-valtr.



*
*    netwr ls_recdt-netwr ls_recdt-netwr.
*    netwr ls_recdt-netwr2 ls_recdt-netwr2.
*    netwr ls_recdt-nettr ls_recdt-nettr.
*    netwr ls_recdt-valtr ls_recdt-valtr.

    concatenate ls_recdt-shkzx ls_recdt-netwr into ls_recdt-netwr separated by space.
    concatenate ls_recdt-shkzx ls_recdt-valtr into ls_recdt-valtr separated by space.

****    if ls_t003-shkzt eq 'H' .
    concatenate ls_recdt-shkzx ls_recdt-nettr into ls_recdt-nettr separated by space.
****    endif .

    modify  e_recdt from ls_recdt index lv_tabix.
  endloop.



*****  değerlenmiş bakiye yeniden düzenlenmesi




  if ls_t005-torow is not initial.  "toplam satırı


    data : lt_toplam       type standard table of zem_s019,
           lt_toplam_odk   type standard table of zem_s019,
           lt_toplam_genel type standard table of zem_s019.

    sort e_recdt by odktp ascending.
    lt_general_recdt = e_recdt.
    clear:e_recdt ,e_recdt[].
    loop at lt_general_recdt into ls_recdt where ctype <> '3' or  ( ctype = '3' and  odktp <> '01' and odktp <> '02' ) . "#EC CI_STDSEQ



      clear:lv_webtr,lv_webtr_txt.
      lv_webtr_txt = ls_recdt-nettr.
      call function 'ZEM_F001_49'
        exporting
          i_webtr_txt = lv_webtr_txt
          i_frmt      = ls_t039-zfrmt
        importing
          e_webtr     = lv_webtr.

      lv_sumntbuffer = lv_webtr.

      clear:lv_webtr,lv_webtr_txt.
      lv_webtr_txt = ls_recdt-netwr.
      call function 'ZEM_F001_49'
        exporting
          i_webtr_txt = lv_webtr_txt
          i_frmt      = ls_t039-zfrmt
        importing
          e_webtr     = lv_webtr.

      lv_sumntbuffer = lv_webtr.


*      netwrconvert   ls_recdt-nettr lv_sumntbuffer.
*      netwrconvert   ls_recdt-netwr lv_sumntbuffer_netwr.
*      if ls_t005-totpb = 'X'.


      if ( ls_t005-toodk = 'X' and ls_recdt-odktp is not initial  ) or ls_recdt-odktp is initial. "genel tolam odk dahil
        lv_sumnt_cari = lv_sumnt_cari + lv_sumntbuffer.

        if ls_t005-totpb = 'X'.

          read table lt_toplam into ls_toplam with  key waers = ls_recdt-waers. "#EC CI_STDSEQ
          lv_tabix = sy-tabix.
          if sy-subrc = 0 .

            clear:lv_sum_count.
            netwrconvert   ls_toplam-netwr lv_sum.
            lv_sum_count =  lv_sum  + lv_sumntbuffer_netwr .

            if lv_sum_count < 0 .
              lv_shkzx = '-'.
              lv_sum_count = lv_sum_count * -1.
            else.
              lv_shkzx = ''.
            endif.

            ls_toplam-netwr       = lv_sum_count .
            clear:lv_sum_count.

****            netwrconvert   ls_toplam-nettr lv_sum.



            clear:lv_webtr,lv_webtr_txt.
            lv_webtr_txt = ls_recdt-nettr.
            call function 'ZEM_F001_49'
              exporting
                i_webtr_txt = lv_webtr_txt
                i_frmt      = ls_t039-zfrmt
              importing
                e_webtr     = lv_webtr.

            lv_sum = lv_webtr.


            lv_sum_count      = lv_sum  + lv_sumntbuffer .

            if lv_shkzx = '-' .
              lv_sum_count = lv_sum_count * -1.

            endif.

            ls_toplam-nettr = lv_sum_count.
***
***            netwr ls_toplam-nettr ls_toplam-nettr.
***            netwr ls_toplam-netwr ls_toplam-netwr.

            clear:lv_para.
            lv_para = ls_toplam-nettr .
            call function 'ZEM_F001_49'
              exporting
                i_webtr  = lv_para
                i_frmt   = ls_t039-zfrmt
              importing
                e_sonuc_ = ls_toplam-nettr.

            clear:lv_para.
            lv_para = ls_toplam-netwr .
            call function 'ZEM_F001_49'
              exporting
                i_webtr  = lv_para
                i_frmt   = ls_t039-zfrmt
              importing
                e_sonuc_ = ls_toplam-netwr.


            concatenate lv_shkzx ls_toplam-nettr into ls_toplam-nettr separated by space.
            concatenate lv_shkzx ls_toplam-netwr into ls_toplam-netwr separated by space.

            modify lt_toplam from  ls_toplam index lv_tabix.


          else.
            append ls_recdt to lt_toplam  .

          endif.
        endif.
      endif.
      if ls_t005-todkt = 'X' and ls_recdt-odktp  is not initial.
        lv_sumnt_odk = lv_sumnt_odk + lv_sumntbuffer. "odk toplam istenirse

        if ls_t005-totpb = 'X'.
          read table lt_toplam_odk into ls_toplam_odk with  key waers = ls_recdt-waers. "#EC CI_STDSEQ
          lv_tabix = sy-tabix.
          if sy-subrc = 0 .

            clear:lv_sum_count.
            netwrconvert   ls_toplam_odk-netwr lv_sum.
            lv_sum_count =  lv_sum  + lv_sumntbuffer_netwr .

            if lv_sum_count < 0 .
              lv_shkzx = '-'.
              lv_sum_count = lv_sum_count * -1.
            else.
              lv_shkzx = ''.
            endif.

            ls_toplam_odk-netwr       = lv_sum_count .
            clear:lv_sum_count.

            netwrconvert   ls_toplam_odk-nettr lv_sum.
            lv_sum_count      = lv_sum  + lv_sumntbuffer .

            if lv_shkzx = '-' .
              lv_sum_count = lv_sum_count * -1.

            endif.

            ls_toplam_odk-nettr = lv_sum_count.

***            netwr ls_toplam_odk-nettr ls_toplam_odk-nettr.
***            netwr ls_toplam_odk-netwr ls_toplam_odk-netwr.
***

            clear:lv_para.
            lv_para = ls_toplam_odk-nettr .
            call function 'ZEM_F001_49'
              exporting
                i_webtr  = lv_para
                i_frmt   = ls_t039-zfrmt
              importing
                e_sonuc_ = ls_toplam_odk-nettr.

            clear:lv_para.
            lv_para = ls_toplam_odk-netwr .
            call function 'ZEM_F001_49'
              exporting
                i_webtr  = lv_para
                i_frmt   = ls_t039-zfrmt
              importing
                e_sonuc_ = ls_toplam_odk-netwr.





            concatenate lv_shkzx ls_toplam_odk-nettr into ls_toplam_odk-nettr separated by space.
            concatenate lv_shkzx ls_toplam_odk-netwr into ls_toplam_odk-netwr separated by space.


            modify lt_toplam_odk from  ls_toplam_odk index lv_tabix.
          else.
            append ls_recdt to lt_toplam_odk  .



          endif.
        endif.
      endif.


      if ls_t005-gento = 'X'.
        lv_sumnt_general = lv_sumnt_general + lv_sumntbuffer.


***        if ls_t005-totpb = 'X'.
***          read table lt_toplam_genel into ls_toplam_genel with  key waers = ls_recdt-waers.
***          lv_tabix = sy-tabix.
***          if sy-subrc = 0 .
***
***            clear:lv_sum_count.
***            netwrconvert   ls_toplam_genel-netwr lv_sum.
***            lv_sum_count =  lv_sum  + lv_sumntbuffer_netwr .
***
***            if lv_sum_count < 0 .
***              lv_shkzx = '-'.
***              lv_sum_count = lv_sum_count * -1.
***            else.
***              lv_shkzx = ''.
***            endif.
***
***            ls_toplam_genel-netwr       = lv_sum_count .
***            clear:lv_sum_count.
***
***            netwrconvert   ls_toplam_genel-nettr lv_sum.
***            lv_sum_count      = lv_sum  + lv_sumntbuffer .
***
***            if lv_shkzx = '-' .
***              lv_sum_count = lv_sum_count * -1.
***
***            endif.
***
***            ls_toplam_genel-nettr = lv_sum_count.
***
***            netwr ls_toplam_genel-nettr ls_toplam_genel-nettr.
***            netwr ls_toplam_genel-netwr ls_toplam_genel-netwr.
***
***            concatenate lv_shkzx ls_toplam_genel-nettr into ls_toplam_genel-nettr separated by space.
***            concatenate lv_shkzx ls_toplam_genel-netwr into ls_toplam_genel-netwr separated by space.
***
***
***            modify lt_toplam_genel from  ls_toplam_genel index lv_tabix.
***          else.
***            append ls_recdt to lt_toplam_genel  .
***          endif.
***
***
***        endif.

      endif.


    endloop.


*normal toplam


    loop at lt_toplam into ls_toplam .
      lv_tabix = sy-tabix.


      clear:lv_webtr,lv_webtr_txt.
      lv_webtr_txt = ls_toplam-netwr.
      call function 'ZEM_F001_49'
        exporting
          i_webtr_txt = lv_webtr_txt
          i_frmt      = ls_t039-zfrmt
        importing
          e_webtr     = lv_webtr.

      lv_sum_netwr = lv_webtr.



      clear:lv_webtr,lv_webtr_txt.
      lv_webtr_txt = ls_toplam-nettr.
      call function 'ZEM_F001_49'
        exporting
          i_webtr_txt = lv_webtr_txt
          i_frmt      = ls_t039-zfrmt
        importing
          e_webtr     = lv_webtr.

      lv_sum_nettr = lv_webtr.

****      call function 'HRCM_STRING_TO_AMOUNT_CONVERT'
****        exporting
****          string              = ls_toplam-netwr
****          decimal_separator   = ','
****          thousands_separator = '.'
****          waers               = i_upb
****        importing
****          betrg               = lv_sum_netwr.
****
****      call function 'HRCM_STRING_TO_AMOUNT_CONVERT'
****        exporting
****          string              = ls_toplam-nettr
****          decimal_separator   = ','
****          thousands_separator = '.'
****          waers               = i_upb
****        importing
****          betrg               = lv_sum_nettr.


      if lv_sum_netwr < 0 .
        lv_shkzx = '-'.
        lv_sum_netwr = lv_sum_netwr * -1.
        lv_sum_nettr = lv_sum_nettr * -1.
      else.
        lv_shkzx = ''.
      endif.


      ls_toplam-nettr = lv_sum_nettr.
      ls_toplam-netwr = lv_sum_netwr.





      clear:lv_para.
      lv_para = ls_toplam-netwr .
      call function 'ZEM_F001_49'
        exporting
          i_webtr  = lv_para
          i_frmt   = ls_t039-zfrmt
        importing
          e_sonuc_ = ls_toplam-netwr.


      clear:lv_para.
      lv_para = ls_toplam-nettr .
      call function 'ZEM_F001_49'
        exporting
          i_webtr  = lv_para
          i_frmt   = ls_t039-zfrmt
        importing
          e_sonuc_ = ls_toplam-nettr.




***      netwr ls_toplam-nettr ls_toplam-nettr.
***      netwr ls_toplam-netwr ls_toplam-netwr.

      concatenate lv_shkzx ls_toplam-nettr into ls_toplam-nettr separated by space.
      concatenate lv_shkzx ls_toplam-netwr into ls_toplam-netwr separated by space.

      modify lt_toplam from ls_toplam  index lv_tabix.
    endloop.

    if lt_toplam is initial.

      clear:ls_toplam.
      if lv_sumnt_cari < 0 ."DİP SATIR
        lv_shkzx = '-'.
        lv_sumnt_cari = lv_sumnt_cari * -1.
      else.
        lv_shkzx = ''.
      endif.
      ls_toplam-nettr = lv_sumnt_cari.



      clear:lv_para.
      lv_para = ls_toplam-nettr .
      call function 'ZEM_F001_49'
        exporting
          i_webtr  = lv_para
          i_frmt   = ls_t039-zfrmt
        importing
          e_sonuc_ = ls_toplam-nettr.


*****      netwr ls_toplam-nettr ls_toplam-nettr.


      concatenate lv_shkzx ls_toplam-nettr into ls_toplam-nettr separated by space.
      append ls_toplam to lt_toplam  .

    else.

      loop at lt_toplam into ls_toplam where waers ne i_upb. "#EC CI_STDSEQ


        clear:ls_toplam.
        if lv_sumnt_cari < 0 ."DİP SATIR
          lv_shkzx = '-'.
          lv_sumnt_cari = lv_sumnt_cari * -1.
        else.
          lv_shkzx = ''.
        endif.

        ls_toplam-nettr = lv_sumnt_cari.


****        netwr ls_toplam-nettr ls_toplam-nettr.

        clear:lv_para.
        lv_para = ls_toplam-nettr .
        call function 'ZEM_F001_49'
          exporting
            i_webtr  = lv_para
            i_frmt   = ls_t039-zfrmt
          importing
            e_sonuc_ = ls_toplam-nettr.

        concatenate lv_shkzx ls_toplam-nettr into ls_toplam-nettr separated by space.
        append ls_toplam to lt_toplam  .
        exit.


      endloop.
    endif.
*normal toplam

*odk
*odk toplam
    if ls_t005-todkt = 'X'.
      loop at lt_toplam_odk into ls_toplam_odk.
        lv_tabix = sy-tabix.




        clear:lv_webtr,lv_webtr_txt.
        lv_webtr_txt = ls_toplam_odk-netwr.
        call function 'ZEM_F001_49'
          exporting
            i_webtr_txt = lv_webtr_txt
            i_frmt      = ls_t039-zfrmt
          importing
            e_webtr     = lv_webtr.

        lv_sum_netwr = lv_webtr.


        clear:lv_webtr,lv_webtr_txt.
        lv_webtr_txt = ls_toplam_odk-nettr.
        call function 'ZEM_F001_49'
          exporting
            i_webtr_txt = lv_webtr_txt
            i_frmt      = ls_t039-zfrmt
          importing
            e_webtr     = lv_webtr.

        lv_sum_nettr = lv_webtr.

****        call function 'HRCM_STRING_TO_AMOUNT_CONVERT'
****          exporting
****            string              = ls_toplam_odk-netwr
****            decimal_separator   = ','
****            thousands_separator = '.'
****            waers               = i_upb
****          importing
****            betrg               = lv_sum_netwr.






****        call function 'HRCM_STRING_TO_AMOUNT_CONVERT'
****          exporting
****            string              = ls_toplam_odk-nettr
****            decimal_separator   = ','
****            thousands_separator = '.'
****            waers               = i_upb
****          importing
****            betrg               = lv_sum_nettr.



        if lv_sum_netwr < 0 .
          lv_shkzx = '-'.
          lv_sum_netwr = lv_sum_netwr * -1.
          lv_sum_nettr = lv_sum_nettr * -1.
        else.
          lv_shkzx = ''.
        endif.


        ls_toplam_odk-nettr = lv_sum_nettr.
        ls_toplam_odk-netwr = lv_sum_netwr.



        clear:lv_para.
        lv_para = ls_toplam_odk-nettr .
        call function 'ZEM_F001_49'
          exporting
            i_webtr  = lv_para
            i_frmt   = ls_t039-zfrmt
          importing
            e_sonuc_ = ls_toplam_odk-nettr.


        clear:lv_para.
        lv_para = ls_toplam_odk-netwr .
        call function 'ZEM_F001_49'
          exporting
            i_webtr  = lv_para
            i_frmt   = ls_t039-zfrmt
          importing
            e_sonuc_ = ls_toplam_odk-netwr.


*****        netwr ls_toplam_odk-nettr ls_toplam_odk-nettr.
*****        netwr ls_toplam_odk-netwr ls_toplam_odk-netwr.

        concatenate lv_shkzx ls_toplam_odk-nettr into ls_toplam_odk-nettr separated by space.
        concatenate lv_shkzx ls_toplam_odk-netwr into ls_toplam_odk-netwr separated by space.
        modify lt_toplam_odk from ls_toplam_odk  index lv_tabix.


      endloop.
      clear:ls_toplam_odk.

      if lt_toplam_odk is initial.

        clear:ls_toplam_odk.
        if lv_sumnt_odk < 0 .
          lv_shkzx = '-'.
          lv_sumnt_odk = lv_sumnt_odk * -1.
        else.
          lv_shkzx = ''.
        endif.
        ls_toplam_odk-nettr = lv_sumnt_odk.




****        netwr ls_toplam_odk-nettr ls_toplam_odk-nettr.

        clear:lv_para.
        lv_para = ls_toplam_odk-nettr .
        call function 'ZEM_F001_49'
          exporting
            i_webtr  = lv_para
            i_frmt   = ls_t039-zfrmt
          importing
            e_sonuc_ = ls_toplam_odk-nettr.




        concatenate lv_shkzx ls_toplam_odk-nettr into ls_toplam_odk-nettr separated by space.
        append ls_toplam_odk to lt_toplam_odk  .


      else.
        loop at lt_toplam_odk into ls_toplam_odk where waers ne i_upb. "#EC CI_STDSEQ

          clear:ls_toplam_odk.
          if lv_sumnt_odk < 0 .
            lv_shkzx = '-'.
            lv_sumnt_odk = lv_sumnt_odk * -1.
          else.
            lv_shkzx = ''.
          endif.
          ls_toplam_odk-nettr = lv_sumnt_odk.
***          netwr ls_toplam_odk-nettr ls_toplam_odk-nettr.

          clear:lv_para.
          lv_para = ls_toplam_odk-nettr .
          call function 'ZEM_F001_49'
            exporting
              i_webtr  = lv_para
              i_frmt   = ls_t039-zfrmt
            importing
              e_sonuc_ = ls_toplam_odk-nettr.



          concatenate lv_shkzx ls_toplam_odk-nettr into ls_toplam_odk-nettr separated by space.
          append ls_toplam_odk to lt_toplam_odk  .

          exit.
        endloop.

      endif.

    endif.


*    genel toplam
    if ls_t005-gento = 'X'.

      loop at lt_toplam_genel into ls_toplam_genel.
        lv_tabix = sy-tabix.




        clear:lv_webtr,lv_webtr_txt.
        lv_webtr_txt = ls_toplam_genel-netwr.
        call function 'ZEM_F001_49'
          exporting
            i_webtr_txt = lv_webtr_txt
            i_frmt      = ls_t039-zfrmt
          importing
            e_webtr     = lv_webtr.

        lv_sum_netwr = lv_webtr.


        clear:lv_webtr,lv_webtr_txt.
        lv_webtr_txt = ls_toplam_genel-nettr.
        call function 'ZEM_F001_49'
          exporting
            i_webtr_txt = lv_webtr_txt
            i_frmt      = ls_t039-zfrmt
          importing
            e_webtr     = lv_webtr.

        lv_sum_nettr = lv_webtr.




***        call function 'HRCM_STRING_TO_AMOUNT_CONVERT'
***          exporting
***            string              = ls_toplam_genel-netwr
***            decimal_separator   = ','
***            thousands_separator = '.'
***            waers               = i_upb
***          importing
***            betrg               = lv_sum_netwr.
***
***        call function 'HRCM_STRING_TO_AMOUNT_CONVERT'
***          exporting
***            string              = ls_toplam_genel-nettr
***            decimal_separator   = ','
***            thousands_separator = '.'
***            waers               = i_upb
***          importing
***            betrg               = lv_sum_nettr.


        if lv_sum_netwr < 0 .
          lv_shkzx = '-'.
          lv_sum_netwr = lv_sum_netwr * -1.
          lv_sum_nettr = lv_sum_nettr * -1.
        else.
          lv_shkzx = ''.
        endif.



        ls_toplam_genel-nettr = lv_sum_nettr.
        ls_toplam_genel-netwr = lv_sum_netwr.

***
***        netwr ls_toplam_genel-nettr ls_toplam_genel-nettr.
***        netwr ls_toplam_genel-netwr ls_toplam_genel-netwr.



        clear:lv_para.
        lv_para = ls_toplam_genel-nettr .
        call function 'ZEM_F001_49'
          exporting
            i_webtr  = lv_para
            i_frmt   = ls_t039-zfrmt
          importing
            e_sonuc_ = ls_toplam_genel-nettr.


        clear:lv_para.
        lv_para = ls_toplam_genel-netwr .
        call function 'ZEM_F001_49'
          exporting
            i_webtr  = lv_para
            i_frmt   = ls_t039-zfrmt
          importing
            e_sonuc_ = ls_toplam_genel-netwr.




        concatenate lv_shkzx ls_toplam_genel-nettr into ls_toplam_genel-nettr separated by space.
        concatenate lv_shkzx ls_toplam_genel-netwr into ls_toplam_genel-netwr separated by space.
        modify lt_toplam_genel from ls_toplam_genel  index lv_tabix.

      endloop.

      if lt_toplam_genel is initial.

        clear:ls_toplam_genel.
        if lv_sumnt_general < 0 .
          lv_shkzx = '-'.
          lv_sumnt_general = lv_sumnt_general * -1.
        else.
          lv_shkzx = ''.
        endif.
        ls_toplam_genel-nettr = lv_sumnt_general.
*****        netwr ls_toplam_genel-nettr ls_toplam_genel-nettr.

        clear:lv_para.
        lv_para = ls_toplam_genel-nettr .
        call function 'ZEM_F001_49'
          exporting
            i_webtr  = lv_para
            i_frmt   = ls_t039-zfrmt
          importing
            e_sonuc_ = ls_toplam_genel-nettr.


        concatenate lv_shkzx ls_toplam_genel-nettr into ls_toplam_genel-nettr separated by space.
        append ls_toplam_genel to lt_toplam_genel  .


      else.


        loop at lt_toplam_genel into ls_toplam_genel where waers ne i_upb. "#EC CI_STDSEQ
          clear:ls_toplam_genel.
          if lv_sumnt_general < 0 .
            lv_shkzx = '-'.
            lv_sumnt_general = lv_sumnt_general * -1.
          else.
            lv_shkzx = ''.
          endif.
          ls_toplam_genel-nettr = lv_sumnt_general.
***          netwr ls_toplam_genel-nettr ls_toplam_genel-nettr.

          clear:lv_para.
          lv_para = ls_toplam_genel-nettr .
          call function 'ZEM_F001_49'
            exporting
              i_webtr  = lv_para
              i_frmt   = ls_t039-zfrmt
            importing
              e_sonuc_ = ls_toplam_genel-nettr.


          concatenate lv_shkzx ls_toplam_genel-nettr into ls_toplam_genel-nettr separated by space.
          append ls_toplam_genel to lt_toplam_genel  .

          exit.
        endloop.

      endif.
    endif.

    data: lv_recdt_count type i.
    describe table lt_general_recdt lines lv_recdt_count.

    loop at lt_general_recdt into ls_recdt where ctype <> '3' or  ( ctype = '3' and  odktp <> '01' and odktp <> '02' ) . "#EC CI_STDSEQ
      ls_recdt-waers2 = ls_recdt-waers.
      lv_tabix = sy-tabix.

      if ls_t005-toodk is not initial. "odk dahilmi

        append ls_recdt to e_recdt.
        if  lv_tabix = lv_recdt_count.

          loop at lt_toplam into ls_toplam.

            if ls_toplam-shkzg eq 'H' and ls_toplam-netwr ne '0.0000'.
              clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '153' binary search.
              ls_toplam-shtxt = ls_t001-textl.
              ls_toplam-shkzx = '-'.
            elseif ls_toplam-shkzg eq 'S' and ls_toplam-netwr ne '0.0000'.
              clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '152' binary search.
              ls_toplam-shtxt = ls_t001-textl.
              ls_toplam-shkzx = ''.
            endif.

            read table lt_t001  into ls_t001 with key seqnr = '318'  spras = 'T' binary search.
            ls_toplam-seqtr = ls_t001-textl.
            read table lt_t001  into ls_t001 with key seqnr = '318'  spras = 'E' binary search.
            ls_toplam-seqen =  ls_t001-textl.
            ls_toplam-shtxt =  ls_recdt-shtxt.
            ls_toplam-shkzx =  ls_recdt-shkzx.

            append ls_toplam to e_recdt.
          endloop.
          exit.
        endif..
      else.

        if lt_toplam is not initial .." cari toplam Toplam satırını atıyorum

          if lv_tabix = lv_recdt_count . "son satıra
            if ls_recdt-odktp is not initial.
              loop at lt_toplam into ls_toplam.

                if ls_toplam-shkzg eq 'H' and ls_toplam-netwr ne '0.0000'.
                  clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '153' binary search.
                  ls_toplam-shtxt = ls_t001-textl.
                  ls_toplam-shkzx = '-'.
                elseif ls_toplam-shkzg eq 'S' and ls_toplam-netwr ne '0.0000'.
                  clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '152' binary search.
                  ls_toplam-shtxt = ls_t001-textl.
                  ls_toplam-shkzx = ''.
                endif.
                read table lt_t001  into ls_t001 with key seqnr = '318'  spras = 'T' binary search.
                ls_toplam-seqtr = ls_t001-textl.
                read table lt_t001  into ls_t001 with key seqnr = '318'  spras = 'E' binary search.
                ls_toplam-seqen =  ls_t001-textl.
                ls_toplam-shtxt =  ls_recdt-shtxt.
                ls_toplam-shkzx =  ls_recdt-shkzx.
                append ls_toplam to e_recdt.


              endloop.

              append ls_recdt to e_recdt.

            else.
              append ls_recdt to e_recdt.

              loop at lt_toplam into ls_toplam.

                if ls_toplam-shkzg eq 'H' and ls_toplam-netwr ne '0.0000'.
                  clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '153' binary search.
                  ls_toplam-shtxt = ls_t001-textl.
                  ls_toplam-shkzx = '-'.
                elseif ls_toplam-shkzg eq 'S' and ls_toplam-netwr ne '0.0000'.
                  clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '152' binary search.
                  ls_toplam-shtxt = ls_t001-textl.
                  ls_toplam-shkzx = ''.
                endif.
                read table lt_t001  into ls_t001 with key seqnr = '318'  spras = 'T' binary search.
                ls_toplam-seqtr = ls_t001-textl.
                read table lt_t001  into ls_t001 with key seqnr = '318'  spras = 'E' binary search.
                ls_toplam-seqen =  ls_t001-textl.
                ls_toplam-shtxt =  ls_recdt-shtxt.
                ls_toplam-shkzx =  ls_recdt-shkzx.
                append ls_toplam to e_recdt.

              endloop.

            endif.

          elseif ls_t005-todkt  is  initial and ls_recdt-odktp is not initial .

            loop at lt_toplam into ls_toplam.

              if ls_toplam-shkzg eq 'H' and ls_toplam-netwr ne '0.0000'.
                clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '153' binary search.
                ls_toplam-shtxt = ls_t001-textl.
                ls_toplam-shkzx = '-'.
              elseif ls_toplam-shkzg eq 'S' and ls_toplam-netwr ne '0.0000'.
                clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '152' binary search.
                ls_toplam-shtxt = ls_t001-textl.
                ls_toplam-shkzx = ''.
              endif.
              read table lt_t001  into ls_t001 with key seqnr = '318'  spras = 'T' binary search.
              ls_toplam-seqtr = ls_t001-textl.
              read table lt_t001  into ls_t001 with key seqnr = '318'  spras = 'E' binary search.
              ls_toplam-seqen =  ls_t001-textl.
              ls_toplam-shtxt =  ls_recdt-shtxt.
              ls_toplam-shkzx =  ls_recdt-shkzx.
              append ls_toplam to e_recdt.

            endloop.

            clear :  lt_toplam.


          elseif ls_recdt-odktp is not initial and ls_toplam_odk is initial or ls_recdt-odktp is initial . "odk satırı olup odk toplamı olmayan
            append ls_recdt to e_recdt.
          elseif  ls_recdt-odktp is not initial and ls_toplam_odk is not initial. "odk satırı olup odk toplamı olmayan

            loop at lt_toplam into ls_toplam.

              if ls_toplam-shkzg eq 'H' and ls_toplam-netwr ne '0.0000'.
                clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '153' binary search.
                ls_toplam-shtxt = ls_t001-textl.
                ls_toplam-shkzx = '-'.
              elseif ls_toplam-shkzg eq 'S' and ls_toplam-netwr ne '0.0000'.
                clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '152' binary search.
                ls_toplam-shtxt = ls_t001-textl.
                ls_toplam-shkzx = ''.
              endif.
              read table lt_t001  into ls_t001 with key seqnr = '318'  spras = 'T' binary search.
              ls_toplam-seqtr = ls_t001-textl.
              read table lt_t001  into ls_t001 with key seqnr = '318'  spras = 'E' binary search.
              ls_toplam-seqen =  ls_t001-textl.
              ls_toplam-shtxt =  ls_recdt-shtxt.
              ls_toplam-shkzx =  ls_recdt-shkzx.
              append ls_toplam to e_recdt.

            endloop.

            clear :  lt_toplam.

          endif.

        endif.

        if lt_toplam is initial and lt_toplam_odk is initial  .
          append ls_recdt to e_recdt.
        endif.

        if lt_toplam_odk is not initial and lt_toplam is initial.." odk toplam Toplam satırını atıyorum
          append ls_recdt to e_recdt.
          if lv_tabix = lv_recdt_count .

            loop at lt_toplam_odk into ls_toplam_odk.

              if ls_toplam_odk-shkzg eq 'H' and ls_toplam_odk-netwr ne '0.0000'.
                clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '318' binary search.
                ls_toplam_odk-shtxt = ls_t001-textl.
                ls_toplam_odk-shkzx = '-'.
              elseif ls_toplam_odk-shkzg eq 'S' and ls_toplam_odk-netwr ne '0.0000'.
                clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '152' binary search.
                ls_toplam_odk-shtxt = ls_t001-textl.
                ls_toplam_odk-shkzx = ''.
              endif.
              read table lt_t001  into ls_t001 with key seqnr = '318'  spras = 'T' binary search.
              ls_toplam_odk-seqtr = ls_t001-textl.
              read table lt_t001  into ls_t001 with key seqnr = '318'  spras = 'E' binary search.
              ls_toplam_odk-seqen =  ls_t001-textl.
              ls_toplam_odk-shtxt =  ls_recdt-shtxt.
              ls_toplam_odk-shkzx =  ls_recdt-shkzx.
              append ls_toplam_odk to e_recdt.

            endloop.

          endif.

        endif.

      endif.

    endloop.


    if ls_toplam_genel is not initial.

      loop at lt_toplam_genel into ls_toplam_genel.

        if ls_toplam_genel-shkzg eq 'H' and ls_toplam_genel-netwr ne '0.0000'.
          clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '318' binary search.
          ls_toplam_genel-shtxt = ls_t001-textl.
          ls_toplam_genel-shkzx = '-'.
        elseif ls_toplam_genel-shkzg eq 'S' and ls_toplam_genel-netwr ne '0.0000'.
          clear: ls_t001.read table lt_t001 into ls_t001 with key seqnr = '152' binary search.
          ls_toplam_genel-shtxt = ls_t001-textl.
          ls_toplam_genel-shkzx = ''.
        endif.
        read table lt_t001  into ls_t001 with key seqnr = '319'  spras = 'T' binary search.
        ls_toplam_genel-seqtr = ls_t001-textl.
        read table lt_t001  into ls_t001 with key seqnr = '319'  spras = 'E' binary search.
        ls_toplam_genel-seqen =  ls_t001-textl.
        ls_toplam_genel-shtxt =  ls_recdt-shtxt.
        ls_toplam_genel-shkzx =  ls_recdt-shkzx.
        append ls_toplam_genel to e_recdt.

      endloop.

    endif.

  endif.

endfunction.
