define sifirbakiyekontrol .

  clear:lt_t003 ,&4 .

  select * from zem_t003 into corresponding fields of table lt_t003 "#EC CI_ALL_FIELDS_NEEDED
        where formn = ( select  max( formn ) from zem_t003 where bukrs  = &1    and
                                                                 mtype  = &2    and
                                                                 accno  = &3  ) and
              seqno = ( select  max( seqno ) from zem_t003
                          where  formn = ( select  max( formn ) from zem_t003 where bukrs  = &1 and
                                                                                    mtype  = &2 and
                                                                                    accno  = &3     )
                      ).


  loop at lt_t003 TRANSPORTING NO FIELDS where netwr ne '0.00'.
    &4 = 'X'.
    exit.
  endloop.

end-of-definition .



function zem_f001_24.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_BUKRS) TYPE  BUKRS
*"     REFERENCE(I_LIFNR) TYPE  ZEM_TT001
*"     REFERENCE(I_UMSKZ) TYPE  ZEM_TT016
*"     VALUE(I_BLART) TYPE  ZEM_TT027 OPTIONAL
*"     REFERENCE(I_KDATE) LIKE  BAPI3008-KEY_DATE
*"     REFERENCE(I_KDAT1) LIKE  BAPI3008-FROM_DATE
*"     REFERENCE(I_KDAT2) LIKE  BAPI3008-TO_DATE
*"     REFERENCE(I_MSTAT) TYPE  ZEM_DE_006
*"     REFERENCE(I_ALLDOC) TYPE  XFELD
*"     REFERENCE(I_DETAIL) TYPE  XFELD
*"     REFERENCE(I_SPRAS) TYPE  LANGU
*"     VALUE(I_UMSCS) TYPE  XFELD OPTIONAL
*"     VALUE(I_BLRCS) TYPE  XFELD OPTIONAL
*"     REFERENCE(I_ITMCS) TYPE  XFELD
*"     VALUE(I_SITMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_OITMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_MUSITEMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_MSTATUS) TYPE  CHAR2 OPTIONAL
*"     VALUE(I_GSBER) TYPE  GSBER OPTIONAL
*"     VALUE(I_NETBK) TYPE  ZEM_T005-NETBK OPTIONAL
*"     VALUE(T_FIELDS) TYPE  TIHTTPNVP OPTIONAL
*"     VALUE(I_DENETIM) TYPE  CHAR1 OPTIONAL
*"     VALUE(I_BPIDVKN) TYPE  ZEM_TT012 OPTIONAL
*"     VALUE(I_BPID) TYPE  CHAR1 OPTIONAL
*"     VALUE(I_SECTOR) TYPE  STRING OPTIONAL
*"  EXPORTING
*"     REFERENCE(T_ITEMS) TYPE  ZEM_TT020
*"     VALUE(E_WARNING) TYPE  CHAR1
*"  TABLES
*"      T_KDACC TYPE  ZEM_TT017
*"      T_TOPLAM TYPE  ZEM_TT032 OPTIONAL
*"----------------------------------------------------------------------

  types :begin of ty_temp_lfa1 ,
           lifnr    type lifnr,
           stcd2    type c length 11,
           stcd3    type c length 18,
           a1_sperr type c length 1,
           a1_loevm type c length 1,
           b1_sperr type c length 1,
           b1_loevm type c length 1,
         end of ty_temp_lfa1.

  data : lt_temp_lfa1    type standard table of ty_temp_lfa1,
         ls_temp_lfa1    type ty_temp_lfa1,
         lt_accno        type standard table of ty_temp_lfa1,
         ls_accno        type ty_temp_lfa1,
         lv_upb_typ      type waers,
         lv_addyear      type c,
         lt_split        type table of string,
         ls_split        type string,
         lv_lifnr        type lifnr,
         lv_kunnr        type kunnr,
"         lv_umskz        type umskz,
         ls_items        type bapi3008_2,
         lv_litems        type bapi3008_2,
         lty_litems        type table of bapi3008_2,
         lt_items        type table of bapi3008_2,
         lt_items_end    type table of bapi3008_2,
         lt_items2       type table of bapi3008_2,
        " ls_return        like bapireturn,
       "  lt_return       like table of ls_return,
         ls_lifnr        type zem_s001,
         ls_umskz        type zem_s016,
         lv_lhigh        type i,
         lv_llow         type i,
         lv_count        type i,
         lv_stcd2        type c length 11,
         ls_acc          type zem_s017,
         lt_acc2         type standard table of zem_s017,

"         lt_acc          type zem_tt017,
         lv_seqno        type seqno,
         lv_umscn        type i,
  "       lv_cnums        type i,
*         lv_loop         type xfeld,
         lv_budat(10)    type c,
         lv_kdate(8)     type c,
         lv_ocount       type i,
         lv_tcount       type i,
         ls_fields       type ihttpnvp,
         lv_addparam     type c,
         lv_clvkn        type char1,
         lv_loevm        type c,
         lv_sperr        type c,
         lv_cariborc     type c,
         lv_addzero      type c,
         lv_addzero_proc type c,
         lv_mtype        type zem_de_002,
         lv_addmounth(2) type c,
         lv_addmove      type c,
         lv_addmax       type zem_t003-netwr,
         lv_addmin       type zem_t003-netwr,
         lt_t003         type standard table of zem_t003,
         "ls_t003         type zem_t003,
         lt_lifnr        like i_lifnr,
        " ls_t005         type zem_t005,
         lv_xfeld        type xfeld,
         llty_litems       type table of bapi3007_2 ,
         llsy_items           type bapi3007_2,
         "llv_litems       type bapi3007_2,
         lt_t015_bpid    type standard table of zem_t015,
         ls_t015_bpid    type zem_t015,
         lt_t018         type table of  zem_t018 ,
         ls_t018         type   zem_t018 .


  data : begin of ly_lifnr occurs 0         ,
           stcd2 type c length 11,
           accno type lifnr,
           name1 type text100,
           land1 like land1,
         end   of ly_lifnr                  .

  data : begin of ls_ty_lifnr                  ,
           stcd2 type c length 11,
           accno type lifnr,
           name1 type text100,
           land1 like land1,
         end   of ls_ty_lifnr                  .

  types : begin of tt_lifnr_Sel      ,
           stcd2 type c length 11,
           lifnr type lifnr,
           name1 type text100,
           land1 like land1,
         end   of tt_lifnr_Sel               .
*


         data: lt_lifnrbuf type TABLE OF tt_lifnr_Sel,
               ls_lifnrbuf type tt_lifnr_Sel.
*  data : begin of lt_umskz occurs 0         ,
*           umskz type umskz,
*         end of lt_umskz                    .

*  data : begin of lt_t074u occurs 0         ,
*           umskz type umskz,
*         end of lt_t074u                    .

  ranges: lr_brsch for brsch.

*  select single * into ls_t005 from zem_t005 where bukrs = i_bukrs. "#EC CI_ALL_FIELDS_NEEDED
*  select waers from t001 into lv_upb_typ up to 1 rows where bukrs = i_bukrs.
*  endselect.

  if lv_upb_typ is initial. lv_upb_typ = 'TRY'. endif.


  split i_sector  at ','  into table lt_split.
  describe table lt_split lines lv_count.

  data lt_t058 type table of zem_t058  .

  data ls_t058 type zem_t058  .

  data llty_litems2 type table of bapi3008_2 .

  select MANDT
