"Name: \PR:ZEM_P000\FO:USER_EXIT_CUSTOMER_EXTRE_DATA\SE:BEGIN\EI
ENHANCEMENT 0 ZEM_USEREXIT.
*-
  data lv_dest type zem_t005-rdest .
  data lv_day   type char2 .
  data lv_month type char2 .
  data lv_datum type sy-datum .
  data ls_fields  type ihttpnvp.
  data lt_t003 type table of zem_t003 with header line .
  data lv_stcd2  type c length 11 .
  data lv_kunnr type kunnr .
  data lt_titems type table of bapi3007_2 with header line .
  data lv_ktokd type ktokd .
  data : lv_sitems , lv_odk , lv_satitems , lv_subitem .
  data : lt_header type  zem_tt052,
         ls_header type  zem_s056 .
  data : ls_gpart type line of zem_tt038,
         lt_gpart type fkk_rt_gpart .
  data : lt_stcd2 type table of stcd2 .
  data : lv_date type datum .
  data : begin of ls_subtotal ,
           vkont type dzuonr ,
           umskz type umskz ,
           netwr type wrbtr ,
           waers type waers ,
         end of ls_subtotal .
  data : lt_subtotal like table of ls_subtotal .
  data : begin of ls_subitems,
           domvalue_l type c length 10,
           ddtext     type c length 60,
         end of ls_subitems,
         lv_subitems like standard table of ls_subitems.
  data  : lv_tabix_sub(2) type c,
          lv_sub_string   type string,
          lv_type         type char2,
          lv_urt type char1,
          lv_ted type char1,
          lv_cat type char1.

*
***********************************************************************
** - Girilen numara abone numarası ve standart kalemler varsa FI
**   belgelerini alabilmek için ..
***********************************************************************

  loop at t_tfields into ls_fields .
    case ls_fields-name .
      when 'satitems'. if  ls_fields-value is not initial . lv_satitems  = 'X'. endif .
      when 'oitems'.   if  ls_fields-value is not initial . lv_odk       = 'X'. endif .
      when 'sitems'.   if  ls_fields-value is not initial . lv_sitems    = 'X'. endif .
      when 'subitem'.  if  ls_fields-value is not initial . lv_subitem   = 'X'. endif .
    endcase .
  endloop .

  if sy-subrc ne 0 and p_formn is not initial and p_seqno is not initial .
    select * from zem_t003 into table lt_t003
        where formn eq p_formn
        and   seqno eq p_seqno .  "#EC CI_NOORDER

    read table lt_t003 with key ctype = '3' .
    if sy-subrc eq 0 . lv_subitem = 'X' . endif .

    read table lt_t003 with key oitms = 'X' .
    if sy-subrc eq 0 . lv_odk = 'X' . endif .

    read table lt_t003 with key sitms = 'X' .
    if sy-subrc eq 0 . lv_sitems = 'X' . endif .

    loop at lt_t003 .
      select single taxnumber2 from i_customer where customer = @lt_t003-accno  into @lv_stcd2.
      exit .
    endloop .
  endif .

  if lv_subitem eq 'X' .
    select value_low as domvalue_l,
           text as ddtext
      from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DO_115' ) where language   = 'T'
      into corresponding fields of table @lv_subitems.  "#EC CI_NOORDER

    loop at  lv_subitems into ls_subitems.
      lv_tabix_sub = sy-tabix.
      lv_tabix_sub = lv_tabix_sub - 1 .

      concatenate 'subitemlist[' lv_tabix_sub '][val]' into lv_sub_string.
      clear: ls_fields.
      read table t_tfields into ls_fields with key  name = lv_sub_string.

      if  ls_fields-value is not initial.

        lv_type  = ls_fields-value.
        if lv_type eq '01' . lv_ted = 'X' . endif .
        if lv_type eq '02' . lv_urt = 'X' . endif .
        if lv_type eq '03' . lv_cat = 'X' . endif .

      endif.
    endloop.
  endif .

  lv_date = p_datefrom - 1 .

*
  if lv_sitems eq 'X' or lv_odk eq 'X' .

    select single taxnumber2, customeraccountgroup
      from i_customer
      where customer eq @p_kunnr
      into (@lv_stcd2, @lv_ktokd).

*    if sy-subrc ne 0 . " or lv_ktokd eq 'ZISU' . " numara fi numarası değilse ..

      select taxnum into lv_stcd2 from dfkkbptaxnum up to 1 rows
        where taxtype eq 'TR2' and
              partner eq p_kunnr.  "#EC CI_NOORDER
      endselect .

      if sy-subrc ne 0 .
        select idnumber  into lv_stcd2 from but0id up to 1 rows
          where ( type     eq 'ZTIN' or type eq 'ZTAXN' )
          and     partner  eq p_kunnr.  "#EC CI_NOORDER
        endselect .
      endif .

      if lv_stcd2 is not initial .

