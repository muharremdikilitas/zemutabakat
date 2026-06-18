define sifirbakiyekontrol .

  clear:lt_t003,&4 .

  select * from zem_t003 into corresponding fields of table lt_t003 "#EC CI_ALL_FIELDS_NEEDED
        where formn = ( select  max( formn ) from zem_t003 where bukrs  = &1    and
                                                                 mtype  = &2    and
                                                                 accno  = &3  ) and
              seqno = ( select  max( seqno ) from zem_t003
                          where  formn = ( select  max( formn ) from zem_t003 where bukrs  = &1 and
                                                                                    mtype  = &2 and
                                                                                    accno  = &3     )
                      ).


  loop at lt_t003 TRANSPORTING NO FIELDS where netwr ne '0.00'. "#EC CI_STDSEQ
    &4 = 'X'.
    exit.
  endloop.

end-of-definition .



function zem_f001_25.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(I_KUNNR) TYPE  ZEM_TT001 OPTIONAL
*"     VALUE(I_UMSKZ) TYPE  ZEM_TT016 OPTIONAL
*"     VALUE(I_BLART) TYPE  ZEM_TT027 OPTIONAL
*"     VALUE(I_KDATE) LIKE  BAPI3007-KEY_DATE OPTIONAL
*"     VALUE(I_KDAT1) LIKE  BAPI3007-FROM_DATE OPTIONAL
*"     VALUE(I_KDAT2) LIKE  BAPI3007-TO_DATE OPTIONAL
*"     VALUE(I_MSTAT) TYPE  ZEM_DE_006 OPTIONAL
*"     VALUE(I_ALLDOC) TYPE  XFELD OPTIONAL
*"     VALUE(I_DETAIL) TYPE  XFELD OPTIONAL
*"     VALUE(I_SPRAS) TYPE  LANGU OPTIONAL
*"     VALUE(I_UMSCS) TYPE  XFELD OPTIONAL
*"     VALUE(I_BLRCS) TYPE  XFELD OPTIONAL
*"     VALUE(I_ITMCS) TYPE  XFELD OPTIONAL
*"     VALUE(I_SITMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_OITMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_SATITEMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_MSTATUS) TYPE  CHAR2 OPTIONAL
*"     VALUE(I_GSBER) TYPE  GSBER OPTIONAL
*"     VALUE(I_SECTOR) TYPE  STRING OPTIONAL
*"     VALUE(I_NETBK) TYPE  ZEM_T005-NETBK OPTIONAL
*"     VALUE(T_FIELDS) TYPE  TIHTTPNVP OPTIONAL
*"     VALUE(I_DENETIM) TYPE  CHAR1 OPTIONAL
*"     VALUE(I_BPIDVKN) TYPE  ZEM_TT012 OPTIONAL
*"     VALUE(I_BPID) TYPE  CHAR1 OPTIONAL
*"  EXPORTING
*"     REFERENCE(T_ITEMS) TYPE  ZEM_TT021
*"     VALUE(E_WARNING) TYPE  CHAR1
*"  TABLES
*"      T_KDACC TYPE  ZEM_TT017
*"      T_TOPLAM TYPE  ZEM_TT032 OPTIONAL
*"----------------------------------------------------------------------

  types :begin of ty_temp_kan1 ,
           kunnr    type kunnr,
           stcd2    type c length 11,
           stcd3    type c length 18,
           a1_sperr type c length 1,
           a1_loevm type c length 1,
           b1_sperr type c length 1,
           b1_loevm type c length 1,
         end of ty_temp_kan1.

  types : begin of ty_t015_bpid,
            accno type zem_t015-accno,
            email type zem_t015-email,
          end of ty_t015_bpid.

  ranges: lr_umskz for umskz,
          lr_brsch for brsch.
"          lr_kunnr for kunnr.
"          lr_blart for blart.

  types:BEGIN OF tt_kunnr_sel,
    accno type zem_t017-ACCNO,
    kunnr type kunnr,
    end of tt_kunnr_sel.


  data : lt_ty_temp_kan1    type standard table of ty_temp_kan1,
         ls_ty_temp_kan1    type ty_temp_kan1,
         lt_accno        type standard table of ty_temp_kan1,
         ls_accno        type ty_temp_kan1,
         lv_upb_typ      type waers,
         lv_addyear      type c,
         lv_addzero      type c,
         lv_addzero_proc type c,
"         ls_knaa1        type kna1,
         lv_accno        type kunnr,
"         lv_lifnr        type lifnr,
"         lv_umskz        type umskz,
         ls_items        type bapi3007_2,
         ls_blitems        type bapi3007_2,
         lt_blitems        type table of bapi3007_2,
         llt_blitems       type table of bapi3008_2,
         lls_blitems       type  bapi3008_2,
         lt_items        type table of bapi3007_2,
         lt_items2       type table of bapi3007_2,
         ls_return        like bapireturn,
         lt_return       like table of ls_return,
         ls_kunnr        type zem_s001,
         ls_umskz        type zem_s016,
         lv_lhigh        type i,
         lv_llow         type i,
         lv_count        type i,
         ls_acc          type zem_s017,
         lt_acc2         type standard table of zem_s017,
        " ls_wacc         type zem_s017,
"         lt_acc          type zem_tt017,
         lv_seqno        type seqno,
         lv_umscn        type i,
         "lv_cnums        type i,
"         lv_loop         type xfeld,
         lv_budat(10)    type c,
         lv_stcd2        type c length 11,
"         lv_stcd3        type c length 18,
         lv_kdate(8)     type c,
         lv_ocount       type i,
         lv_tcount       type i,
         ls_fields       type ihttpnvp,
         lv_lifnr2       type lifnr,
         lt_kunnr        type  table of tt_kunnr_sel,
        " ls_kunnr         type LT_KUNNR_SEL,
         lt_split        type table of string,
         ls_split        type string,
         lt_zfica_list   type zem_tt042,
         ls_zfica_list   type line of zem_tt042,
         lv_xfeld        type xfeld,
         lv_type         type char2,
         lv_key_date     type sydats,
         lv_subitem      type c,
         lt_tcvknt       type zem_tt037,
        " lv_tcvkn        type zem_se044,
         begin of ls_subitems,
           domvalue_l type c length 10,
           ddtext     type c length 60,
         end of ls_subitems,
         lv_subitems like standard table of ls_subitems,
         lv_ty_tabix_sub(2) type c,
         lv_sub_string   type string,
         lt_gpart        type zem_tt038,
         lv_mtype        type zem_de_002,
         ls_gpart        type line of zem_tt038.

  data : begin of lty_kunnr occurs 0,
           stcd2        type c length 11,
           accno        type kunnr,
           name1        type text100,
           lt_t015_bpid type zem_t015,
           land1        like land1,
         end   of lty_kunnr             .



  data : begin of lt_kunnrbuf occurs 0 ,
           stcd2 type c length 11,
           kunnr type kunnr,
           name1 type text100,
           land1 like land1,
         end   of lt_kunnrbuf          .

*  data : begin of lt_umskz occurs 0 ,
*           umskz type umskz,
*         end of lt_umskz               .

*  data : begin of lt_t074u occurs 0    ,
*           umskz type umskz,
*         end of lt_t074u             .

  data : lv_addparam     type c,
         lv_addmounth(2) type c,
         lv_addmove      type c,
         lv_loevm        type c,
         lv_sperr        type c,
         lv_carialacak   type c,
         lt_t003_accno   type standard table of zem_t003-accno,
         lt_t003         type standard table of zem_t003,
        " ls_t003         type zem_t003,
         ls_t003_accno   type zem_t003-accno,
         lv_clvkn        type char1,
         lv_addmax       type zem_t003-netwr,
         lv_addmin       type zem_t003-netwr,
    "     ls_t005         type zem_t005,

         lt_t015_bpid    type standard table of ty_t015_bpid,
         ls_t015_bpid    type ty_t015_bpid.


 " select single * into ls_t005 from zem_t005 where bukrs = i_bukrs. "#EC CI_ALL_FIELDS_NEEDED


  select currency from i_companycode into lv_upb_typ up to 1 rows where companycode = i_bukrs.
  endselect.

  if lv_upb_typ is initial.
    lv_upb_typ = 'TRY'.
  endif.


  split i_sector  at ','  into table lt_split.

  describe table lt_split lines lv_count.

  data lt_t058    type table of zem_t058 with header line .
  data lt_blitems2 type table of bapi3007_2 .