BUKRS
OBUKR
RFCDEST
      from zem_t058 into table lt_t058
    where bukrs eq i_bukrs .

  ranges lr_umskz for umskz.

  sort t_fields by name.

  read table t_fields into ls_fields with key name = 'addchose' binary search.

  if ls_fields-value is not initial.
    lv_addparam = ls_fields-value .

    clear:ls_fields. read table t_fields into ls_fields with key name = 'addmove'    binary search. lv_addmove   = ls_fields-value.
    clear:ls_fields. read table t_fields into ls_fields with key name = 'addmounths' binary search. lv_addmounth = ls_fields-value.
    clear:ls_fields. read table t_fields into ls_fields with key name = 'addmax'     binary search. lv_addmax    = ls_fields-value.
    clear:ls_fields. read table t_fields into ls_fields with key name = 'addmin'     binary search. lv_addmin    = ls_fields-value.
    clear:ls_fields. read table t_fields into ls_fields with key name = 'addyear'    binary search. lv_addyear   = ls_fields-value.
    clear:ls_fields. read table t_fields into ls_fields with key name = 'addzero'    binary search. lv_addzero   = ls_fields-value.

  endif.

  clear:ls_fields. read table t_fields into ls_fields with key name = 'vkncol'   binary search. lv_clvkn    = ls_fields-value.
  clear:ls_fields. read table t_fields into ls_fields with key name = 'loevm'    binary search. lv_loevm    = ls_fields-value.
  clear:ls_fields. read table t_fields into ls_fields with key name = 'sperr'    binary search. lv_sperr    = ls_fields-value.
  clear:ls_fields. read table t_fields into ls_fields with key name = 'cariborc' binary search. lv_cariborc = ls_fields-value.


  ranges :lr_pafkt for zem_t015-pafkt.
  lr_pafkt-sign = 'I'.
  lr_pafkt-option = 'EQ'.
  lr_pafkt-low = '99'.
  append lr_pafkt.


  lv_mtype = '02'.
  if i_denetim eq 1.
    lv_mtype = '07'.

    lr_pafkt-sign = 'I'.
    lr_pafkt-option = 'EQ'.
    lr_pafkt-low = '94'.
    append lr_pafkt.

  else.

    lr_pafkt-sign = 'I'.
    lr_pafkt-option = 'EQ'.
    lr_pafkt-low = '97'.
    append lr_pafkt.

  endif.


  if lv_count > 1.
    loop at lt_split into ls_split.
      if sy-tabix <> 1.
        lr_brsch-sign = 'I'.
        lr_brsch-option = 'EQ'.
        lr_brsch-low = ls_split.
        append lr_brsch.
      endif.
    endloop.
  endif.

  if i_alldoc ne 'X'.

    select a1~taxnumber2   as stcd2,
           a1~supplier     as lifnr,
           a1~suppliername as name1,
           a1~country      as land1
      from i_supplier as a1
      inner join zem_t017 as b1
        on a1~supplier eq b1~accno
      where b1~cares eq @sy-uname
        and b1~btype eq 'K'
        and a1~industry in @lr_brsch
        and b1~companycode eq @i_bukrs
      into corresponding fields of table @lt_lifnrbuf.
  endif.

  sort lt_lifnrbuf by lifnr.

  lt_lifnr[] = i_lifnr .
  loop at lt_lifnr into ls_lifnr .

    translate ls_lifnr-sign   to upper case .
    translate ls_lifnr-option to upper case .

    if ls_lifnr-low+0(1)  ca '0123456789' . unpack ls_lifnr-low  to ls_lifnr-low  . endif .
    if ls_lifnr-high+0(1) ca '0123456789' . unpack ls_lifnr-high to ls_lifnr-high . endif .

    modify lt_lifnr from ls_lifnr .
  endloop .

  "perform user_exit_additional_data(zem_p000) "tables lt_lifnr     "#EC PF_TAB_CAT
                                              "using  'K'  .
.
  describe table i_lifnr lines lv_count.
  describe table i_umskz lines lv_umscn.

  if i_itmcs eq 'X'.
    lv_kdate = i_kdate. date lv_kdate lv_budat.
  else.
    lv_kdate = i_kdat2. date lv_kdate lv_budat.
  endif.


  e_warning = '0'.
  if lv_count gt 0.

    loop at lt_lifnr into ls_lifnr.

      translate ls_lifnr-option to upper case.

      if ls_lifnr-high is not initial and ls_lifnr-option eq 'BT'.

        lv_lhigh = ls_lifnr-high.
        lv_llow  = ls_lifnr-low.

        lv_count = lv_lhigh - lv_llow + 1.

        do lv_count times.

          lv_lifnr = lv_llow.

          call function 'CONVERSION_EXIT_ALPHA_INPUT'
            exporting
              input  = lv_lifnr
            importing
              output = lv_lifnr.


          if lv_clvkn = 'X'.

            sort lt_accno by lifnr.
            read table lt_accno into ls_accno with key lifnr = lv_lifnr binary search.

            if sy-subrc ne 0.
              select single taxnumber2 from i_supplier where supplier = @lv_lifnr into @lv_stcd2.

              if sy-subrc eq 0 and lv_stcd2 is not initial.
                select a1~supplier           as lifnr,
                       a1~taxnumber2         as stcd2,
                       a1~taxnumber3         as stcd3,
                       a1~postingisblocked   as a1_sperr,
                       a1~deletionindicator  as a1_loevm,
                       b1~supplierisblockedforposting   as b1_sperr,
                       b1~deletionindicator  as b1_loevm
                  from i_supplier as a1
                  inner join i_suppliercompany as b1
                    on b1~supplier eq a1~supplier
                  where a1~taxnumber2 eq @lv_stcd2
                    and a1~industry in @lr_brsch
                    and b1~companycode eq @i_bukrs
                  into corresponding fields of table @lt_temp_lfa1.

              endif.

            endif.


          else.

          select a1~supplier           as lifnr,
                 a1~taxnumber2         as stcd2,
                 a1~taxnumber3         as stcd3,
                 a1~postingisblocked   as a1_sperr,
                 a1~deletionindicator  as a1_loevm,
                 b1~supplierisblockedforposting   as b1_sperr,
                 b1~deletionindicator  as b1_loevm
            from i_supplier as a1
            inner join i_suppliercompany as b1
              on b1~supplier eq a1~supplier
            where a1~supplier eq @lv_lifnr
              and a1~industry in @lr_brsch
              and b1~companycode eq @i_bukrs
            into corresponding fields of table @lt_temp_lfa1.

          endif.


          if lv_loevm ne 'X'.
            delete lt_temp_lfa1 where b1_loevm = 'X' or a1_loevm = 'X'.   "#EC CI_STDSEQ
          endif.

          if lt_temp_lfa1 is initial.
            e_warning = '4'.
          endif.

          if lv_sperr ne 'X'.
            delete lt_temp_lfa1 where b1_sperr = 'X' or a1_sperr = 'X'. "#EC CI_STDSEQ
          endif.

          if lt_temp_lfa1 is initial.
            e_warning = '3'.
          endif.

          loop at lt_temp_lfa1 into ls_temp_lfa1.
            ls_accno-lifnr = ls_temp_lfa1-lifnr.
            append ls_accno to lt_accno.

            if i_alldoc eq 'X'.
              lv_xfeld = 'X'.
            else.
              read table lt_lifnrbuf TRANSPORTING NO FIELDS with key lifnr = ls_temp_lfa1-lifnr binary search.
              if sy-subrc eq 0.
                lv_xfeld = 'X'.
              else.
                lv_xfeld = ''.
              endif.
            endif.

            if lv_xfeld eq 'X'.

              if i_itmcs eq 'X'.

                call function 'BAPI_AP_ACC_GETOPENITEMS'
                  exporting
                    companycode = i_bukrs
                    vendor      = ls_temp_lfa1-lifnr
                    keydate     = i_kdate
                    noteditems  = ' '
                  tables
                    lineitems   = lty_litems.

                loop at lt_t058 into ls_t058 .
                  clear llty_litems2[] .
                  if ls_t058-rfcdest is initial .
*                    call function 'BAPI_AP_ACC_GETOPENITEMS'
*                      exporting
*                        companycode = lt_t058-obukr
*                        vendor      = ls_temp_lfa1-lifnr
*                        keydate     = i_kdate
*                        noteditems  = ' '
*                      importing
*                        return      = ls_return
*                      tables
*                        lineitems   = llty_litems2.
                  else .