*- Tüm fi verisini sıfırlayıp ÖDK dahil yeniden hesaplanıyor ..
        clear t_bitems[] .

        select single customer
          from i_customer
          where taxnumber2 eq @lv_stcd2
          into @lv_kunnr.

        call function 'BAPI_AR_ACC_GETSTATEMENT'
          exporting
            companycode = p_bukrs
            customer    = lv_kunnr
            date_from   = p_datefrom
            date_to     = p_dateto
          tables
            lineitems   = t_bitems.

*        if lv_odk eq 'X' .  " Ekstre de G ve N dışındaki ODK lar gelmesin ..
        delete t_bitems where sp_gl_ind ne 'G'
                        and   sp_gl_ind ne 'N' .
*        endif .

        delete t_bitems where clr_doc_no is not initial .

        loop at t_bitems where sp_gl_ind eq 'G'
                         or    sp_gl_ind eq 'N' .
          t_bitems-alloc_nmbr = t_bitems-ref_key_1 .
          t_bitems-ref_key_2  = t_bitems-ref_key_1 .
          modify t_bitems .
        endloop .

        if sy-subrc eq 0 .  " Sözleşme hesapları bazında ÖDK devir bakiyesi ..

          call function 'BAPI_AR_ACC_GETSTATEMENT'
            exporting
              companycode = p_bukrs
              customer    = lv_kunnr
              date_from   = '19000101'
              date_to     = lv_date
            tables
              lineitems   = lt_titems.

*          if lv_odk eq 'X' .  " Ekstre de G ve N dışındaki ODK lar gelmesin ..
            delete lt_titems where sp_gl_ind ne 'G'
                             and   sp_gl_ind ne 'N' .
*          endif .

          loop at lt_titems where sp_gl_ind eq 'G'
                            or    sp_gl_ind eq 'N' .
            lt_titems-alloc_nmbr = lt_titems-ref_key_1 .
            modify lt_titems .
          endloop .

          loop at lt_titems where  sp_gl_ind is not initial  .
            move : lt_titems-ref_key_1  to ls_subtotal-vkont ,
                   'N'                  to ls_subtotal-umskz ,
                   lt_titems-amt_doccur to ls_subtotal-netwr ,
                   lt_titems-currency   to ls_subtotal-waers .
            if lt_titems-db_cr_ind eq 'H' . ls_subtotal-netwr = ls_subtotal-netwr * -1 . endif .
            collect ls_subtotal into lt_subtotal . clear ls_subtotal .
          endloop .

          clear t_bitems .
          loop at lt_subtotal into ls_subtotal .

            move : ls_subtotal-waers to t_bitems-currency   ,
                   ls_subtotal-vkont to t_bitems-alloc_nmbr ,
                   ls_subtotal-vkont to t_bitems-ref_key_2  ,
                   ls_subtotal-umskz to t_bitems-sp_gl_ind  ,
                   p_bukrs           to t_bitems-comp_code  ,
                   lv_date+0(4)      to t_bitems-fisc_year  ,
                   p_kunnr           to t_bitems-customer   .

            concatenate ls_subtotal-vkont 'sözleşme teminat devir bakiyesi'
              into t_bitems-item_text separated by space .

            t_bitems-amt_doccur = ls_subtotal-netwr .
            t_bitems-lc_amount  = ls_subtotal-netwr .

            t_bitems-db_cr_ind = 'S' .
            if ls_subtotal-netwr lt 0 . t_bitems-db_cr_ind = 'H' . endif .
            append t_bitems  .
          endloop .
          clear : lt_titems[] , lt_titems , lt_subtotal[] , lt_subtotal .
        endif .
      endif .
*    endif .
  endif .

  if lv_odk ne 'X' . delete t_bitems where sp_gl_ind ne space . endif .

  if lv_subitem eq 'X' .

    data lv_gpart2 type gpart_kk .
    select single httph from zem_t004 into lv_dest .

    if lv_stcd2 is initial . lv_gpart2 = p_kunnr .  endif .

    call function 'ZFI_FG_EMUTABAKAT_03' destination lv_dest
      exporting
        i_bukrs     = p_bukrs
        i_stcd2     = lv_stcd2
        i_gpart     = lv_gpart2
        i_date_from = p_datefrom
        i_date_to   = p_dateto
        i_waers     = p_waers
        i_ted       = lv_ted
        i_urt       = lv_urt
        i_cat       = lv_cat
      tables
        e_item      = lt_titems .

    if lt_t003[] is not initial .
      loop at lt_titems .
        loop at lt_t003 where seqtr+0(12) eq lt_titems-ref_key_2 .  "#EC CI_NESTED
          exit .
        endloop .
        if sy-subrc ne 0 . delete lt_titems . endif .
      endloop .
    endif .
    append lines of lt_titems to t_bitems .

