function zem_f001_41.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_ACCNO) TYPE  ZEM_DE_020 OPTIONAL
*"     VALUE(I_DORK) TYPE  CHAR1 OPTIONAL
*"     VALUE(I_TYPE) TYPE  CHAR2 OPTIONAL
*"     VALUE(I_VKN) TYPE  STCD2 OPTIONAL
*"     VALUE(I_BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(I_GJAHR) TYPE  GJAHR OPTIONAL
*"     VALUE(I_PERIO) TYPE  CHAR2 OPTIONAL
*"     VALUE(I_SATITEMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_OITMS) TYPE  XFELD OPTIONAL
*"     VALUE(I_MUSITEMS) TYPE  XFELD OPTIONAL
*"  EXPORTING
*"     VALUE(RESPONSE) TYPE  STRING
*"     VALUE(E_MAILLIST) TYPE  ZEM_TT049
*"----------------------------------------------------------------------
*-
  types: begin of ty_satir,
           email type ad_smtpadr,
         end of ty_satir.

  types : begin of ty_receipt ,
            kunnr type zem_t015-accno,
            btype type zem_t015-btype,
          end of ty_receipt .

  types : begin of ty_cari ,
            kunnr type kunnr,
            lifnr type lifnr,
          end of ty_cari .

  types: begin of ty_t050_sel,
    accno type zem_t051-ACCNO,
    btype type zem_t051-BTYPE,
    stcd2 type   zem_t051-STCD2,
    end of TY_T050_SEL.
    data lt_t050_sel type STANDARD TABLE OF ty_t050_sel.


  data : lcl_serializer type ref to ZCL_CL_JSON_SERIALIZER,
        " lt_t050        type table of zem_t050 with header line,
         lt_satir       type table of ty_satir,



         lt_receipt     type standard table of ty_receipt,
         ls_receipt     type ty_receipt,
         lt_ty_cari        type standard table of ty_cari,
         ls_ty_cari        type ty_cari,
         lv_kunnr       type kunnr,
         lv_lifnr       type lifnr,
         lv_type2        type char2,
         ls_zem_s053    type zem_s053,
"         ls_t015        type zem_t015,
         lv_accn        type zem_de_020.

  lv_accn = i_accno.

  if  i_type = 98. " B formu


    clear: lv_accn.
    case  i_dork.
      when 'K'. " BA ..
        lv_type2 = '95'.
        select accno btype stcd2 from zem_t051 into table lt_t050_sel where bukrs eq i_bukrs
                                                                                         and   gjahr eq i_gjahr
                                                                                         and   perio eq i_perio
                                                                                         and   stcd2 eq i_vkn .

      when 'D'. " BS ..
        lv_type2 = '96'.
        select accno btype stcd2 from zem_t050 into  table lt_t050_sel where bukrs eq i_bukrs
                                                                                         and   gjahr eq i_gjahr
                                                                                         and   perio eq i_perio
                                                                                         and   stcd2 eq i_vkn .
    endcase.

    sort lt_t050_sel by stcd2 .
    delete adjacent duplicates from lt_t050_sel comparing stcd2 .

    loop at lt_t050_sel into data(ls_t050) .
      select email from zem_t015 appending corresponding fields of table lt_satir
        where accno = ls_t050-accno and btype = ls_t050-btype  and ( pafkt = lv_type2 or pafkt = 99 or pafkt = i_type )  and bukrs = i_bukrs.
    endloop .


  else . " ty_cari mutabakat ..



    if lv_accn is not initial and i_dork is not initial.

      if i_dork = 'D' . lv_kunnr = lv_accn.endif."satıcı musteri numaralarını eşledim
      if i_dork = 'K' . lv_lifnr = lv_accn.endif.


      clear:lt_receipt , ls_receipt.
      if i_dork = 'B' .

        clear:lv_kunnr, lv_lifnr,ls_receipt,lt_receipt.

        call function 'CONVERSION_EXIT_ALPHA_INPUT'
          exporting
            input  = lv_accn
          importing
            output = ls_ty_cari-kunnr.


        select * from zem_t015 into corresponding fields of table lt_satir where ( btype = 'B' or  btype = 'D' or  btype = 'K' ) "#EC CI_ALL_FIELDS_NEEDED
                                                      and bukrs eq i_bukrs
                                                      and accno eq ls_ty_cari-kunnr.

        sort lt_satir ascending by email.
        delete adjacent duplicates from lt_satir comparing email.