*  select * from zem_t058 into table lt_t058 "#EC CI_ALL_FIELDS_NEEDED
*    where bukrs eq i_bukrs .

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

  clear:ls_fields. read table t_fields into ls_fields with key name = 'vkncol'     binary search. lv_clvkn    = ls_fields-value.
  clear:ls_fields. read table t_fields into ls_fields with key name = 'loevm'      binary search. lv_loevm    = ls_fields-value.
  clear:ls_fields. read table t_fields into ls_fields with key name = 'sperr'      binary search. lv_sperr    = ls_fields-value.
  clear:ls_fields. read table t_fields into ls_fields with key name = 'carialacak' binary search. lv_carialacak = ls_fields-value.


  ranges :lr_pafkt for zem_t015-pafkt.
  lr_pafkt-sign = 'I'.
  lr_pafkt-option = 'EQ'.
  lr_pafkt-low = '99'.
  append lr_pafkt.


  lv_mtype = '01'.
  if i_denetim eq 1.
    lv_mtype = '06'.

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


  clear: ls_fields. read table t_fields into ls_fields with key name = 'subitem' binary search.
  if  ls_fields-value is not initial.
    lv_subitem = 'X'.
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

  data : lt_t018 type TABLE OF zem_t018  ,
        ls_t018 type  zem_t018 .

  lt_kunnr[] = i_kunnr .
  loop at lt_kunnr into ls_kunnr .

    translate ls_kunnr-sign   to upper case .
    translate ls_kunnr-option to upper case .

    if ls_kunnr-low+0(1)  ca '0123456789' .
      unpack ls_kunnr-low  to ls_kunnr-low  .
    endif .
    if ls_kunnr-high+0(1) ca '0123456789' .
      unpack ls_kunnr-high to ls_kunnr-high .
    endif .

    modify lt_kunnr from ls_kunnr .

  endloop .

  if i_alldoc ne 'X'.

    select a1~taxnumber2 as stcd2
           a1~customer as kunnr
           a1~customername as name1
           a1~country as land1
      into corresponding fields of table lt_kunnrbuf from i_customer as a1
                                                      inner join zem_t017 as b1
                                                              on a1~customer eq b1~accno
                                                           where b1~cares eq sy-uname
                                                             and b1~btype eq 'D'
                                                             and a1~industry in @lr_brsch
                                                             and b1~companycode eq @i_bukrs.

  endif.

  sort lt_kunnrbuf by kunnr.

"  perform user_exit_additional_data(zem_p000) "tables lt_kunnr using  'D' .     "#EC PF_TAB_CAT
*  gelen kunnr sektore ilişkilendiriyor
.
  describe table lt_kunnr lines lv_count.
  describe table i_umskz lines lv_umscn.

  if i_itmcs eq 'X'.
    lv_kdate = i_kdate. date lv_kdate lv_budat.
  else.
    lv_kdate = i_kdat2. date lv_kdate lv_budat.
  endif.

  e_warning = '0'.
  if lv_count gt 0.

    loop at lt_kunnr into ls_kunnr.

      translate ls_kunnr-option to upper case.

      if ls_kunnr-high is not initial and ls_kunnr-option eq 'BT'.

        lv_lhigh = ls_kunnr-high.
        lv_llow  = ls_kunnr-low.

        lv_count = lv_lhigh - lv_llow + 1.

        do lv_count times.

          lv_accno = lv_llow.

          call function 'CONVERSION_EXIT_ALPHA_INPUT'
            exporting
              input  = lv_accno
            importing
              output = lv_accno.



          if lv_clvkn = 'X'.

            sort lt_accno by kunnr.
            read table lt_accno into ls_accno with key kunnr = lv_accno binary search.

            if sy-subrc ne 0.
              clear:lv_stcd2.
              select single taxnumber2 from i_customer into lv_stcd2 where  customer = lv_accno.

              if sy-subrc eq 0 and lv_stcd2 is not initial.
              select a1~customer as kunnr
                       a1~taxnumber2 as stcd2
                       a1~taxnumber3 as stcd3
                       a1~postingisblocked as a1_sperr
                       a1~deletionindicator as a1_loevm
                       b1~physicalinventoryblockind as b1_sperr
                       b1~deletionindicator as b1_loevm   into corresponding fields of table lt_ty_temp_kan1  from i_customer  as a1
                                                                                            inner join i_customercompany as b1 on b1~customer = a1~customer
                                                                                                               where a1~taxnumber2 = @lv_stcd2
                                                                                                                    and a1~industry in @lr_brsch and b1~companycode eq @i_bukrs.

              endif.


            endif.


          else.

            select a1~customer as kunnr
                   a1~taxnumber2 as stcd2
                   a1~taxnumber3 as stcd3
                   a1~postingisblocked as a1_sperr
                   a1~deletionindicator as a1_loevm
                   b1~physicalinventoryblockind as b1_sperr
                   b1~deletionindicator as b1_loevm   into corresponding fields of table lt_ty_temp_kan1  from i_customer  as a1
                                                                    inner join i_customercompany as b1 on b1~customer = a1~customer
                                                                                       where a1~customer = @lv_accno
                                                                                            and a1~industry in @lr_brsch and b1~companycode eq @i_bukrs.

          endif.


          if lv_loevm ne 'X'.
            delete lt_ty_temp_kan1 where b1_loevm = 'X' or a1_loevm = 'X'. "#EC CI_STDSEQ
          endif.


          if lt_ty_temp_kan1 is initial.
            e_warning = '4'.
          endif.


          if lv_sperr ne 'X'.
            delete lt_ty_temp_kan1 where b1_sperr = 'X' or a1_sperr = 'X'. "#EC CI_STDSEQ
          endif.


          if lt_ty_temp_kan1 is initial.
            e_warning = '3'.
          endif.


          loop at lt_ty_temp_kan1 into ls_ty_temp_kan1.
*          if sy-subrc = 0.
            ls_accno-kunnr = ls_ty_temp_kan1-kunnr.append ls_accno to lt_accno.

            if i_alldoc eq 'X'.
              lv_xfeld = 'X'.
            else.
              read table lt_kunnrbuf with key kunnr = ls_ty_temp_kan1-kunnr binary search.
              if sy-subrc eq 0.
                lv_xfeld = 'X'.
              else.
                lv_xfeld = ''.
              endif.
            endif.
            if lv_xfeld eq 'X'.
              if i_itmcs eq 'X'.


                call function 'BAPI_AR_ACC_GETOPENITEMS'
                  exporting
                    companycode = i_bukrs
                    customer    = ls_ty_temp_kan1-kunnr
                    keydate     = i_kdate
                    noteditems  = ' '
                  importing
                    return      = ls_return
                  tables
                    lineitems   = lt_blitems.

                loop at lt_t058 .
                  clear lt_blitems2[] .
                  if lt_t058-rfcdest is initial .
*                    call function 'BAPI_AR_ACC_GETOPENITEMS'
*                      exporting
*                        companycode = lt_t058-obukr
*                        customer    = ls_ty_temp_kan1-kunnr
*                        keydate     = i_kdate
*                        noteditems  = ' '
*                      importing
*                        return      = ls_return
*                      tables
*                        lineitems   = lt_blitems2.
                  else .
*                    call function 'ZBAPI_AR_ACC_GETOPENITEMS' destination lt_t058-rfcdest
*                      exporting
*                        companycode = lt_t058-obukr
*                        stcd2       = ls_ty_temp_kan1-stcd2
*                        keydate     = i_kdate
*                        noteditems  = ' '
*                      importing
*                        return      = ls_return
*                      tables
*                        lineitems   = lt_blitems2.
                  endif .

                  append lines of lt_blitems2 to lt_blitems .
                endloop .

              else.

                call function 'BAPI_AR_ACC_GETSTATEMENT'
                  exporting
                    companycode = i_bukrs
                    customer    = ls_ty_temp_kan1-kunnr
                    date_from   = i_kdat1
                    date_to     = i_kdat2
                    noteditems  = ' '
                  importing
                    return      = ls_return
                  tables
                    lineitems   = lt_blitems.
              endif.


              if i_gsber is not initial .
                delete lt_blitems where bus_area ne i_gsber . "#EC CI_STDSEQ
              endif .
              " Tüm Carileri ve Açık Kalemleri Seçtiyse 0'lı bakiyeler gelsin
              describe table lt_blitems lines lv_tcount.
              loop at lt_blitems into ls_blitems where sp_gl_ind is not initial. "#EC CI_STDSEQ
                add 1 to lv_ocount.
              endloop.

              clear: ls_blitems.

              if lv_addzero = 't' and  lt_blitems[] is initial.
                sifirbakiyekontrol i_bukrs '01' ls_ty_temp_kan1-kunnr lv_addzero_proc.
              else.
                lv_addzero_proc = 'X'.
              endif.

          if lt_return is not INITIAL.
            endif.

              if ( lt_blitems[] is initial or ( lv_tcount eq lv_ocount ) ) and i_itmcs eq 'X' and  lv_addzero_proc eq 'X'. " and i_mstatus eq '01'.
                ls_blitems-comp_code   = i_bukrs.
                ls_blitems-customer    = ls_ty_temp_kan1-kunnr.
                ls_blitems-currency    = lv_upb_typ.
                ls_blitems-loc_currcy  = lv_upb_typ.
                ls_blitems-db_cr_ind   = 'S'.
                ls_blitems-lc_amount   = conv #( 0 ).
                ls_blitems-amt_doccur  = conv #( 0 ).
                append ls_blitems to lt_blitems. clear ls_blitems.
              endif.
              append: ls_return to lt_return.
              loop at lt_blitems into ls_blitems.
                ls_blitems-customer = lv_accno.modify lt_blitems from ls_blitems.
              endloop.
              append lines of lt_blitems to lt_items.
              clear: lv_ocount, lv_tcount.
            endif.