*                    call function 'ZBAPI_AP_ACC_GETOPENITEMS' destination lt_t058-rfcdest
*                      exporting
*                        companycode = lt_t058-obukr
*                        stcd2       = ls_temp_lfa1-stcd2
*                        keydate     = i_kdate
*                        noteditems  = ' '
*                      importing
*                        return      = ls_return
*                      tables
*                        lineitems   = llty_litems2.
                  endif .

                  append lines of llty_litems2 to lty_litems .
                endloop .

              endif.

              if i_gsber is not initial . delete lty_litems where bus_area ne i_gsber . endif . "#EC CI_STDSEQ

              " Tüm Carileri ve Açık Kalemleri Seçtiyse 0'lı bakiyeler gelsin
              describe table lty_litems lines lv_tcount.
              loop at lty_litems into lv_litems where sp_gl_ind is not initial. add 1 to lv_ocount. endloop. "#EC CI_STDSEQ
              clear lv_litems.



              if lv_addzero = 't' and  lty_litems[] is initial.
                sifirbakiyekontrol i_bukrs '02' ls_temp_lfa1-lifnr lv_addzero_proc. "#EC CI_STDSEQ
              else.
                lv_addzero_proc = 'X'.
              endif.


              if ( lty_litems[] is initial or ( lv_tcount eq lv_ocount ) ) and i_itmcs eq 'X' and  lv_addzero_proc eq 'X'. "and i_mstatus eq '01'.
                lv_litems-comp_code    = i_bukrs.
                lv_litems-vendor       = ls_temp_lfa1-lifnr.
                lv_litems-currency     = lv_upb_typ.
                lv_litems-loc_currcy   = lv_upb_typ.
                lv_litems-db_cr_ind    = 'S'.
                lv_litems-lc_amount    = conv #( 0 ).
                lv_litems-amt_doccur   = conv #( 0 ).
                append lv_litems to lty_litems. clear lv_litems.
              endif.

*            clear lt_items[] .
             " append: ls_return to lt_return.
              loop at lty_litems into lv_litems.
                lv_litems-vendor = lv_lifnr.modify lty_litems from lv_litems.
              endloop.
              append lines of lty_litems to lt_items_end.
              clear: lv_ocount, lv_tcount.

            endif.

            clear : lty_litems.

          endloop.

          clear:lv_lifnr.
          add 1 to lv_llow.

        enddo.

        lv_xfeld = ''.

      elseif ls_lifnr-high is initial and ls_lifnr-option eq 'EQ'.

        lv_lifnr = ls_lifnr-low.

        call function 'CONVERSION_EXIT_ALPHA_INPUT'
          exporting
            input  = lv_lifnr
          importing
            output = lv_lifnr.


        if lv_clvkn = 'X'.

          sort lt_accno by lifnr. "#EC CI_SORTLOOP
          read table lt_accno into ls_accno with key lifnr = lv_lifnr binary search.

          if sy-subrc ne 0.

            select single taxnumber2 from i_supplier where supplier = @lv_lifnr into @lv_stcd2.

            if sy-subrc eq 0 and lv_stcd2 is not initial.
              select a1~supplier
                      a1~taxnumber2
                      a1~taxnumber3
                      a1~postingisblocked as a1_sperr
                      a1~deletionindicator as a1_loevm
                      b1~supplierisblockedforposting as b1_sperr
                      b1~deletionindicator as b1_loevm   into corresponding fields of table lt_temp_lfa1  from i_supplier as a1
                                                                                          inner join i_suppliercompany as b1 on b1~supplier eq a1~supplier
                                                                                                             where a1~taxnumber2 eq @lv_stcd2
                                                                                                               and a1~industry in @lr_brsch
                                                                                                              and  b1~companycode eq @i_bukrs.

            endif.
            .

          endif.


        else.

          select a1~supplier
                               a1~taxnumber2
                               a1~taxnumber3
                               a1~postingisblocked as a1_sperr
                               a1~deletionindicator as a1_loevm
                               b1~supplierisblockedforposting as b1_sperr
                               b1~deletionindicator as b1_loevm   into corresponding fields of table lt_temp_lfa1  from i_supplier as a1
                                                                                inner join i_suppliercompany as b1 on b1~supplier eq a1~supplier
                                                                                                   where a1~supplier eq @lv_lifnr
                                                                                                     and a1~industry in @lr_brsch
                                                                                                     and b1~companycode eq @i_bukrs.

        endif.

        if lv_loevm ne 'X'.
          delete lt_temp_lfa1 where b1_loevm = 'X' or a1_loevm = 'X'. "#EC CI_STDSEQ
        endif.
        if lt_temp_lfa1 is initial.
          e_warning = '4'.
        endif.

        if lv_sperr ne 'X'.
          delete lt_temp_lfa1 where b1_sperr = 'X' or a1_sperr = 'X'. "#EC CI_STDSEQ
        endif.
        if lt_temp_lfa1 is initial.
          e_warning = '3'.
        endif.


        loop at lt_temp_lfa1 into ls_temp_lfa1.
          ls_accno-lifnr = ls_temp_lfa1-lifnr.
          append ls_accno to lt_accno.

          if i_alldoc eq 'X'.

            lv_xfeld = 'X'.

          else.

            read table lt_lifnrbuf TRANSPORTING NO FIELDS with key lifnr = ls_temp_lfa1-lifnr binary search.
            if sy-subrc eq 0.
              lv_xfeld = 'X'.
            else.
              lv_xfeld = ''.
            endif.

          endif.


          if lv_xfeld eq 'X'.

            if i_itmcs eq 'X'.


              call function 'BAPI_AP_ACC_GETOPENITEMS'
                exporting
                  companycode = i_bukrs
                  vendor      = ls_temp_lfa1-lifnr
                  keydate     = i_kdate
                  noteditems  = ' '
                tables
                  lineitems   = lty_litems.

              loop at lt_t058 into ls_t058 .
                clear llty_litems2[] .
                if ls_t058-rfcdest is initial .
*                  call function 'BAPI_AP_ACC_GETOPENITEMS'
*                    exporting
*                      companycode = lt_t058-obukr
*                      vendor      = ls_temp_lfa1-lifnr
*                      keydate     = i_kdate
*                      noteditems  = ' '
*                    importing
*                      return      = ls_return
*                    tables
*                      lineitems   = llty_litems2.
                else .
*                  call function 'ZBAPI_AP_ACC_GETOPENITEMS' destination lt_t058-rfcdest
*                    exporting
*                      companycode = lt_t058-obukr
*                      stcd2       = ls_temp_lfa1-stcd2
*                      keydate     = i_kdate
*                      noteditems  = ' '
*                    importing
*                      return      = ls_return
*                    tables
*                      lineitems   = llty_litems2.
                endif .

                append lines of llty_litems2 to lty_litems .
              endloop .
            else.



              call function 'BAPI_AP_ACC_GETSTATEMENT'
                exporting
                  companycode = i_bukrs
                  vendor      = ls_temp_lfa1-lifnr
                  date_from   = i_kdat1
                  date_to     = i_kdat2
                  noteditems  = ' '
                tables
                  lineitems   = lty_litems.

            endif.

**********************************************************************
* - Oto için yapılan eklemedeki hata ..
**********************************************************************
***          if i_itmcs eq 'X'.
***
***            call function 'BAPI_AP_ACC_GETOPENITEMS'
***              exporting
***                companycode = i_bukrs
***                vendor      = lv_lifnr
***                keydate     = i_kdate
***                noteditems  = ' '
***              importing
***                return      = ls_return
***              tables
***                lineitems   = lt_items.
***
***          else.
***
***            call function 'BAPI_AP_ACC_GETSTATEMENT'
***              exporting
***                companycode = i_bukrs
***                vendor      = lv_lifnr
***                date_from   = i_kdat1
***                date_to     = i_kdat2
***                noteditems  = ' '
***              importing
***                return      = ls_return
***              tables
***                lineitems   = lt_items.
***
***          endif.
***
***          loop at lt_items into lv_litems .
***            move i_bukrs to lv_litems-comp_code .
***            append lv_litems to lty_litems .
***          endloop .

**********************************************************************

            if i_alldoc eq 'X' and i_musitems  eq 'X' and i_detail eq 'X'.


              clear: llty_litems .

              select single customer
                from i_supplier
                where supplier = @lv_lifnr
                into @lv_kunnr.

              call function 'BAPI_AR_ACC_GETOPENITEMS'
                exporting
                  companycode = i_bukrs
                  customer    = lv_kunnr
                  keydate     = i_kdate
                  noteditems  = ' '
                tables
                  lineitems   = llty_litems.

            FIELD-SYMBOLS:
  <fs_source> TYPE any,
  <fs_target> TYPE any.