*        if ls_t015 is not  initial .
*
*          ls_receipt-kunnr = ls_ty_cari-kunnr.
*          ls_receipt-btype = ls_t015-btype.
*          append ls_receipt to lt_receipt.
*          i_type = '93'.
*
*        else.
*
*          types : begin of cust,
*                    kunnr type kunnr,
*                  end of cust.
*
*          types : begin of vend,
*                    lifnr type lifnr,
*                  end of vend.
*
*          data : lt_cust  type standard table of cust,
*                 ls_cust  type cust,
*                 lt_accno type standard table of cust,
*                 ls_accno type cust,
*                 lt_vend  type standard table of vend,
*                 ls_vend  type vend.
*
*          select kunnr from kna1 into table lt_cust where stcd2 = i_vkn.
*
*          loop at lt_cust into ls_cust.
*            ls_accno-kunnr = ls_cust-kunnr.
*            append  ls_accno to lt_accno.
*          endloop.
*
*
*          select lifnr from lfa1 into table lt_vend where stcd2 = i_vkn.
*          loop at lt_vend into ls_vend.
*            ls_accno-kunnr = ls_vend-lifnr.
*            append  ls_accno to lt_accno.
*          endloop.
*
*          sort lt_accno ascending by kunnr.
*          delete adjacent duplicates from lt_accno comparing kunnr .
*
*
*
*          loop at lt_accno into ls_accno.
*
*            clear:ls_receipt.
*            call function 'CONVERSION_EXIT_ALPHA_INPUT'
*              exporting
*                input  = ls_accno-kunnr
*              importing
*                output = ls_accno-kunnr.
*
*            ls_receipt-kunnr = ls_accno-kunnr.
*            ls_receipt-btype = 'B'.
*            append ls_receipt to lt_receipt.
*
*          endloop.
*        endif.

      endif.


      if  i_dork = 'D' and i_satitems = 'X'. "ty_cari tipini diğeri seçildiyse eşledim ve hem satıcı hem musteri numarlaını aldım

        clear:lv_lifnr.
        select single supplier
          from i_customer
          where customer = @lv_kunnr
          into @lv_lifnr.

      elseif  i_dork = 'K' and i_musitems = 'X'.

        clear:lv_kunnr.
        select single customer
          from i_supplier
          where supplier = @lv_lifnr
          into @lv_kunnr.

      endif.



      "hangi nurma dolu ise gittim onun ortak vkn veya ayrı vkn bilgisini çektim
      if  lv_kunnr is not initial.

        if i_oitms = 'X' .
          select customer as kunnr,
                 supplier as lifnr
            from i_customer
            where taxnumber2 = ( select taxnumber2 from i_customer where customer = @lv_kunnr )
            into table @lt_ty_cari.
        else.
          select customer as kunnr,
                 supplier as lifnr
            from i_customer
            where customer = @lv_kunnr
            into table @lt_ty_cari.
        endif.


        loop at lt_ty_cari into ls_ty_cari.

          clear:ls_receipt.
          call function 'CONVERSION_EXIT_ALPHA_INPUT'
            exporting
              input  = ls_ty_cari-kunnr
            importing
              output = ls_ty_cari-kunnr.


          ls_receipt-kunnr = ls_ty_cari-kunnr.
          ls_receipt-btype = 'D'.
          append ls_receipt to lt_receipt.

        endloop.

      elseif lv_lifnr is not initial.

        if i_oitms = 'X' .
          select customer as kunnr,
                 supplier as lifnr
            from i_supplier
            where taxnumber2 = ( select taxnumber2 from i_supplier where supplier = @lv_lifnr )
            into table @lt_ty_cari.
        else.
          select customer as kunnr,
                 supplier as lifnr
            from i_supplier
            where supplier = @lv_lifnr
            into table @lt_ty_cari.
        endif.

        loop at lt_ty_cari into ls_ty_cari.

          clear:ls_receipt.
          call function 'CONVERSION_EXIT_ALPHA_INPUT'
            exporting
              input  = ls_ty_cari-lifnr
            importing
              output = ls_ty_cari-lifnr.

          ls_receipt-kunnr = ls_ty_cari-lifnr.
          ls_receipt-btype = 'K'.
          append ls_receipt to lt_receipt.

        endloop.


      endif.



      if lt_receipt is not initial.

        select * from zem_t015 into corresponding fields of table lt_satir for all entries in  lt_receipt "#EC CI_ALL_FIELDS_NEEDED
                                                                                where accno = lt_receipt-kunnr  and
                                                                                      btype = lt_receipt-btype  and
                                                                      ( pafkt = 99 or pafkt = i_type )          and
                                                                                      bukrs = i_bukrs.
        sort lt_satir ascending by email.
        delete adjacent duplicates from lt_satir comparing email.


      endif.

    endif.

  endif.

*-
  sort lt_satir by email .
  delete adjacent duplicates from lt_satir comparing email .




*    move-corresponding ls_satir to ls_zem_s053.
    append ls_zem_s053 to e_maillist.




  create object lcl_serializer
    exporting
      iv_data = lt_satir[].

  lcl_serializer->serialize( ).
  response  = lcl_serializer->get_data( ) .

endfunction.