*          endif .
          endloop.

          add 1 to lv_llow.
          clear : lt_blitems, ls_return, ls_ty_temp_kan1.

        enddo.

        lv_xfeld = ''.

      elseif ls_kunnr-high is initial and ls_kunnr-option eq 'EQ'.
        lv_accno = ls_kunnr-low.
        call function 'CONVERSION_EXIT_ALPHA_INPUT'
          exporting
            input  = lv_accno
          importing
            output = lv_accno.

*        select * into ls_knaa1 up to 1 rows  from kna1 where kunnr = lv_accno and a1~industry in @lr_brsch. endselect.


        if lv_clvkn = 'X'.

          sort lt_accno by kunnr. "#EC CI_SORTLOOP
          read table lt_accno into ls_accno with key kunnr = lv_accno binary search.

          if sy-subrc ne 0.

            clear:lv_stcd2.
            select single taxnumber2 from i_customer into lv_stcd2 where  customer = lv_accno.

            if sy-subrc eq 0 and lv_stcd2 is not initial.
              select a1~customer as kunnr
                     a1~taxnumber2 as stcd2
                     a1~taxnumber3 as stcd3
                     a1~postingisblocked as a1_sperr
                     a1~deletionindicator as a1_loevm
                     b1~physicalinventoryblockind as b1_sperr
                     b1~deletionindicator as b1_loevm   into corresponding fields of table lt_ty_temp_kan1  from i_customer  as a1
                                                                                          inner join i_customercompany as b1 on b1~customer = a1~customer
                                                                                                             where a1~taxnumber2 = @lv_stcd2
                                                                                                                  and a1~industry in @lr_brsch and b1~companycode eq @i_bukrs.

            endif.

          endif.


        else.

          select a1~customer           as kunnr,
                 a1~taxnumber2         as stcd2,
                 a1~taxnumber3         as stcd3,
                 a1~postingisblocked   as a1_sperr,
                 a1~deletionindicator  as a1_loevm,
                 b1~physicalinventoryblockind   as b1_sperr,
                 b1~deletionindicator  as b1_loevm
            from i_customer as a1
            inner join i_customercompany as b1
              on b1~customer = a1~customer
            where a1~customer = @lv_accno
              and a1~industry in @lr_brsch
              and b1~companycode eq @i_bukrs
            into corresponding fields of table @lt_ty_temp_kan1.

        endif.

        if lv_loevm ne 'X'.
          delete lt_ty_temp_kan1 where b1_loevm = 'X' or a1_loevm = 'X'. "#EC CI_STDSEQ
        endif.
        if lt_ty_temp_kan1 is initial.
          e_warning = '4'.
        endif.
        if lv_sperr ne 'X'.
          delete lt_ty_temp_kan1 where b1_sperr = 'X' or a1_sperr = 'X'. "#EC CI_STDSEQ
        endif.
        if lt_ty_temp_kan1 is initial.
          e_warning = '3'.
        endif.
*        if sy-subrc = 0.
        loop at lt_ty_temp_kan1 into ls_ty_temp_kan1.

          ls_accno-kunnr = ls_ty_temp_kan1-kunnr.
          append ls_accno to lt_accno.

          if i_alldoc eq 'X'.
            lv_xfeld = 'X'.
          else.
            read table lt_kunnrbuf with key kunnr = ls_ty_temp_kan1-kunnr. "#EC CI_STDSEQ
            if sy-subrc eq 0.
              lv_xfeld = 'X'.
            else.
              lv_xfeld = ''.
            endif.
          endif.

          if lv_xfeld eq 'X'.


            if i_itmcs eq 'X'.

              call function 'BAPI_AR_ACC_GETOPENITEMS'
                exporting
                  companycode = i_bukrs
                  customer    = ls_ty_temp_kan1-kunnr
                  keydate     = i_kdate
                  noteditems  = ' '
                importing
                  return      = ls_return
                tables
                  lineitems   = lt_blitems.

              loop at lt_t058 .
                clear lt_blitems2[] .
                if lt_t058-rfcdest is initial .
*                  call function 'BAPI_AR_ACC_GETOPENITEMS'
*                    exporting
*                      companycode = lt_t058-obukr
*                      customer    = ls_ty_temp_kan1-kunnr
*                      keydate     = i_kdate
*                      noteditems  = ' '
*                    importing
*                      return      = ls_return
*                    tables
*                      lineitems   = lt_blitems2.
                else .
*                  call function 'ZBAPI_AR_ACC_GETOPENITEMS' destination lt_t058-rfcdest
*                    exporting
*                      companycode = lt_t058-obukr
*                      stcd2       = ls_ty_temp_kan1-stcd2
*                      keydate     = i_kdate
*                      noteditems  = ' '
*                    importing
*                      return      = ls_return
*                    tables
*                      lineitems   = lt_blitems2.
                endif .

                append lines of lt_blitems2 to lt_blitems .
              endloop .

              if i_alldoc eq 'X' and i_satitems  eq 'X' and i_detail eq 'X'.





                select single supplier
                  from i_customer
                  where customer = @ls_ty_temp_kan1-kunnr
                  into @lv_lifnr2.
                call function 'BAPI_AP_ACC_GETOPENITEMS'
                  exporting
                    companycode = i_bukrs
                    vendor      = lv_lifnr2
                    keydate     = i_kdate
                    noteditems  = ' '
                  importing
                    return      = ls_return
                  tables
                    lineitems   = llt_blitems.



  FIELD-SYMBOLS:
  <fs_source> TYPE any,
  <fs_target> TYPE any.

LOOP AT llt_blitems INTO lls_blitems.
  CLEAR ls_blitems.

  " Dinamik olarak tüm alanları kopyala
  DO.
    ASSIGN COMPONENT sy-index OF STRUCTURE lls_blitems TO <fs_source>.
    ASSIGN COMPONENT sy-index OF STRUCTURE ls_blitems TO <fs_target>.
    IF sy-subrc <> 0.
      EXIT.
    ENDIF.
    <fs_target> = <fs_source>.
  ENDDO.

  " Ek alanı manuel ekle
  ls_blitems-customer = ls_ty_temp_kan1-kunnr.

  APPEND ls_blitems TO lt_blitems.