LOOP AT llty_litems INTO llsy_items.
  CLEAR lv_litems.

  " Dinamik olarak tüm alanları kopyala
  DO.
    ASSIGN COMPONENT sy-index OF STRUCTURE llsy_items TO <fs_source>.
    ASSIGN COMPONENT sy-index OF STRUCTURE lv_litems TO <fs_target>.
    IF sy-subrc <> 0.
      EXIT.
    ENDIF.
    <fs_target> = <fs_source>.
  ENDDO.

  " Vendor alanını manuel ekle
  lv_litems-vendor = lv_lifnr.

  " Sonucu tabloya ekle
  APPEND lv_litems TO lty_litems.
  CLEAR lv_litems.
ENDLOOP.

            endif .

            if i_gsber is not initial . delete lty_litems where bus_area ne i_gsber .     "#EC CI_STDSEQ
            endif .

            " Tüm Carileri ve Açık Kalemleri Seçtiyse 0'lı bakiyeler gelsin
            describe table lty_litems lines lv_tcount.  "#EC CI_STDSEQ
            loop at lty_litems into lv_litems where sp_gl_ind is not initial. add 1 to lv_ocount. endloop. "#EC CI_STDSEQ
            clear lv_litems.


            if lv_addzero = 't' and  lty_litems[] is initial. "#EC CI_STDSEQ
              sifirbakiyekontrol i_bukrs '02' ls_temp_lfa1-lifnr lv_addzero_proc. "#EC CI_STDSEQ
            else.
              lv_addzero_proc = 'X'.
            endif.


            if ( lty_litems[] is initial or ( lv_tcount eq lv_ocount ) ) and i_itmcs eq 'X' and  lv_addzero_proc eq 'X'. " and i_mstatus eq '01'.
              lv_litems-comp_code    = i_bukrs.
              lv_litems-vendor       = ls_temp_lfa1-lifnr.
              lv_litems-currency     = lv_upb_typ.
              lv_litems-loc_currcy   = lv_upb_typ.
              lv_litems-db_cr_ind    = 'S'.
              lv_litems-lc_amount    = conv #( 0 ).
              lv_litems-amt_doccur   = conv #( 0 ).
              append lv_litems to lty_litems. clear lv_litems.
            endif.

*          clear lt_items[] .
       "     append: ls_return to lt_return.
            loop at lty_litems into lv_litems.
              lv_litems-vendor = lv_lifnr.
              modify lty_litems from lv_litems.
            endloop.
            append lines of lty_litems to lt_items_end.
            clear: lv_ocount, lv_tcount.

          endif.

          clear : lty_litems.
        endloop.
        clear:lv_lifnr.
      endif.

    endloop.

  else.

    if i_alldoc eq 'X'.

*      select * from lfa1 into corresponding fields of table lt_lifnr.
*
*      select * from lfb1    "#EC CI_NOFIRST
*               into corresponding fields of table gt_lfb1
*              where bukrs eq i_bukrs.


      sort lt_accno by lifnr.
      loop at gt_lfb1.

        if lv_clvkn = 'X'.

          read table lt_accno into ls_accno with key lifnr = gt_lfb1-lifnr binary search.

          if sy-subrc ne 0.

            select single taxnumber2 from i_supplier where supplier = @gt_lfb1-lifnr into @lv_stcd2..

            if sy-subrc eq 0 and lv_stcd2 is not initial.
              select a1~supplier
                      a1~taxnumber2
                      a1~taxnumber3
                      a1~postingisblocked as a1_sperr
                      a1~deletionindicator as a1_loevm
                      b1~supplierisblockedforposting as b1_sperr
                      b1~deletionindicator as b1_loevm   into corresponding fields of table lt_temp_lfa1  from i_supplier as a1
                                                                                          inner join i_suppliercompany as b1 on b1~supplier eq a1~supplier
                                                                                                             where a1~taxnumber2 eq @lv_stcd2
                                                                                                               and a1~industry in @lr_brsch
                                                                                                               and b1~companycode eq @i_bukrs.

            endif.

          endif.

        else.

          select a1~supplier
                               a1~taxnumber2
                               a1~taxnumber3
                               a1~postingisblocked as a1_sperr
                               a1~deletionindicator as a1_loevm
                               b1~supplierisblockedforposting as b1_sperr
                               b1~deletionindicator as b1_loevm   into corresponding fields of table lt_temp_lfa1  from i_supplier as a1
                                                                                inner join i_suppliercompany as b1 on b1~supplier eq a1~supplier
                                                                                                   where a1~supplier eq @gt_lfb1-lifnr
                                                                                                     and a1~industry in @lr_brsch
                                                                                                     and b1~companycode eq @i_bukrs.

        endif.
        if lv_loevm ne 'X'.
          delete lt_temp_lfa1 where b1_loevm = 'X' or a1_loevm = 'X'. "#EC CI_STDSEQ
        endif.
        if lt_temp_lfa1 is initial.
          e_warning = '4'.
        endif.

        if lv_sperr ne 'X'.
          delete lt_temp_lfa1 where b1_sperr = 'X' or a1_sperr = 'X'. "#EC CI_STDSEQ
        endif.
        if lt_temp_lfa1 is initial.
          e_warning = '3'.
        endif.

        loop at lt_temp_lfa1 into ls_temp_lfa1.
          ls_accno-lifnr = ls_temp_lfa1-lifnr.
          append ls_accno to lt_accno.


          if i_itmcs eq 'X'.


            call function 'BAPI_AP_ACC_GETOPENITEMS'
              exporting
                companycode = i_bukrs
                vendor      = ls_temp_lfa1-lifnr
                keydate     = i_kdate
                noteditems  = ' '

              tables
                lineitems   = lty_litems.

            loop at lt_t058 into ls_t058.
              clear llty_litems2[] .
              if ls_t058-rfcdest is initial .
*                call function 'BAPI_AP_ACC_GETOPENITEMS'
*                  exporting
*                    companycode = lt_t058-obukr
*                    vendor      = ls_temp_lfa1-lifnr
*                    keydate     = i_kdate
*                    noteditems  = ' '
*                  importing
*                    return      = ls_return
*                  tables
*                    lineitems   = llty_litems2.
              else .
*                call function 'ZBAPI_AP_ACC_GETOPENITEMS' destination lt_t058-rfcdest
*                  exporting
*                    companycode = lt_t058-obukr
*                    stcd2       = ls_temp_lfa1-stcd2
*                    keydate     = i_kdate
*                    noteditems  = ' '
*                  importing
*                    return      = ls_return
*                  tables
*                    lineitems   = llty_litems2.
              endif .

              append lines of llty_litems2 to lty_litems .
            endloop .

          else.



            call function 'BAPI_AP_ACC_GETSTATEMENT'
              exporting
                companycode = i_bukrs
                vendor      = ls_temp_lfa1-lifnr
                date_from   = i_kdat1
                date_to     = i_kdat2
                noteditems  = ' '

              tables
                lineitems   = lty_litems.


          endif.

          if i_gsber is not initial . delete lty_litems where bus_area ne i_gsber . endif . "#EC CI_STDSEQ

          " Tüm Carileri ve Açık Kalemleri Seçtiyse 0'lı bakiyeler gelsin
          describe table lty_litems lines lv_tcount.  "#EC CI_STDSEQ
          loop at lty_litems into lv_litems where sp_gl_ind is not initial. add 1 to lv_ocount. endloop. "#EC CI_STDSEQ
          clear lv_litems.

          if lv_addzero = 't' and  lty_litems[] is initial. "#EC CI_STDSEQ
            sifirbakiyekontrol i_bukrs '02' ls_temp_lfa1-lifnr lv_addzero_proc. "#EC CI_STDSEQ
          else.
            lv_addzero_proc = 'X'.
          endif.

          if ( lty_litems[] is initial or ( lv_tcount eq lv_ocount ) ) and i_itmcs eq 'X' and lv_addzero_proc eq 'X'. " and i_mstatus eq '01'.
            lv_litems-comp_code     = i_bukrs.
            lv_litems-vendor        = ls_temp_lfa1-lifnr.
            lv_litems-currency      = lv_upb_typ.
            lv_litems-loc_currcy    = lv_upb_typ.
            lv_litems-db_cr_ind     = 'S'.
            lv_litems-lc_amount     = conv #( 0 ).
            lv_litems-amt_doccur    = conv #( 0 ).
            append lv_litems to lty_litems. clear lv_litems.
          endif.

         " append: ls_return to lt_return.
          loop at lty_litems into lv_litems.
            lv_litems-vendor = gt_lfb1-lifnr..modify lty_litems from lv_litems.
          endloop.
          append lines of lty_litems to lt_items.
          append lines of lty_litems to lt_items_end.
          clear: lty_litems,  lv_lifnr.
          clear: lv_ocount, lv_tcount.

        endloop.

      endloop.

    else.