*- Devir bakiyeleri ..
    ls_gpart-sign = 'I' .
    ls_gpart-option = 'EQ' .
    ls_gpart-low = p_kunnr.
    append ls_gpart to lt_gpart .

    if lv_stcd2 is not initial . append lv_stcd2 to lt_stcd2 . endif .
    lv_date = p_datefrom - 1 .

    call function 'ZFI_FG_EMUTABAKAT_01' destination lv_dest
      exporting
        i_bukrs = p_bukrs
        i_stcd2 = lt_stcd2
        i_kdate = lv_date
        i_gpart = lt_gpart
        i_urt   = space
        i_ted   = space
        i_cat   = space
      tables
        et_header = lt_header .

    delete lt_header where betrh is initial .
    loop at lt_header into ls_header.

      move : 'ISU'            to t_bitems-bus_area ,
             ls_header-waers  to t_bitems-currency   ,
             ls_header-vkont  to t_bitems-alloc_nmbr ,
             p_bukrs          to t_bitems-comp_code  ,
             lv_date+0(4)     to t_bitems-fisc_year  ,
             ls_header-gpart  to t_bitems-customer   ,
             ls_header-vkont  to t_bitems-ref_key_2  .

        concatenate t_bitems-alloc_nmbr 'sözleşme devir bakiyesi'
          into t_bitems-item_text separated by space .

        t_bitems-amt_doccur = ls_header-betrh .
        t_bitems-lc_amount  = ls_header-betrh .

        t_bitems-db_cr_ind = 'S' .
        if ls_header-betrh lt 0 . t_bitems-db_cr_ind = 'H' . endif .

      append t_bitems  .

    endloop .

*- Ara toplamlar ..
    clear ls_subtotal .
    loop at t_bitems where bus_area eq 'ISU' .
      move : t_bitems-alloc_nmbr to ls_subtotal-vkont ,
             t_bitems-amt_doccur to ls_subtotal-netwr ,
             t_bitems-currency   to ls_subtotal-waers .
      if t_bitems-db_cr_ind eq 'H' . ls_subtotal-netwr = ls_subtotal-netwr * -1 . endif .
      collect ls_subtotal into lt_subtotal . clear ls_subtotal .
    endloop .

    clear ls_subtotal .
    loop at t_bitems where bus_area ne 'ISU' " ÖDK kalemlerinin XREF1 e göre ara toplama eklenmesi
                     and   sp_gl_ind is not initial  .
      move : t_bitems-ref_key_1  to ls_subtotal-vkont ,
             'N'                 to ls_subtotal-umskz ,
             t_bitems-amt_doccur to ls_subtotal-netwr ,
             t_bitems-currency   to ls_subtotal-waers .
      if t_bitems-db_cr_ind eq 'H' . ls_subtotal-netwr = ls_subtotal-netwr * -1 . endif .
      collect ls_subtotal into lt_subtotal . clear ls_subtotal .
    endloop .

    clear t_bitems .
    loop at lt_subtotal into ls_subtotal .

      move : '99991231'       to t_bitems-doc_date   ,
             '99991231'       to t_bitems-pstng_date ,
             'ISU'            to t_bitems-bus_area   ,
             ls_subtotal-waers  to t_bitems-currency   ,
             ls_subtotal-vkont  to t_bitems-alloc_nmbr ,
             p_bukrs          to t_bitems-comp_code  ,
             lv_date+0(4)     to t_bitems-fisc_year  ,
             ls_subtotal-umskz  to t_bitems-sp_gl_ind   ,
             ls_subtotal-netwr  to t_bitems-amt_doccur ,
             ls_subtotal-netwr  to t_bitems-lc_amount  ,
             ls_subtotal-vkont  to t_bitems-ref_key_2  .


      if t_bitems-sp_gl_ind is initial .
        concatenate t_bitems-alloc_nmbr 'sözleşme toplamı'
          into t_bitems-item_text separated by space .
      else .
        concatenate t_bitems-alloc_nmbr 'teminat toplamı'
          into t_bitems-item_text separated by space .
      endif .

      t_bitems-db_cr_ind = 'S' .
      if t_bitems-amt_doccur le 0 .
        t_bitems-db_cr_ind = 'H' .
        t_bitems-amt_doccur = t_bitems-amt_doccur * -1 .
        t_bitems-lc_amount  = t_bitems-lc_amount  * -1 .
      endif .

      append t_bitems .  clear t_bitems .
    endloop .

    sort t_bitems by alloc_nmbr pstng_date sp_gl_ind .

    loop at t_bitems where item_text cs 'teminat toplamı'
                     or    item_text cs 'sözleşme teminat devir bakiyesi'  .
      clear t_bitems-sp_gl_ind .
      modify t_bitems .
    endloop .

  endif .

ENDENHANCEMENT.