ENDLOOP.

              endif.
              if  i_alldoc eq 'X' and lv_subitem  eq 'X' and i_detail eq 'X'.

                ls_gpart-sign = 'I'.
                ls_gpart-low = ls_ty_temp_kan1-kunnr.
                ls_gpart-option = 'EQ'.
                append ls_gpart to lt_gpart.

                lv_key_date = i_kdate.
                if i_kdate = 00000000.
                  lv_key_date = i_kdat2.
                endif.

                call function 'ZEM_F001_46'
                  exporting
                    i_date   = lv_key_date
                    i_gpart  = lt_gpart
                    i_tcvkn  = lt_tcvknt
                    i_augst  = i_itmcs
                    i_sirkod = i_bukrs
                    i_type   = '00'
                  changing
                    lt_items = lt_zfica_list.

                loop at lt_zfica_list into ls_zfica_list.

                  move :  ls_zfica_list-gpart  to  ls_blitems-customer,

                          ls_zfica_list-bldat  to  ls_blitems-doc_date,
                          ls_zfica_list-bldat  to  ls_blitems-pstng_date,
                          ls_zfica_list-erdat  to  ls_blitems-entry_date,

                          ls_zfica_list-waers  to  ls_blitems-currency,
                          ls_zfica_list-blart  to  ls_blitems-doc_type,

                          ls_zfica_list-waers  to  ls_blitems-loc_currcy,
                          'ISU'                to  ls_blitems-bus_area,
                          i_bukrs              to  ls_blitems-comp_code ,
                          ls_zfica_list-xblnr  to  ls_blitems-ref_doc_no,
                          ls_zfica_list-opbel  to  ls_blitems-ref_key_1 .


                  ls_blitems-db_cr_ind  = 'S'  .
                  ls_blitems-amt_doccur = ls_zfica_list-betrh .
                  ls_blitems-lc_amount  = ls_zfica_list-betrh .

                  if ls_blitems-lc_amount le 0 .
                    ls_blitems-amt_doccur = ls_blitems-amt_doccur * -1 .
                    ls_blitems-lc_amount  = ls_blitems-lc_amount  * -1 .
                    ls_blitems-db_cr_ind  = 'H' .
                  endif .
                  append ls_blitems to lt_blitems.clear:ls_blitems.

                endloop.

                select value_low as domvalue_l,
                       text as ddtext
                  from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DO_115' ) where language   = 'T'
                  into corresponding fields of table @lv_subitems.

                loop at  lv_subitems into ls_subitems.

                  if LS_SUBITEMS is INITIAL.
                    endif.


                  lv_ty_tabix_sub = sy-tabix.
                  lv_ty_tabix_sub = lv_ty_tabix_sub - 1 .

                  concatenate 'subitemlist[' lv_ty_tabix_sub '][val]' into lv_sub_string.
                  clear: ls_fields.
                  read table t_fields into ls_fields with key name = lv_sub_string binary search.

                  if  ls_fields-value is not initial.

                    lv_type  = ls_fields-value.
                    call function 'ZEM_F001_46'
                      exporting
                        i_date   = lv_key_date
                        i_gpart  = lt_gpart
                        i_tcvkn  = lt_tcvknt
                        i_augst  = i_itmcs
                        i_type   = lv_type
                      changing
                        lt_items = lt_zfica_list.


                    loop at lt_zfica_list into ls_zfica_list.

                      move :  ls_zfica_list-gpart  to  ls_blitems-customer,

                              ls_zfica_list-bldat  to  ls_blitems-doc_date,
                              ls_zfica_list-bldat  to  ls_blitems-pstng_date,
                              ls_zfica_list-erdat  to  ls_blitems-entry_date,

                              ls_zfica_list-waers  to  ls_blitems-currency,
                              ls_zfica_list-blart  to  ls_blitems-doc_type,

                              ls_zfica_list-waers  to  ls_blitems-loc_currcy,
                              'ISU'                to  ls_blitems-bus_area,
                              i_bukrs              to  ls_blitems-comp_code ,
                              ls_zfica_list-xblnr  to  ls_blitems-ref_doc_no,
                              ls_zfica_list-opbel  to  ls_blitems-ref_key_1 .

                      ls_blitems-db_cr_ind  = 'S'  .
                      ls_blitems-amt_doccur = ls_zfica_list-betrh .
                      ls_blitems-lc_amount  = ls_zfica_list-betrh .

                      if ls_blitems-lc_amount le 0 .
                        ls_blitems-amt_doccur = ls_blitems-amt_doccur * -1 .
                        ls_blitems-lc_amount  = ls_blitems-lc_amount  * -1 .
                        ls_blitems-db_cr_ind  = 'H' .
                      endif .

                      append ls_blitems to lt_blitems.clear:ls_blitems.
                    endloop.
                  endif.
                endloop.
              endif.

            else.

              call function 'BAPI_AR_ACC_GETSTATEMENT'
                exporting
                  companycode = i_bukrs
                  customer    = ls_ty_temp_kan1-kunnr
                  date_from   = i_kdat1
                  date_to     = i_kdat2
                  noteditems  = ' '
                importing
                  return      = ls_return
                tables
                  lineitems   = lt_blitems.


              if i_alldoc eq 'X' and i_satitems  eq 'X' and i_detail eq 'X'.




                select single supplier, taxnumber2
                  from i_customer
                  where customer = @ls_ty_temp_kan1-kunnr
                  into (@lv_lifnr2, @lv_stcd2).
                call function 'BAPI_AP_ACC_GETSTATEMENT'
                  exporting
                    companycode = i_bukrs
                    vendor      = lv_lifnr2
                    date_from   = i_kdat1
                    date_to     = i_kdat2
                    noteditems  = ' '
                  importing
                    return      = ls_return
                  tables
                    lineitems   = llt_blitems.

clear:
  <fs_source> ,<fs_target> .

LOOP AT llt_blitems INTO lls_blitems.
  CLEAR ls_blitems.

  " Dinamik olarak tüm alanları kopyala
  DO.
    ASSIGN COMPONENT sy-index OF STRUCTURE lls_blitems TO <fs_source>.
    ASSIGN COMPONENT sy-index OF STRUCTURE ls_blitems TO <fs_target>.
    IF sy-subrc <> 0.
      EXIT.
    ENDIF.
    <fs_target> = <fs_source>.
  ENDDO.

  " Ek alanı manuel ekle
  ls_blitems-customer = ls_ty_temp_kan1-kunnr.

  APPEND ls_blitems TO lt_blitems.
ENDLOOP.
endif.

              if  i_alldoc eq 'X' and lv_subitem  eq 'X' and i_detail eq 'X'.

                ls_gpart-sign = 'I'.
                ls_gpart-low = ls_ty_temp_kan1-kunnr.
                ls_gpart-option = 'EQ'.
                append ls_gpart to lt_gpart.

                lv_key_date = i_kdate.
                if i_kdate = 00000000.
                  lv_key_date = i_kdat2.
                endif.


                call function 'ZEM_F001_46'
                  exporting
                    i_date   = lv_key_date
                    i_gpart  = lt_gpart
                    i_tcvkn  = lt_tcvknt
                    i_augst  = i_itmcs
                    i_sirkod = i_bukrs
                    i_type   = '00'
                  changing
                    lt_items = lt_zfica_list.

                loop at lt_zfica_list into ls_zfica_list.

                  move :  ls_zfica_list-gpart  to  ls_blitems-customer,

                          ls_zfica_list-bldat  to  ls_blitems-doc_date,
                          ls_zfica_list-bldat  to  ls_blitems-pstng_date,
                          ls_zfica_list-erdat  to  ls_blitems-entry_date,

                          ls_zfica_list-waers  to  ls_blitems-currency,
                          ls_zfica_list-blart  to  ls_blitems-doc_type,

                          ls_zfica_list-waers  to  ls_blitems-loc_currcy,
                          'ISU'                to  ls_blitems-bus_area,
                          i_bukrs              to  ls_blitems-comp_code ,
                          ls_zfica_list-xblnr  to  ls_blitems-ref_doc_no,
                          ls_zfica_list-opbel  to  ls_blitems-ref_key_1 .

                  ls_blitems-db_cr_ind  = 'S'  .
                  ls_blitems-amt_doccur = ls_zfica_list-betrh .
                  ls_blitems-lc_amount  = ls_zfica_list-betrh .

                  if ls_blitems-lc_amount le 0 .
                    ls_blitems-amt_doccur = ls_blitems-amt_doccur * -1 .
                    ls_blitems-lc_amount  = ls_blitems-lc_amount  * -1 .
                    ls_blitems-db_cr_ind  = 'H' .
                  endif .
                  append ls_blitems to lt_blitems.clear:ls_blitems.

                endloop.

                select value_low as domvalue_l,
                       text as ddtext
                  from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DO_115' ) where language   = 'T'
                  into corresponding fields of table @lv_subitems.

                loop at  lv_subitems into ls_subitems.

                  lv_ty_tabix_sub = sy-tabix.
                  lv_ty_tabix_sub = lv_ty_tabix_sub - 1 .

                  concatenate 'subitemlist[' lv_ty_tabix_sub '][val]' into lv_sub_string.
                  clear: ls_fields.
                  read table t_fields into ls_fields with key name = lv_sub_string binary search.

                  if  ls_fields-value is not initial.

                    lv_type  = ls_fields-value.
                    call function 'ZEM_F001_46'
                      exporting
                        i_date   = lv_key_date
                        i_gpart  = lt_gpart
                        i_tcvkn  = lt_tcvknt
                        i_augst  = i_itmcs
                        i_type   = lv_type
                      changing
                        lt_items = lt_zfica_list.

                    loop at lt_zfica_list into ls_zfica_list.

                      move :  ls_zfica_list-gpart  to  ls_blitems-customer,

                              ls_zfica_list-bldat  to  ls_blitems-doc_date,
                              ls_zfica_list-bldat  to  ls_blitems-pstng_date,
                              ls_zfica_list-erdat  to  ls_blitems-entry_date,

                              ls_zfica_list-waers  to  ls_blitems-currency,
                              ls_zfica_list-blart  to  ls_blitems-doc_type,

                              ls_zfica_list-waers  to  ls_blitems-loc_currcy,
                              'ISU'                to  ls_blitems-bus_area,
                              i_bukrs              to  ls_blitems-comp_code ,
                              ls_zfica_list-xblnr  to  ls_blitems-ref_doc_no,
                              ls_zfica_list-opbel  to  ls_blitems-ref_key_1 .

                      ls_blitems-db_cr_ind  = 'S'  .
                      ls_blitems-amt_doccur = ls_zfica_list-betrh .
                      ls_blitems-lc_amount  = ls_zfica_list-betrh .

                      if ls_blitems-lc_amount le 0 .
                        ls_blitems-amt_doccur = ls_blitems-amt_doccur * -1 .
                        ls_blitems-lc_amount  = ls_blitems-lc_amount  * -1 .
                        ls_blitems-db_cr_ind  = 'H' .
                      endif .
                      append ls_blitems to lt_blitems.clear:ls_blitems.

                    endloop.
                  endif.

                endloop.

              endif.

            endif.

            if i_gsber is not initial .
              delete lt_blitems where bus_area ne i_gsber .   "#EC CI_STDSEQ
            endif .

            " Tüm Carileri ve Açık Kalemleri Seçtiyse 0'lı bakiyeler gelsin
            describe table lt_blitems lines lv_tcount.
            loop at lt_blitems into ls_blitems where sp_gl_ind is not initial. "#EC CI_STDSEQ
              add 1 to lv_ocount.
            endloop.
            clear ls_blitems.


            if lv_addzero = 't' and  lt_blitems[] is initial.
              sifirbakiyekontrol i_bukrs '01' ls_ty_temp_kan1-kunnr lv_addzero_proc.