*      select  stcd2  name1 land1    into corresponding fields of table lt_lifnr
*                                          from i_supplier as a1
*                                                       "inner join zem_t017 as b1
*                                                      "        on a1~supplier eq b1~accno
*                                                          where "b1~cares eq sy-uname
**                                                            and b1~btype eq 'K'
**                                                            and b1~btype eq 'K'
**                                                            and a1~industry in @lr_brsch
*                                                            a1~industry in @lr_brsch .
**                                                            and b1~companycode eq @i_bukrs.
      lt_lifnr[] = lt_lifnrbuf[] .
      sort lt_accno by lifnr.
      loop at ly_lifnr.

        if lv_clvkn = 'X'.

          read table lt_accno into ls_accno with key lifnr = ly_lifnr-accno binary search.

          if sy-subrc ne 0.
            select single taxnumber2 from i_supplier where supplier = @ly_lifnr-accno into @lv_stcd2..

            if sy-subrc eq 0 and lv_stcd2 is not initial.
              select a1~supplier
                      a1~taxnumber2
                      a1~taxnumber3
                      a1~postingisblocked as a1_sperr
                      a1~deletionindicator as a1_loevm
                      b1~supplierisblockedforposting as b1_sperr
                      b1~deletionindicator as b1_loevm   into corresponding fields of table lt_temp_lfa1  from i_supplier as a1
                                                                                          inner join i_suppliercompany as b1 on b1~supplier eq a1~supplier
                                                                                                             where a1~taxnumber2 eq @lv_stcd2
                                                                                                               and a1~industry in @lr_brsch
                                                                                                               and b1~companycode eq @i_bukrs.
            endif.

          endif.

        else.

          select a1~supplier
                 a1~taxnumber2
                 a1~taxnumber3
                 a1~postingisblocked as a1_sperr
                 a1~deletionindicator as a1_loevm
                 b1~supplierisblockedforposting as b1_sperr
                 b1~deletionindicator as b1_loevm   into corresponding fields of table lt_temp_lfa1  from i_supplier as a1
                                                                                inner join i_suppliercompany as b1 on b1~supplier eq a1~supplier
                                                                                                   where a1~supplier eq ly_lifnr-accno
                                                                                                     and a1~industry in @lr_brsch
                                                                                                     and b1~companycode eq @i_bukrs.
        endif.
        if lv_loevm ne 'X'.
          delete lt_temp_lfa1 where b1_loevm = 'X' or a1_loevm = 'X'. "#EC CI_STDSEQ
        endif.
        if lt_temp_lfa1 is initial.
          e_warning = '4'.
        endif.

        if lv_sperr ne 'X'.
          delete lt_temp_lfa1 where b1_sperr = 'X' or a1_sperr = 'X'. "#EC CI_STDSEQ
        endif.
        if lt_temp_lfa1 is initial.
          e_warning = '3'.
        endif.

        loop at lt_temp_lfa1 into ls_temp_lfa1.
          ls_accno-lifnr = ls_temp_lfa1-lifnr.
          append ls_accno to lt_accno.

          if i_itmcs eq 'X'.

            call function 'BAPI_AP_ACC_GETOPENITEMS'
              exporting
                companycode = i_bukrs
                vendor      = ls_temp_lfa1-lifnr
                keydate     = i_kdate
                noteditems  = ' '
              tables
                lineitems   = lty_litems.

            loop at lt_t058 into ls_t058 .
              clear llty_litems2[] .
              if ls_t058-rfcdest is initial .
*                call function 'BAPI_AP_ACC_GETOPENITEMS'
*                  exporting
*                    companycode = lt_t058-obukr
*                    vendor      = ls_temp_lfa1-lifnr
*                    keydate     = i_kdate
*                    noteditems  = ' '
*                  importing
*                    return      = ls_return
*                  tables
*                    lineitems   = llty_litems2.
              else .
*                call function 'ZBAPI_AP_ACC_GETOPENITEMS' destination lt_t058-rfcdest
*                  exporting
*                    companycode = lt_t058-obukr
*                    stcd2       = ls_temp_lfa1-stcd2
*                    keydate     = i_kdate
*                    noteditems  = ' '
*                  importing
*                    return      = ls_return
*                  tables
*                    lineitems   = llty_litems2.
              endif .

              append lines of llty_litems2 to lty_litems .
            endloop .

          else.

            call function 'BAPI_AP_ACC_GETSTATEMENT'
              exporting
                companycode = i_bukrs
                vendor      = ls_temp_lfa1-lifnr
                date_from   = i_kdat1
                date_to     = i_kdat2
                noteditems  = ' '
              tables
                lineitems   = lty_litems.
          endif.


          if i_gsber is not initial . delete lty_litems where bus_area ne i_gsber . endif . "#EC CI_STDSEQ

          " Tüm Carileri ve Açık Kalemleri Seçtiyse 0'lı bakiyeler gelsin
          describe table lty_litems lines lv_tcount.
          loop at lty_litems into lv_litems where sp_gl_ind is not initial. add 1 to lv_ocount. endloop. "#EC CI_STDSEQ
          clear lv_litems.

          if lv_addzero = 't' and  lty_litems[] is initial. "#EC CI_STDSEQ
            sifirbakiyekontrol i_bukrs '02' ls_temp_lfa1-lifnr lv_addzero_proc. "#EC CI_STDSEQ
          else.
            lv_addzero_proc = 'X'.
          endif.

          if ( lty_litems[] is initial or ( lv_tcount eq lv_ocount ) ) and i_itmcs eq 'X' and  lv_addzero_proc eq 'X' . " and i_mstatus eq '01'.
            lv_litems-comp_code    = i_bukrs.
            lv_litems-vendor       = ls_temp_lfa1-lifnr .
            lv_litems-currency     = lv_upb_typ.
            lv_litems-loc_currcy   = lv_upb_typ.
            lv_litems-db_cr_ind    = 'S'.
            lv_litems-lc_amount    = conv #( 0 ).
            lv_litems-amt_doccur   = conv #( 0 ).
            append lv_litems to lty_litems. clear lv_litems.
          endif.

       "   append: ls_return to lt_return.
          loop at lty_litems into lv_litems.
            lv_litems-vendor = ly_lifnr-accno.modify lty_litems from lv_litems.
          endloop.
*        append lines of lty_litems to lt_items.
          append lines of lty_litems to lt_items_end.
          clear: lty_litems.
          clear: lv_ocount, lv_tcount.

        endloop.
        clear:lv_lifnr.
      endloop.

    endif.

  endif.

  clear lt_items .
  append lines of lt_items_end to lt_items.

  if lt_items[] is not initial .