***              clear:lt_t003,ls_t003,lv_addzero_proc .
***
***              select * from zem_t003 into corresponding fields of table lt_t003  where formn = ( select  max( formn ) from zem_t003 where bukrs  = i_bukrs and mtype  = '01' and  accno  = ls_ty_temp_kan1-kunnr  ) and
***                seqno = ( select  max( seqno ) from zem_t003 where  formn = ( select  max( formn ) from zem_t003 where bukrs  = i_bukrs and mtype  = '01' and  accno  = ls_ty_temp_kan1-kunnr  ) ).
***
***
***
****              endselect.
***
***              loop at lt_t003 into ls_t003 where netwr ne '0.00'.
***                lv_addzero_proc = 'X'.
***                break-point.
***              endloop.


            else.
              lv_addzero_proc = 'X'.
            endif.


            if ( lt_blitems[] is initial or ( lv_tcount eq lv_ocount ) ) and i_itmcs eq 'X' and  lv_addzero_proc = 'X'. " and i_mstatus eq '01'.
              ls_blitems-comp_code    = i_bukrs.
              ls_blitems-customer     = ls_ty_temp_kan1-kunnr.
              ls_blitems-currency     = lv_upb_typ.
              ls_blitems-loc_currcy   = lv_upb_typ.
              ls_blitems-db_cr_ind    = 'S'.
              ls_blitems-lc_amount    = conv #( 0 ).
              ls_blitems-amt_doccur   = conv #( 0 ).
              append ls_blitems to lt_blitems. clear ls_blitems.
            endif.

            append: ls_return to lt_return.
            loop at lt_blitems into ls_blitems.
              ls_blitems-customer = lv_accno.modify lt_blitems from ls_blitems.
            endloop.
            append lines of lt_blitems to lt_items.
            clear: lv_ocount, lv_tcount.

          endif.
        endloop.
*        endif.
        lv_xfeld = ''.
        clear : lt_blitems, ls_return, ls_ty_temp_kan1-kunnr.

      endif.

    endloop.

  else.

    if i_alldoc eq 'X'.

*      select * from kna1 into corresponding fields of table lt_kunnr.
      select b1~customer as kunnr
        from i_customercompany as b1
        inner join i_customer as a1
          on a1~customer = b1~customer
        where b1~companycode eq @i_bukrs
          and a1~industry in @lr_brsch
        into corresponding fields of table @gt_knb1.





      sort lt_accno by kunnr.
      loop at gt_knb1.



        if lv_clvkn = 'X'.

          read table lt_accno into ls_accno with key kunnr = gt_knb1-kunnr binary search.

          if sy-subrc ne 0.

            clear:lv_stcd2.
            select single taxnumber2 from i_customer where customer = @gt_knb1-kunnr into @lv_stcd2.

            if sy-subrc eq 0 and lv_stcd2 is not initial.
              select a1~customer          as kunnr
                     a1~taxnumber2        as stcd2
                     a1~taxnumber3        as stcd3
                     a1~postingisblocked as a1_sperr
                     a1~deletionindicator as a1_loevm
                     b1~physicalinventoryblockind as b1_sperr
                     b1~deletionindicator as b1_loevm   into corresponding fields of table lt_ty_temp_kan1  from i_customer as a1
                                                                                          inner join i_customercompany as b1 on b1~customer eq a1~customer
                                                                                            where a1~taxnumber2 = @lv_stcd2
                                                                                                and a1~industry in @lr_brsch and b1~companycode eq @i_bukrs.

            endif.

          endif.


        else.
              select a1~customer          as kunnr
                     a1~taxnumber2        as stcd2
                     a1~taxnumber3        as stcd3
                 a1~postingisblocked as a1_sperr
                 a1~deletionindicator as a1_loevm
                 b1~physicalinventoryblockind as b1_sperr
                 b1~deletionindicator as b1_loevm   into corresponding fields of table lt_ty_temp_kan1  from i_customer as a1
                                                                  inner join i_customercompany as b1 on b1~customer eq a1~customer
                                                                                     where a1~customer = @gt_knb1-kunnr
                                                                                          and a1~industry in @lr_brsch and b1~companycode eq @i_bukrs.

        endif.

        if lv_loevm ne 'X'.
          delete lt_ty_temp_kan1 where b1_loevm = 'X' or a1_loevm = 'X'. "#EC CI_STDSEQ
        endif.
        if lt_ty_temp_kan1 is initial.
          e_warning = '4'.
        endif.
        if lv_sperr ne 'X'.
          delete lt_ty_temp_kan1 where b1_sperr = 'X' or a1_sperr = 'X'. "#EC CI_STDSEQ
        endif.
        if lt_ty_temp_kan1 is initial.
          e_warning = '3'.
        endif.
*        if sy-subrc = 0.
        loop at lt_ty_temp_kan1 into ls_ty_temp_kan1.

          ls_accno-kunnr = ls_ty_temp_kan1-kunnr.
          append ls_accno to lt_accno.


          if i_itmcs eq 'X'.

            call function 'BAPI_AR_ACC_GETOPENITEMS'
              exporting
                companycode = i_bukrs
                customer    = ls_ty_temp_kan1-kunnr
                keydate     = i_kdate
                noteditems  = ' '
              importing
                return      = ls_return
              tables
                lineitems   = lt_blitems.

              loop at lt_t058 .
                clear lt_blitems2[] .
                if lt_t058-rfcdest is initial .
*                  call function 'BAPI_AR_ACC_GETOPENITEMS'
*                    exporting
*                      companycode = lt_t058-obukr
*                      customer    = ls_ty_temp_kan1-kunnr
*                      keydate     = i_kdate
*                      noteditems  = ' '
*                    importing
*                      return      = ls_return
*                    tables
*                      lineitems   = lt_blitems2.
                else .
*                  call function 'ZBAPI_AR_ACC_GETOPENITEMS' destination lt_t058-rfcdest
*                    exporting
*                      companycode = lt_t058-obukr
*                      stcd2       = ls_ty_temp_kan1-stcd2
*                      keydate     = i_kdate
*                      noteditems  = ' '
*                    importing
*                      return      = ls_return
*                    tables
*                      lineitems   = lt_blitems2.
                endif .

                append lines of lt_blitems2 to lt_blitems .
              endloop .

          else.

            call function 'BAPI_AR_ACC_GETSTATEMENT'
              exporting
                companycode = i_bukrs
                customer    = ls_ty_temp_kan1-kunnr
                date_from   = i_kdat1
                date_to     = i_kdat2
                noteditems  = ' '
              importing
                return      = ls_return
              tables
                lineitems   = lt_blitems.

          endif.

          if i_alldoc eq 'X' and i_satitems  eq 'X' and i_detail eq 'X'.

            select single supplier
              from i_customer
              where customer = @lv_accno
              into @lv_lifnr2.
            call function 'BAPI_AP_ACC_GETSTATEMENT'
              exporting
                companycode = i_bukrs
                vendor      = lv_lifnr2
                date_from   = i_kdat1
                date_to     = i_kdat2
                noteditems  = ' '
              importing
                return      = ls_return
              tables
                lineitems   = llt_blitems.

          endif.


 clear: <fs_source> ,  <fs_target> .

LOOP AT llt_blitems INTO lls_blitems.
  CLEAR ls_blitems.

  " Dinamik olarak tüm alanları kopyala
  DO.
    ASSIGN COMPONENT sy-index OF STRUCTURE lls_blitems TO <fs_source>.
    ASSIGN COMPONENT sy-index OF STRUCTURE ls_blitems TO <fs_target>.
    IF sy-subrc <> 0.
      EXIT.
    ENDIF.
    <fs_target> = <fs_source>.
  ENDDO.

  " Ek alanı manuel ekle
  ls_blitems-customer = ls_ty_temp_kan1-kunnr.

  APPEND ls_blitems TO lt_blitems.
ENDLOOP.

          if i_gsber is not initial . delete lt_blitems where bus_area ne i_gsber . endif . "#EC CI_STDSEQ

          " Tüm Carileri ve Açık Kalemleri Seçtiyse 0'lı bakiyeler gelsin
          describe table lt_blitems lines lv_tcount.
          loop at lt_blitems into ls_blitems where sp_gl_ind is not initial. add 1 to lv_ocount. endloop. "#EC CI_STDSEQ
          clear ls_blitems.

          if lv_addzero = 't' and  lt_blitems[] is initial.
            sifirbakiyekontrol i_bukrs '01' ls_ty_temp_kan1-kunnr lv_addzero_proc.
          else.
            lv_addzero_proc = 'X'.
          endif.


          if ( lt_blitems[] is initial or ( lv_tcount eq lv_ocount ) ) and i_itmcs eq 'X' and  lv_addzero_proc = 'X'.. " and i_mstatus eq '01'.
            ls_blitems-comp_code    = i_bukrs.
            ls_blitems-customer     = ls_ty_temp_kan1-kunnr.
            ls_blitems-currency     = lv_upb_typ.
            ls_blitems-loc_currcy   = lv_upb_typ.
            ls_blitems-db_cr_ind    = 'S'.
            ls_blitems-lc_amount    = conv #( 0 ).
            ls_blitems-amt_doccur   = conv #( 0 ).
            append ls_blitems to lt_blitems. clear ls_blitems.
          endif.

          append: ls_return to lt_return.
          loop at lt_blitems into ls_blitems.
            ls_blitems-customer = gt_knb1-kunnr.modify lt_blitems from ls_blitems.
          endloop.
          append lines of lt_blitems to lt_items.
          clear : lt_blitems, ls_return, lv_accno.
          clear: lv_ocount, lv_tcount.

        endloop.
      endloop.

    else.

      select * into corresponding fields of table lt_kunnr from i_customer as a1 "#EC CI_ALL_FIELDS_NEEDED
                                                        inner join zem_t017 as b1
                                                                on a1~customer eq b1~accno
                                                             where b1~cares eq sy-uname
                                                               and b1~btype eq 'D'
                                                               and a1~industry in @lr_brsch
                                                               and b1~companycode eq @i_bukrs.

      sort lt_accno by kunnr.
      loop at lty_kunnr.


        if lv_clvkn = 'X'.

          read table lt_accno into ls_accno with key kunnr = lty_kunnr-accno binary search.

          if sy-subrc ne 0.

            clear:lv_stcd2.
            select single taxnumber2 from i_customer where customer = @lty_kunnr-accno into @lv_stcd2.

            if sy-subrc eq 0 and lv_stcd2 is not initial.
              select a1~customer          as kunnr
                     a1~taxnumber2        as stcd2
                     a1~taxnumber3        as stcd3
                     a1~postingisblocked as a1_sperr
                     a1~deletionindicator as a1_loevm
                     b1~physicalinventoryblockind as b1_sperr
                     b1~deletionindicator as b1_loevm   into corresponding fields of table lt_ty_temp_kan1  from i_customer as a1
                                                                                          inner join i_customercompany as b1 on b1~customer eq a1~customer
                                                                                                             where a1~taxnumber2 = @lv_stcd2
                                                                                                                  and a1~industry in @lr_brsch and b1~companycode eq @i_bukrs.

            endif.
          endif.


        else.

          select a1~customer as kunnr
                 a1~taxnumber2 as stcd2
                 a1~taxnumber3 as stcd3
                 a1~postingisblocked as a1_sperr
                 a1~deletionindicator as a1_loevm
                 b1~physicalinventoryblockind as b1_sperr
                 b1~deletionindicator as b1_loevm   into corresponding fields of table lt_ty_temp_kan1  from i_customer  as a1
                                                                  inner join i_customercompany as b1 on b1~customer = a1~customer
                                                                                     where a1~customer = @lty_kunnr-accno
                                                                                          and a1~industry in @lr_brsch and b1~companycode eq @i_bukrs.

        endif.

        if lv_loevm ne 'X'.
          delete lt_ty_temp_kan1 where b1_loevm = 'X' or a1_loevm = 'X'.   "#EC CI_STDSEQ
        endif.
        if lt_ty_temp_kan1 is initial.
          e_warning = '4'.
        endif.
        if lv_sperr ne 'X'.
          delete lt_ty_temp_kan1 where b1_sperr = 'X' or a1_sperr = 'X'. "#EC CI_STDSEQ
        endif.
        if lt_ty_temp_kan1 is initial.
          e_warning = '3'.
        endif.
*        if sy-subrc = 0.
        loop at lt_ty_temp_kan1 into ls_ty_temp_kan1.

          ls_accno-kunnr = ls_ty_temp_kan1-kunnr.
          append ls_accno to lt_accno.




          if i_itmcs eq 'X'.

            call function 'BAPI_AR_ACC_GETOPENITEMS'
              exporting
                companycode = i_bukrs
                customer    = ls_ty_temp_kan1-kunnr
                keydate     = i_kdate
                noteditems  = ' '
              importing
                return      = ls_return
              tables
                lineitems   = lt_blitems.

              loop at lt_t058 .
                clear lt_blitems2[] .
                if lt_t058-rfcdest is initial .
*                  call function 'BAPI_AR_ACC_GETOPENITEMS'
*                    exporting
*                      companycode = lt_t058-obukr
*                      customer    = ls_ty_temp_kan1-kunnr
*                      keydate     = i_kdate
*                      noteditems  = ' '
*                    importing
*                      return      = ls_return
*                    tables
*                      lineitems   = lt_blitems2.
                else .
*                  call function 'ZBAPI_AR_ACC_GETOPENITEMS' destination lt_t058-rfcdest
*                    exporting
*                      companycode = lt_t058-obukr
*                      stcd2       = ls_ty_temp_kan1-stcd2
*                      keydate     = i_kdate
*                      noteditems  = ' '
*                    importing
*                      return      = ls_return
*                    tables
*                      lineitems   = lt_blitems2.
                endif .

                append lines of lt_blitems2 to lt_blitems .
              endloop .

          else.

            call function 'BAPI_AR_ACC_GETSTATEMENT'
              exporting
                companycode = i_bukrs
                customer    = ls_ty_temp_kan1-kunnr
                date_from   = i_kdat1
                date_to     = i_kdat2
                noteditems  = ' '
              importing
                return      = ls_return
              tables
                lineitems   = lt_blitems.


          endif.


          if i_alldoc eq 'X' and i_satitems  eq 'X' and i_detail eq 'X'.

            select single supplier
              from i_customer
              where customer = @lv_accno
              into @lv_lifnr2.
            call function 'BAPI_AP_ACC_GETSTATEMENT'
              exporting
                companycode = i_bukrs
                vendor      = lv_lifnr2
                date_from   = i_kdat1
                date_to     = i_kdat2
                noteditems  = ' '
              importing
                return      = ls_return
              tables
                lineitems   = llt_blitems.
          endif.



  clear: <fs_source> , <fs_target> .

LOOP AT llt_blitems INTO lls_blitems.
  CLEAR ls_blitems.

  " Dinamik olarak tüm alanları kopyala
  DO.
    ASSIGN COMPONENT sy-index OF STRUCTURE lls_blitems TO <fs_source>.
    ASSIGN COMPONENT sy-index OF STRUCTURE ls_blitems TO <fs_target>.
    IF sy-subrc <> 0.
      EXIT.
    ENDIF.
    <fs_target> = <fs_source>.
  ENDDO.

  " Ek alanı manuel ekle
  ls_blitems-customer = ls_ty_temp_kan1-kunnr.

  APPEND ls_blitems TO lt_blitems.
ENDLOOP.

          if i_gsber is not initial . delete lt_blitems where bus_area ne i_gsber  .  "#EC CI_STDSEQ
           endif .

          " Tüm Carileri ve Açık Kalemleri Seçtiyse 0'lı bakiyeler gelsin
          describe table lt_blitems lines lv_tcount.
          loop at lt_blitems into ls_blitems where sp_gl_ind is not initial. add 1 to lv_ocount. endloop. "#EC CI_STDSEQ
          clear ls_blitems.


          if lv_addzero = 't' and  lt_blitems[] is initial.
            sifirbakiyekontrol i_bukrs '01' lv_lifnr2 lv_addzero_proc.
          else.
            lv_addzero_proc = 'X'.
          endif.




          if ( lt_blitems[] is initial or ( lv_tcount eq lv_ocount ) ) and i_itmcs eq 'X' and lv_addzero_proc = 'X'.. " and i_mstatus eq '01'.
            ls_blitems-comp_code    = i_bukrs.
            ls_blitems-customer     = ls_ty_temp_kan1-kunnr.
            ls_blitems-currency     = lv_upb_typ.
            ls_blitems-loc_currcy   = lv_upb_typ..
            ls_blitems-db_cr_ind    = 'S'.
            ls_blitems-lc_amount    = conv #( 0 ).
            ls_blitems-amt_doccur   = conv #( 0 ).
            append ls_blitems to lt_blitems. clear ls_blitems.
          endif.

          append: ls_return to lt_return.
          loop at lt_blitems into ls_blitems.
            ls_blitems-customer = lty_kunnr-accno.modify lt_blitems from ls_blitems.
          endloop.
          append lines of lt_blitems to lt_items.
          clear: lt_blitems, ls_return, lv_accno ,lv_ocount, lv_tcount.

        endloop.
      endloop.

    endif.

  endif.