"    perform user_exit_change_vendor_items(zem_p000) .     "#EC PF_TAB_CAT

  endif .

  if lv_addmove = 't' or ( lv_addmounth is not initial and lv_addmounth gt 0 and lv_addmounth le 12 ) or  lv_addyear = 't'.

    if lt_lifnr is initial.

      types : begin of ty_tab ,
                accno type zem_t003-accno,
              end of ty_tab.

      data: lt_all_lifnr type standard table of ty_tab,
            ls_all_lifnr type ty_tab.
      lt_items2 = lt_items.
      sort lt_items2 by vendor.
      delete adjacent duplicates from lt_items2 comparing vendor.


      loop at lt_items2 into ls_items.

        ls_all_lifnr-accno = ls_items-vendor.
        append ls_all_lifnr to lt_all_lifnr.

      endloop.


    else.

      loop at lt_lifnr  into ls_lifnr.

        if ls_lifnr-high is initial.

          ls_all_lifnr-accno = ls_lifnr-low.
          append ls_all_lifnr to lt_all_lifnr.

        else.

          data : lv_max type i,
                 lv_min type i.

          lv_min = ls_lifnr-low.
          lv_max = ls_lifnr-high.
          do.

            data lv_vend_num type lifnr.
            lv_vend_num = lv_min.

            call function 'CONVERSION_EXIT_ALPHA_INPUT'
              exporting
                input  = lv_vend_num
              importing
                output = lv_vend_num.

            ls_all_lifnr-accno = lv_vend_num.
            append ls_all_lifnr to lt_all_lifnr.

            if lv_min = lv_max.
              exit.
            else.
              lv_min = lv_min + 1.
            endif.
          enddo.

        endif.

        ls_all_lifnr-accno = ls_lifnr-low.
        append ls_all_lifnr to lt_all_lifnr.

      endloop.

    endif.
  endif.


*EK SECİM PARAMATERELRİ

  if lv_addparam = 'X'.

    data : lv_date0 type dats,
           lv_date1 type bapi3007-from_date,
           lv_date2 type bapi3007-to_date.
    lv_date0 = i_kdate.
    if i_kdat2 is not initial.
      lv_date0 = i_kdat2.
    endif.

    if lv_addmove = 't'  or lv_addyear = 't'.

      loop at lt_all_lifnr into ls_all_lifnr  .


        clear: ls_items.
        if lv_addyear is not initial.

          lv_date2 = i_kdate.

          loop at lt_items into ls_items  where pstng_date  le  lv_date2  "#EC CI_STDSEQ
                                           and  pstng_date  ne  '00000000'
                                           and  vendor      eq  ls_all_lifnr-accno .
            exit.
          endloop .

          concatenate lv_date0+0(4) '01' '01' into lv_date1.
          concatenate lv_date0+0(4) '12' '31' into lv_date2.

        else.

          concatenate lv_date0+0(4) lv_date0+4(2) '01' into lv_date1.
          concatenate lv_date0+0(4) lv_date0+4(2) '31' into lv_date2.

          loop at lt_items into ls_items  where pstng_date ge lv_date1  "#EC CI_STDSEQ
                                          and   pstng_date le lv_date2
                                          and   pstng_date le '00000000'
                                          and   vendor     eq ls_all_lifnr-accno .
            exit.
          endloop .

        endif.


        if ls_items is initial.

          if i_itmcs eq 'X'.
            "açık kalemse bunu tüm kalemden arıyoruz.
            call function 'BAPI_AP_ACC_GETSTATEMENT'
              exporting
                companycode = i_bukrs
                vendor      = ls_all_lifnr-accno
                date_from   = lv_date1
                date_to     = lv_date2
                noteditems  = ' '
              tables
                lineitems   = lty_litems.

            if lty_litems is initial.

              if i_alldoc eq 'X' and i_musitems  eq 'X' and i_detail eq 'X'.


                clear:lv_kunnr.
                select single customer
                  from i_supplier
                  where supplier = @lv_lifnr
                  into @lv_kunnr.
                if  lv_kunnr is initial.
                  delete lt_items where vendor eq ls_all_lifnr-accno .  "#EC CI_STDSEQ
                else.

                  call function 'BAPI_AR_ACC_GETSTATEMENT'
                    exporting
                      companycode = i_bukrs
                      customer    = lv_kunnr
                      date_from   = lv_date1
                      date_to     = lv_date2
                      noteditems  = ' '
                    tables
                      lineitems   = llty_litems.

                  if llty_litems is initial.
                    delete lt_items where vendor eq ls_all_lifnr-accno .  "#EC CI_STDSEQ

                  endif.
                endif.
              else.
                delete lt_items where vendor eq ls_all_lifnr-accno .  "#EC CI_STDSEQ
              endif.

            endif.
          else.
            delete lt_items where vendor eq ls_all_lifnr-accno .  "#EC CI_STDSEQ
          endif.
        endif .

      endloop .

      if lt_items is initial.
        e_warning = '1'.
        if lv_addyear is not initial.
          e_warning = '2'.
        endif.
      endif.

    endif.


    if lv_addmounth is not initial and lv_addmounth gt 0 and lv_addmounth le 12 .