*  if lt_items[] is not initial .
*    perform user_exit_change_cust_items(zem_p000) tables lt_items    "#EC PF_NUM_ARG
*                                                  using  i_oitms i_detail.
*  endif .



  if lv_addmove = 't' or ( lv_addmounth is not initial and lv_addmounth gt 0 and lv_addmounth le 12 ) or lv_subitem = 'X' or  lv_addyear = 't' ..

    if lt_kunnr is initial.

      types : begin of ty_tab ,
                accno type zem_t003-accno,
              end of ty_tab.

      data: lt_all_kunnr type standard table of ty_tab,
            ls_all_kunnr type ty_tab.
      lt_items2 = lt_items.
      sort lt_items2 by customer.
      delete adjacent duplicates from lt_items2 comparing customer.


      loop at lt_items2 into ls_items.

        ls_all_kunnr-accno = ls_items-customer.
        append ls_all_kunnr to lt_all_kunnr.

      endloop.


    else.

      loop at lt_kunnr  into ls_kunnr.

        if ls_kunnr-high is initial.

          ls_all_kunnr-accno = ls_kunnr-low.
          append ls_all_kunnr to lt_all_kunnr.

        else.

          data : lv_max type i,
                 lv_min type i.

          lv_min = ls_kunnr-low.
          lv_max = ls_kunnr-high.


          do.

            data lv_cust_num type kunnr.
            lv_cust_num = lv_min.

            call function 'CONVERSION_EXIT_ALPHA_INPUT'
              exporting
                input  = lv_cust_num
              importing
                output = lv_cust_num.

            ls_all_kunnr-accno = lv_cust_num.
            append ls_all_kunnr to lt_all_kunnr.

            if lv_min = lv_max.
              exit.
            else.
              lv_min = lv_min + 1.
            endif.
          enddo.

        endif.


        ls_all_kunnr-accno = ls_kunnr-low.
        append ls_all_kunnr to lt_all_kunnr.

      endloop.

    endif.
  endif.



  if lv_addparam = 'X'.

*lv_addmove cari işlem t = true
    data : lv_date0 type dats,
           lv_date1 type bapi3007-from_date,
           lv_date2 type bapi3007-to_date.

    lv_date0 = i_kdate.
    if i_kdat2 is not initial.
      lv_date0 = i_kdat2.
    endif.


    if lv_addmove = 't'  or lv_addyear ='t'.

      concatenate lv_date0+0(4) lv_date0+4(2) '01' into lv_date1.
      concatenate lv_date0+0(4) lv_date0+4(2) '31' into lv_date2.

      loop at lt_all_kunnr into ls_all_kunnr  .
        clear: ls_items.
        if lv_addyear is not initial.

          concatenate lv_date0+0(4) lv_date0+4(2) lv_date0+6(2) into lv_date2.
          concatenate lv_date0+0(4) '01'          '01'          into lv_date1.
          loop at lt_items into ls_items where  pstng_date  ge lv_date1 "#EC CI_STDSEQ
                                          and   pstng_date  le lv_date2
                                          and   pstng_date  ne  '00000000'
                                          and   customer    eq ls_all_kunnr-accno .
            exit.
          endloop .
          concatenate lv_date0+0(4) '01' '01' into lv_date1.
          concatenate lv_date0+0(4) '12' '31' into lv_date2.
        else.
          concatenate lv_date0+0(4) lv_date0+4(2) '01' into lv_date1.
          concatenate lv_date0+0(4) lv_date0+4(2) '31' into lv_date2.

          loop at lt_items into ls_items  where pstng_date  ge  lv_date1 "#EC CI_STDSEQ
                                          and   pstng_date  le  lv_date2
                                          and   pstng_date  ne  '00000000'
                                          and   customer    eq  ls_all_kunnr-accno .
            exit.
          endloop .

        endif.
        if ls_items is initial.


          if i_itmcs eq 'X'.
            "açık kalemse bunu tüm kalemden arıyoruz.
            call function 'BAPI_AR_ACC_GETSTATEMENT'
              exporting
                companycode = i_bukrs
                customer    = ls_all_kunnr-accno
                date_from   = lv_date1
                date_to     = lv_date2
                noteditems  = ' '
              importing
                return      = ls_return
              tables
                lineitems   = lt_blitems.

            if lt_blitems is initial.

              if i_alldoc eq 'X' and i_satitems  eq 'X' and i_detail eq 'X'.


                clear:lv_lifnr2.
                select single supplier
                  from i_customer
                  where customer = @ls_ty_temp_kan1-kunnr
                  into @lv_lifnr2.
                if  lv_lifnr2 is initial.
                  delete lt_items where customer eq ls_all_kunnr-accno .  "#EC CI_STDSEQ
                else.

                  call function 'BAPI_AP_ACC_GETSTATEMENT'
                    exporting
                      companycode = i_bukrs
                      vendor      = lv_lifnr2
                      date_from   = lv_date1
                      date_to     = lv_date2
                      noteditems  = ' '
                    importing
                      return      = ls_return
                    tables
                      lineitems   = llt_blitems.
                  if lt_blitems is initial.
                    delete lt_items where customer eq ls_all_kunnr-accno .  "#EC CI_STDSEQ
                  endif.
                endif.
              else.
                delete lt_items where customer eq ls_all_kunnr-accno .  "#EC CI_STDSEQ
              endif.

            endif.
          else.
            delete lt_items where customer eq ls_all_kunnr-accno .  "#EC CI_STDSEQ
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





    if lv_addmounth is not initial and lv_addmounth lt 0 and lv_addmounth le 12 .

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


      ranges: lv_rangeacust for   bapi3007_2-customer.
      ranges: lr_budat      for   zem_t003-budat.
      data  :  lv_budat2 type  zem_t003-budat,
              lv_status type  c.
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

        check lt_all_kunnr is not INITIAL.
      select accno from zem_t003  into table lt_t003_accno  "#EC CI_FAE_NO_LINES_OK
                      for all entries in lt_all_kunnr
                                            where  budat  in  lr_budat
                                               and mtype  eq  lv_mtype
                                               and accno  eq  lt_all_kunnr-accno." group by accno.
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

      delete lt_items where customer not in lv_rangeacust.  "#EC CI_STDSEQ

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

      "Ödk aralığı girilmiş ve ödk seçeneği seçilmiş
      if lv_umscn lt 0.

        loop at i_umskz into ls_umskz.

          move-corresponding ls_umskz to lr_umskz.
          translate lr_umskz-option to upper case.
          translate lr_umskz-sign   to upper case.
          append lr_umskz.

        endloop.

        "Ödk Aralığı Dahil ve ödk seçeneği seçilmişse

        if i_umscs eq 'X'.

          loop at lt_items into ls_items where sp_gl_ind in lr_umskz or sp_gl_ind is initial. "#EC CI_STDSEQ

            move : ls_items-customer    to ls_acc-accno,
                   ls_items-amt_doccur  to ls_acc-netwr,
                   ls_items-lc_amount   to ls_acc-nettr,
                   ls_items-currency    to ls_acc-waers,
                   1                    to ls_acc-invcn.

            if  i_netbk is not initial.

              move : ls_items-sp_gl_ind  to  ls_acc-odk ,
                     '1'                 to ls_acc-ctype.
            endif.

            if ls_items-db_cr_ind eq 'H'.
              ls_acc-netwr = ls_acc-netwr * -1.
              ls_acc-nettr = ls_acc-nettr * -1.
            endif.

            collect ls_acc into t_kdacc.

          endloop.

          "Ödk Aralığı Dahil değil ve Ödk seçeneği seçilmişse
        elseif i_umscs ne 'X'.

          loop at lt_items into ls_items where sp_gl_ind not in lr_umskz or sp_gl_ind is initial. "#EC CI_STDSEQ

            move : ls_items-customer    to ls_acc-accno,
                   ls_items-amt_doccur  to ls_acc-netwr,
                   ls_items-lc_amount   to ls_acc-nettr,
                   ls_items-currency    to ls_acc-waers,
                   1                    to ls_acc-invcn.

            if  i_netbk is not initial.
              move : ls_items-sp_gl_ind   to ls_acc-odk ,
                     '1'                  to ls_acc-ctype.
            endif.

            if ls_items-db_cr_ind eq 'H'.
              ls_acc-netwr = ls_acc-netwr * -1.
              ls_acc-nettr = ls_acc-nettr * -1.
            endif.

            collect ls_acc into t_kdacc.

          endloop.

        endif.

        "Ödk Aralığı Girilmemiş ve Ödk seçeneği seçilmişse
      elseif lv_umscn eq 0.

        "Ödk Aralığı Dahil ve Ödk seçeneği seçilmişse
        if i_umscs eq 'X'.

          loop at lt_items into ls_items.

            move : ls_items-customer   to ls_acc-accno,
                   ls_items-amt_doccur to ls_acc-netwr,
                   ls_items-lc_amount  to ls_acc-nettr,
                   ls_items-currency   to ls_acc-waers,
                   1                    to ls_acc-invcn.
            if  i_netbk is not initial.

              move :    ls_items-sp_gl_ind   to  ls_acc-odk ,
                       '1'                   to ls_acc-ctype.
            endif.


            if ls_items-db_cr_ind eq 'H'.
              ls_acc-netwr = ls_acc-netwr * -1.
              ls_acc-nettr = ls_acc-nettr * -1.
            endif.

            collect ls_acc into t_kdacc.

          endloop.

          "Ödk Aralığı Dahil Değil ve Ödk seçeneği seçilmişse
        elseif i_umscs ne 'X'.

          loop at lt_items into ls_items where sp_gl_ind is initial. "#EC CI_STDSEQ

            move : ls_items-customer   to ls_acc-accno,
                   ls_items-amt_doccur to ls_acc-netwr,
                   ls_items-lc_amount  to ls_acc-nettr,
                   ls_items-currency   to ls_acc-waers,
                   1                    to ls_acc-invcn.

            if  i_netbk is not initial.

              move :    ls_items-sp_gl_ind   to  ls_acc-odk ,
                       '1'                   to ls_acc-ctype.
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

      loop at lt_items into ls_items where sp_gl_ind is initial. "#EC CI_STDSEQ

        move : ls_items-customer    to ls_acc-accno,
               ls_items-amt_doccur  to ls_acc-netwr,
               ls_items-lc_amount   to ls_acc-nettr,
               ls_items-currency    to ls_acc-waers,
               1                    to ls_acc-invcn..

        if  i_netbk is not initial.

          move :    ls_items-sp_gl_ind   to  ls_acc-odk ,
                   '1'                   to ls_acc-ctype.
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

    " Eğer Şirket kodları ty_tablosunda çek alanı
    data lv_mandt type mandt.
    select single mandt from zem_t005 into lv_mandt where bukrs eq i_bukrs and chemn eq 'X'.    "#EC WRITE_OK

    if sy-subrc eq 0.

      data: lv_begda type begda,
            lv_endda type endda,
            lv_kunnr type kunnr.

      if i_kdate is initial.

        move: i_kdat1 to lv_begda,
              i_kdat2 to lv_endda.

      elseif i_kdate is not initial.

        move: i_kdate to lv_begda.

      endif.

      loop at t_kdacc into ls_acc.

        move ls_acc-accno to lv_kunnr.

        if lv_endda is not initial.

          call function 'ZEM_F001_38'
            exporting
              i_bukrs  = i_bukrs
              i_kunnr  = lv_kunnr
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
              i_kunnr  = lv_kunnr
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

    select single valtt from zem_t005 into zem_t005 where bukrs eq i_bukrs .

    if zem_t005-valtt eq 'X' .
      if i_kdate+6(2) eq '01' . " Ayın ilk günü önceki ayın son günü kuru
        lv_date_cur = i_kdate - 1 .
      else .
        lv_date_cur = i_kdate .
      endif .

      loop at t_kdacc into ls_acc where waers ne 'TRY' "#EC CI_STDSEQ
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

    data lv_formn type zem_t003-formn .

    if lv_carialacak = 'X'.
      loop at t_kdacc into ls_acc where  netwr lt 0 .   "#EC CI_STDSEQ
        delete t_kdacc where accno = ls_acc-accno.      "#EC CI_STDSEQ
      endloop.
    endif.



    if i_bpidvkn is not initial.

*      select kunnr stcd2 from kna1 into corresponding fields of table lt_kunnrbuf where stcd2 in i_bpidvkn.

      select t015~accno  t015~email from zem_t015 as t015
             inner join kna1 as a1 on t015~accno eq a1~customer  into table lt_t015_bpid
              where t015~bukrs eq i_bukrs
                and t015~btype in ('B','D','K')
                and a1~taxnumber2   in i_bpidvkn
                and t015~pafkt in lr_pafkt.

    endif.


    types : begin of ty_kna1_acc,
              kunnr type kunnr,
              name1 type c length 35,
              land1 type land1,
              stcd2 type c length 11,
              stcd1 type c length 16,
              telf1 type c length 30,
              telfx type c length 31,
            end of ty_kna1_acc.

    data ls_kna1_acc type ty_kna1_acc.

    loop at t_kdacc into ls_acc.

      clear:lv_formn,lv_seqno,zem_t003,ls_kna1_acc.
      select single customer     as kunnr,
                    supplier     as lifnr,
                    taxnumber1   as stcd1,
                    taxnumber2   as stcd2,
                    customername as name1,
                    country      as land1
        from i_customer
        where customer eq @ls_acc-accno
          and industry in @lr_brsch
        into corresponding fields of @ls_kna1_acc.


      move ls_kna1_acc-land1 to ls_acc-land1.
      move ls_kna1_acc-name1 to ls_acc-accnm.
      move ls_kna1_acc-stcd2 to ls_acc-stcd2.
      move ls_kna1_acc-stcd1 to ls_acc-stcd1.
      move ls_kna1_acc-telf1 to ls_acc-telno.
      move ls_kna1_acc-telfx to ls_acc-faxno.

*      select single * from kna1 into corresponding fields of ltys_kunnr where kunnr eq ls_acc-accno
*                                                                        and a1~industry in @lr_brsch.

      perform user_exit_account_name(zem_p000) using 'D' ls_acc-accno changing ls_acc-accnm .   "#EC PF_NUM_ARG


*
*      select single stcd1 telf1 telfx into (ls_acc-stcd1,ls_acc-telno,ls_acc-faxno) from kna1 where kunnr eq ls_acc-accno and a1~industry in @lr_brsch.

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
                                                   and bpidv eq 'X'
                                                   and mtype eq lv_mtype
                                                   and budat eq lv_budat order by primary key.
            endselect.
          endif.
        endif.
      else.

        select  max( formn ) from zem_t003 into lv_formn where  accno eq ls_acc-accno
                                                                and   bukrs eq i_bukrs
                                                                and   mtype eq lv_mtype
                                                                and   budat eq lv_budat.

        if lv_formn is not initial.
          ls_acc-formn = lv_formn.
          select  max( seqno ) from zem_t003 into lv_seqno  where accno eq ls_acc-accno
                                                                  and   formn eq lv_formn
                                                                  and   bukrs eq i_bukrs
                                                                  and   mtype eq lv_mtype
                                                                  and   budat eq lv_budat.
          if lv_seqno is not initial.
            ls_acc-seqno = lv_seqno.
            select mstat from zem_t003 into CORRESPONDING FIELDS OF zem_t003 up to 1 rows  where accno eq ls_acc-accno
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
            loop at lt_kunnrbuf where stcd2 = ls_acc-stcd2. "#EC CI_STDSEQ
              clear ls_t015_bpid.
              read table lt_t015_bpid into ls_t015_bpid with key accno = lt_kunnrbuf-kunnr binary search.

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
            data lv_parnr4 type zem_t015.
            data lv_parnr2 type zem_t015.
            select parnr from zem_t015 into lv_parnr2 up to 1 rows where accno eq ls_acc-accno "#EC CI_ALL_FIELDS_NEEDED
                                      and btype in ('B','D','K')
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
       clear lv_parnr2.
          select parnr from zem_t015 into lv_parnr2 up to 1 rows where accno eq ls_acc-accno
                                    and ( btype eq 'D'  or  btype eq 'A' )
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


      modify t_kdacc from ls_acc.
      clear: ls_acc,  zem_t003.

    endloop.

* No display ..
    select MANDT
BUKRS
STCD2
ACCNO
MTYPE from zem_t018 into table lt_t018 where bukrs eq i_bukrs and   mtype eq lv_mtype .

    data lr_accno type range of zem_t018-accno .
    data ls_accno_r like line of lr_accno .

    loop at lt_t018 into ls_t018 where accno is not initial . "#EC CI_STDSEQ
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

    "perform user_exit_update_cust_data(zem_p000) tables t_items t_kdacc t_toplam using 'D' i_bukrs i_kdate .  "#EC PF_NUM_ARG

    if lv_addparam = 'X'.
      sort t_kdacc by accno   .
      loop at t_kdacc  into ls_acc.
        collect ls_acc into lt_acc2.
      endloop.
      loop at lt_acc2 into ls_acc .
        if ( lv_addmin is not initial and  ls_acc-netwr < lv_addmin ) or ( lv_addmax is not initial and ls_acc-netwr > lv_addmax ). "#EC CI_STDSEQ
          delete t_kdacc  where accno = ls_acc-accno.   "#EC CI_STDSEQ
        endif.
      endloop  .
    endif.


    sort t_kdacc by accno odk  .
    check i_mstat is not initial .

    case i_mstat .
      when '9'.
        delete t_kdacc where statu ne i_mstat and   statu ne '4' .  "#EC CI_STDSEQ
      when '1'.
        delete t_kdacc where statu ne i_mstat and   statu ne '7' .  "#EC CI_STDSEQ
      when others.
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

          loop at lt_items into ls_items where sp_gl_ind is not initial. "#EC CI_STDSEQ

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
lv_parnr2 = lv_parnr4 .
endfunction.