* ... ay onceki tarih
      data : lv_date3  type datum,
             lv_mounth type t5a4a-dlymo.

      lv_mounth = lv_addmounth.

      call function 'RP_CALC_DATE_IN_INTERVAL'
        exporting
          date      = lv_date0
          days      = '00'
          months    = lv_mounth
          signum    = '-'
          years     = '00'
        importing
          calc_date = lv_date3.


      ranges: lv_rangeacust for bapi3007_2-customer.
      ranges: lr_budat for zem_t003-budat.
      data :"lv_budat1 type zem_t003-budat,
            lv_budat2 type zem_t003-budat,
            lv_status type c.
      do.

        concatenate  lv_date3+6(2) '.'  lv_date3+4(2) '.' lv_date3+0(4) into lv_budat2.

        lr_budat-sign = 'I'.
        lr_budat-option = 'EQ'.
        lr_budat-low = lv_budat2.
        append lr_budat.

        if lv_date3 = lv_date0.
          lv_status = 'X'.
        endif.

        lv_date3 = lv_date3 + 1.

        if  lv_status = 'X'.
          exit.
        endif.

      enddo.

      data lt_t003_accno type  standard table of zem_t003-accno.
      data ls_t003_accno type    zem_t003-accno.
      check lt_all_lifnr is not initial.
      select accno from zem_t003  into table lt_t003_accno    "#EC CI_FAE_NO_LINES_OK
                      for all entries in lt_all_lifnr
                                            where  budat  in  lr_budat
                                               and mtype  eq  lv_mtype
                                               and accno  eq  lt_all_lifnr-accno ."group by accno.
      " and mstat  =  '2'.
      sort lt_t003_accno .
      delete adjacent duplicates from lt_t003_accno comparing all fields.

      if lt_t003_accno is initial.
        lv_rangeacust-sign = 'I'.
        lv_rangeacust-option = 'EQ'.
        lv_rangeacust-low = ''.
        append lv_rangeacust.
      else.
        loop at lt_t003_accno into ls_t003_accno.
          lv_rangeacust-sign = 'I'.
          lv_rangeacust-option = 'EQ'.
          lv_rangeacust-low = ls_t003_accno.
          append lv_rangeacust.
        endloop.
      endif.

      delete lt_items where vendor not in lv_rangeacust.  "#EC CI_STDSEQ

    endif.

  endif.


  if i_detail ne 'X'.

    if i_oitms eq 'X'.

      "Standart kalem seçilmemiş ise
      if i_sitms ne 'X'.
        delete lt_items where sp_gl_ind is initial. "#EC CI_STDSEQ
      endif.


      if  i_netbk is not initial.
        sort lt_items by currency sp_gl_ind.
      endif.

      if lv_umscn gt 0.

        loop at i_umskz into ls_umskz.

          move-corresponding ls_umskz to lr_umskz.
          translate lr_umskz-option to upper case.
          translate lr_umskz-sign   to upper case.
          append lr_umskz.

        endloop.

        if i_umscs eq 'X'.

          loop at lt_items into ls_items where sp_gl_ind in lr_umskz or sp_gl_ind is initial. "#EC CI_STDSEQ

            move : ls_items-vendor      to ls_acc-accno,
                   ls_items-amt_doccur  to ls_acc-netwr,
                   ls_items-lc_amount   to ls_acc-nettr,
                   ls_items-currency    to ls_acc-waers,
                   1                    to ls_acc-invcn.

            if  i_netbk is not initial.
              move :  ls_items-sp_gl_ind   to  ls_acc-odk ,
                      '2'                  to  ls_acc-ctype.
            endif.


            if ls_items-db_cr_ind eq 'H'.
              ls_acc-netwr = ls_acc-netwr * -1.
              ls_acc-nettr = ls_acc-nettr * -1.
            endif.

            collect ls_acc into t_kdacc.

          endloop.

        else.

          loop at lt_items into ls_items where sp_gl_ind not in lr_umskz or sp_gl_ind is initial. "#EC CI_STDSEQ

            move : ls_items-vendor      to ls_acc-accno,
                   ls_items-amt_doccur  to ls_acc-netwr,
                   ls_items-lc_amount   to ls_acc-nettr,
                   ls_items-currency    to ls_acc-waers,
                   1                    to ls_acc-invcn.
            if  i_netbk is not initial.
              move :  ls_items-sp_gl_ind   to  ls_acc-odk ,
                      '2'                  to  ls_acc-ctype.
            endif.

            if ls_items-db_cr_ind eq 'H'.
              ls_acc-netwr = ls_acc-netwr * -1.
              ls_acc-nettr = ls_acc-nettr * -1.
            endif.

            collect ls_acc into t_kdacc.

          endloop.

        endif.

      elseif lv_umscn eq 0.

        if i_umscs eq 'X'.

          loop at lt_items into ls_items.

            move : ls_items-vendor      to ls_acc-accno,
                   ls_items-amt_doccur  to ls_acc-netwr,
                   ls_items-lc_amount   to ls_acc-nettr,
                   ls_items-currency    to ls_acc-waers,
                   1                    to ls_acc-invcn.

            if  i_netbk is not initial.
              move :  ls_items-sp_gl_ind   to  ls_acc-odk ,
                      '2'                  to  ls_acc-ctype.
            endif.

            .
            if ls_items-db_cr_ind eq 'H'.
              ls_acc-netwr = ls_acc-netwr * -1.
              ls_acc-nettr = ls_acc-nettr * -1.
            endif.

            collect ls_acc into t_kdacc.

          endloop.

        else.

          loop at lt_items into ls_items where sp_gl_ind is initial.  "#EC CI_STDSEQ

            move : ls_items-vendor     to ls_acc-accno,
                   ls_items-amt_doccur to ls_acc-netwr,
                   ls_items-lc_amount  to ls_acc-nettr,
                   ls_items-currency   to ls_acc-waers,
                   1                   to ls_acc-invcn.
            if  i_netbk is not initial.
              move :  ls_items-sp_gl_ind   to  ls_acc-odk ,
                      '2'                  to  ls_acc-ctype.
            endif.

            if ls_items-db_cr_ind eq 'H'.
              ls_acc-netwr = ls_acc-netwr * -1.
              ls_acc-nettr = ls_acc-nettr * -1.
            endif.

            collect ls_acc into t_kdacc.

          endloop.

        endif.

      endif.

    elseif i_oitms ne 'X'.

      loop at lt_items into ls_items where sp_gl_ind is initial.  "#EC CI_STDSEQ

        move : ls_items-vendor      to ls_acc-accno,
               ls_items-amt_doccur  to ls_acc-netwr,
               ls_items-lc_amount   to ls_acc-nettr,
               ls_items-currency    to ls_acc-waers,
                1                   to ls_acc-invcn.
        if  i_netbk is not initial.
          move :  ls_items-sp_gl_ind   to  ls_acc-odk ,
                  '2'                  to  ls_acc-ctype.
        endif.

        if ls_items-db_cr_ind eq 'H'.
          ls_acc-netwr = ls_acc-netwr * -1.
          ls_acc-nettr = ls_acc-nettr * -1.
        endif.

        collect ls_acc into t_kdacc.

      endloop.

    endif.

    if i_mstatus eq '02'.
      delete t_kdacc where netwr eq 0.  "#EC CI_STDSEQ
    endif.

    data lv_mandt type mandt.
    " Eğer Şirket kodları tablosunda çek alanı
    select single mandt from zem_t005 into lv_mandt where bukrs eq i_bukrs and chemn eq 'X'.  "#EC WRITE_OK

    if sy-subrc eq 0.

      data: lv_begda type begda,
            lv_endda type endda,
            lv_lifn  type lifnr.

      if i_kdate is initial.

        move: i_kdat1 to lv_begda,
              i_kdat2 to lv_endda.

      elseif i_kdate is not initial.

        move: i_kdate to lv_begda.

      endif.

      loop at t_kdacc into ls_acc.

        move ls_acc-accno to lv_lifn.

        if lv_endda is not initial.

          call function 'ZEM_F001_38'
            exporting
              i_bukrs  = i_bukrs
              i_lifnr  = lv_lifn
              i_begda  = lv_begda
              i_endda  = lv_endda
            importing
              e_text   = ls_acc-chktx
            tables
              t_toplam = t_toplam.


        elseif lv_endda is initial.

          call function 'ZEM_F001_38'
            exporting
              i_bukrs  = i_bukrs
              i_lifnr  = lv_lifn
              i_begda  = lv_begda
            importing
              e_text   = ls_acc-chktx
            tables
              t_toplam = t_toplam.

        endif.

        modify t_kdacc from ls_acc.
        clear: ls_acc.

      endloop.
    endif.

*- Değerlenmiş tutar
    data lv_date_cur type sy-datum .
    data lv_kwd      type p decimals 3  .

    select single valtt from zem_t005 into CORRESPONDING FIELDS OF zem_t005 where bukrs eq i_bukrs . "#EC CI_ALL_FIELDS_NEEDED

    if zem_t005-valtt eq 'X' .
      if i_kdate+6(2) eq '01' . " Ayın ilk günü önceki ayın son günü kuru
        lv_date_cur = i_kdate - 1 .
      else .
        lv_date_cur = i_kdate .
      endif .

      loop at t_kdacc into ls_acc where waers ne 'TRY'  "#EC CI_STDSEQ
                                  and   waers is not initial .
        clear ls_acc-nettr .
        lv_kwd = ls_acc-netwr .

        if ls_acc-waers eq 'KWD' .
          call function 'CONVERT_AMOUNT_TO_CURRENCY'
            exporting
              date             = lv_date_cur
              foreign_currency = ls_acc-waers
              foreign_amount   = lv_kwd
              local_currency   = 'TRY'
            importing
              local_amount     = ls_acc-nettr.
        else .
          call function 'CONVERT_AMOUNT_TO_CURRENCY'
            exporting
              date             = lv_date_cur
              foreign_currency = ls_acc-waers
              foreign_amount   = ls_acc-netwr
              local_currency   = 'TRY'
            importing
              local_amount     = ls_acc-nettr.
        endif .

        modify t_kdacc from ls_acc .
      endloop .
    endif .
*- Değerlenmiş tutar

    data lv_formn type zem_t003-formn.

    if lv_cariborc = 'X'. "#EC CI_STDSEQ
      loop at t_kdacc into ls_acc where netwr gt 0 .  "#EC CI_STDSEQ
        delete t_kdacc where accno = ls_acc-accno.    "#EC CI_STDSEQ
      endloop.
    endif.

    if i_bpidvkn is not initial.
      select taxnumber2   as stcd2,
             supplier     as lifnr,
             suppliername as name1,
             country      as land1
        from i_supplier
        where taxnumber2 in @i_bpidvkn
        into corresponding fields of table @lt_lifnrbuf.
      select * from zem_t015  into table lt_t015_bpid where bukrs eq i_bukrs    and "#EC CI_ALL_FIELDS_NEEDED
                                                            btype eq 'B'        and
                                                            pafkt in lr_pafkt.
    endif.


    loop at t_kdacc into ls_acc.

      clear:lv_formn,lv_seqno,zem_t003,ls_lifnr.
      select single taxnumber2   as stcd2,
                    supplier     as lifnr,
                    suppliername as name1,
                    country      as land1
        from i_supplier
        where supplier eq @ls_acc-accno
        into corresponding fields of @ls_ty_lifnr.

      move ls_ty_lifnr-name1 to ls_acc-accnm.
      move ls_ty_lifnr-land1 to ls_acc-land1.
      move ls_ty_lifnr-stcd2 to ls_acc-stcd2.

      select single taxnumber1
        from i_supplier
        where supplier eq @ls_acc-accno
        into @ls_acc-stcd1.


      if i_bpidvkn is not initial.

        select  max( formn ) from zem_t003 into lv_formn where  stcd2 eq ls_acc-stcd2
                                                                and   bukrs eq i_bukrs
                                                                and   mtype eq lv_mtype
                                                                and   bpidv eq 'X'
                                                                and   budat eq lv_budat.

        if lv_formn is not initial.
          ls_acc-formn = lv_formn.
          select  max( seqno ) from zem_t003 into lv_seqno  where stcd2 eq ls_acc-stcd2
                                                                  and   formn eq lv_formn
                                                                  and   bukrs eq i_bukrs
                                                                  and   mtype eq lv_mtype
                                                                  and   bpidv eq 'X'
                                                                  and   budat eq lv_budat.
          if lv_seqno is not initial.
            ls_acc-seqno = lv_seqno.
            select mstat from zem_t003 into CORRESPONDING FIELDS OF zem_t003 up to 1 rows  where stcd2 eq ls_acc-stcd2
                                                   and bukrs eq i_bukrs
                                                   and seqno eq lv_seqno
                                                   and formn eq lv_formn
                                                   and mtype eq lv_mtype
                                                   and bpidv eq 'X'
                                                   and budat eq lv_budat order by primary key.
            endselect.
          endif.
        endif.
      else.

        select  max( formn ) from zem_t003 into lv_formn
                                       where accno eq ls_acc-accno
                                       and   bukrs eq i_bukrs
                                       and   mtype eq lv_mtype
                                       and   budat eq lv_budat.


        if lv_formn is not initial .

          ls_acc-formn = lv_formn.
          select  max( seqno ) from zem_t003 into lv_seqno
                                    where accno eq ls_acc-accno
                                    and   bukrs eq i_bukrs
                                    and   formn eq lv_formn
                                    and   mtype eq lv_mtype
                                    and   budat eq lv_budat.
          if lv_seqno is not initial .

            ls_acc-seqno = lv_seqno.
            select mstat from zem_t003 into zem_t003-mstat up to 1 rows
                     where accno eq ls_acc-accno
                     and bukrs eq i_bukrs
                     and seqno eq lv_seqno
                     and formn eq lv_formn
                     and mtype eq lv_mtype
                     and budat eq lv_budat order by primary key.
            endselect.
          endif.
        endif.
      endif.


      if zem_t003-mstat is initial.

        if i_bpid = 1.

          if i_bpidvkn is not initial  .

              sort lt_t015_bpid by accno. "#EC CI_SORTLOOP
            loop at lt_lifnrbuf into ls_lifnrbuf where stcd2 = ls_acc-stcd2. "#EC CI_STDSEQ
              clear ls_t015_bpid.
              read table lt_t015_bpid into ls_t015_bpid with key accno = ls_lifnrbuf-lifnr binary search.

              if ls_t015_bpid is not initial.
                exit.
              endif.

            endloop.

            if ls_t015_bpid is  initial.
              ls_acc-statu = '8'.
            else.
              ls_acc-statu = '9'.
            endif.

          else.
            data lv_parnr2 type zem_t015.
            data lv_parnr4 type zem_t015.
            select parnr from zem_t015 into lv_parnr2 up to 1 rows where accno eq ls_acc-accno "#EC CI_ALL_FIELDS_NEEDED
                                      and btype eq 'B'
                                      and pafkt in lr_pafkt
                                      and bukrs eq i_bukrs order by primary key.
            endselect.
            if sy-subrc ne 0 .
              ls_acc-statu = '8'.
            else.
              ls_acc-statu = '9'.
            endif.
          endif.

        else.

          select parnr from zem_t015 into lv_parnr2 up to 1 rows where accno eq ls_acc-accno "#EC CI_ALL_FIELDS_NEEDED
                                    and ( btype eq 'K'  or  btype eq 'A' )
                                    and pafkt   in lr_pafkt
                                    and bukrs   eq i_bukrs order by primary key.
          endselect.
          if sy-subrc ne 0 .
            ls_acc-statu = '8'.
          else.
            ls_acc-statu = '9'.
          endif.
        endif.



      else.

        move zem_t003-mstat to ls_acc-statu.

      endif.

      perform user_exit_account_name(zem_p000) using   'K'    "#EC PF_NUM_ARG
                                                        ls_acc-accno
                                               changing ls_ty_lifnr-name1 .

      modify t_kdacc from ls_acc.
      clear: ls_acc, zem_t003, ls_lifnr.

    endloop.

* No display ..
    select
      MANDT
BUKRS
STCD2
ACCNO
MTYPE
       from zem_t018 into table lt_t018 where bukrs eq i_bukrs
                                              and   mtype eq '02' .

    data lr_accno type range of zem_t018-accno .
    data ls_accno_r like line of lr_accno .

    loop at lt_t018 into ls_t018 where accno is not initial .  "#EC CI_STDSEQ
      ls_accno_r-sign = 'I' .
      find '*' in ls_t018-accno .

      if sy-subrc eq 0 .
        ls_accno_r-option = 'CP' .
      else .
        ls_accno_r-option = 'EQ' .
      endif .
      ls_accno_r-low = ls_t018-accno .

      call function 'CONVERSION_EXIT_ALPHA_INPUT'
        exporting
          input  = ls_accno_r-low
        importing
          output = ls_accno_r-low.

      append ls_accno_r to lr_accno .

    endloop .

    if lr_accno[] is not initial .
      delete t_kdacc where accno in lr_accno .  "#EC CI_STDSEQ
    endif .
***    loop at t_kdacc .
***      read table lt_t018 with key stcd2 = t_kdacc-stcd2 .
***      if sy-subrc eq 0 . delete t_kdacc where stcd2 eq lt_t018-stcd2 . endif .
***    endloop .

"    perform user_exit_update_vend_data(zem_p000) . "#EC PF_TAB_CAT


*    EK SEÇİM PARAMETRELERİ

    if lv_addparam = 'X'.
      sort t_kdacc by accno   .

      loop at t_kdacc  into ls_acc.
        collect ls_acc into lt_acc2.
      endloop.
      loop at lt_acc2 into ls_acc .
        if ( lv_addmin is not initial and  ls_acc-netwr < lv_addmin ) or ( lv_addmax is not initial and ls_acc-netwr > lv_addmax ). "#EC CI_STDSEQ
          delete t_kdacc  where accno = ls_acc-accno. "#EC CI_STDSEQ
        endif.

      endloop  .
    endif.



    sort t_kdacc by accno odk .

    check i_mstat is not initial .

    case i_mstat .
      when '9'    .
        delete t_kdacc where statu ne i_mstat "#EC CI_STDSEQ
                       and   statu ne '4' .
      when '1'.
        delete t_kdacc where statu ne i_mstat "#EC CI_STDSEQ
                       and   statu ne '7' .
      when others .
        delete t_kdacc where statu ne i_mstat.  "#EC CI_STDSEQ
    endcase .

  elseif i_detail eq 'X'.

    if i_oitms eq 'X'.

      "Standart kalem seçilmemiş ise
      if i_sitms ne 'X'.
        delete lt_items where sp_gl_ind is initial. "#EC CI_STDSEQ
      endif.

      if lv_umscn gt 0.

        loop at i_umskz into ls_umskz.

          move-corresponding ls_umskz to lr_umskz.
          translate lr_umskz-option to upper case.
          translate lr_umskz-sign   to upper case.
          append lr_umskz.

        endloop.

        if i_umscs eq 'X'.

          loop at lt_items into ls_items where sp_gl_ind not in lr_umskz. "#EC CI_STDSEQ

            if ls_items-sp_gl_ind is not initial.
              delete lt_items index sy-tabix.
            endif.

          endloop.

        elseif i_umscs ne 'X'.

          loop at lt_items into ls_items where sp_gl_ind in lr_umskz. "#EC CI_STDSEQ

            delete lt_items index sy-tabix.

          endloop.

        endif.

        append lines of lt_items to t_items.

      elseif lv_umscn eq 0.

        if i_umscs eq 'X'.

          append lines of lt_items to t_items.

        else.

          loop at lt_items into ls_items where sp_gl_ind is not initial.  "#EC CI_STDSEQ

            delete lt_items index sy-tabix.

          endloop.

          append lines of lt_items to t_items.

        endif.

      endif.


    elseif i_oitms ne 'X'.

      delete lt_items where sp_gl_ind is not initial. "#EC CI_STDSEQ
      append lines of lt_items to t_items.
    endif.

  endif.

lv_parnr4 = lv_parnr2 .
 lv_parnr2 = lv_parnr4.
endfunction.


