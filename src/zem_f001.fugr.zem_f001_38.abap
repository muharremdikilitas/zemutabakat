function zem_f001_38.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_BUKRS) TYPE  BUKRS
*"     REFERENCE(I_KUNNR) TYPE  KUNNR OPTIONAL
*"     REFERENCE(I_LIFNR) TYPE  LIFNR OPTIONAL
*"     REFERENCE(I_BEGDA) TYPE  BEGDA
*"     REFERENCE(I_ENDDA) TYPE  ENDDA OPTIONAL
*"  EXPORTING
*"     VALUE(E_TEXT) TYPE  TEXT255
*"  TABLES
*"      T_CEK TYPE  ZEM_TT031 OPTIONAL
*"      T_SENET TYPE  ZEM_TT031 OPTIONAL
*"      T_TOPLAM STRUCTURE  TLINE OPTIONAL
*"----------------------------------------------------------------------

**
  data : begin of ls_c ,
           count type i,
           netwr like bseg-wrbtr,
           waers like bkpf-waers,
         end of ls_c ,
         lt_line      type table of bapi3007_2 with header line,
         ls_t005      type zem_t005,
"         lt_bseg      type table of bseg with header line,
         ls_return     like bapireturn,

         lv_text_v     type text255,
         lv_tutar     type char20,
         lt_c         like table of ls_c,
         lv_count(5) ,
         lv_netwr(16) .

  clear : t_cek[] , t_senet[], t_toplam[] .

*


  if ls_return is not INITIAL.
    endif.

  if i_endda is initial.
    call function 'BAPI_AR_ACC_GETOPENITEMS'
      exporting
        companycode = i_bukrs
        customer    = i_kunnr
        keydate     = i_begda
        noteditems  = ' '
      importing
        return      = ls_return
      tables
        lineitems   = lt_line.


  else.
    call function 'BAPI_AR_ACC_GETSTATEMENT'
      exporting
        companycode = i_bukrs
        customer    = i_kunnr
        date_from   = i_endda
        date_to     = i_begda
        noteditems  = ' '
      importing
        return      = ls_return
      tables
        lineitems   = lt_line.

  endif.

****
****  call function 'BAPI_AR_ACC_GETSTATEMENT'
****    exporting
****      companycode = i_bukrs
****      customer    = i_kunnr
****      date_from   = lv_begda
****      date_to     = lv_endda
****    tables
****      lineitems   = lt_line.


  delete lt_line where ( doc_type ne ls_t005-cblrt and doc_type ne 'DA' ) "#EC CI_STDSEQ
                    or reversal_doc ne space
                    or ( sp_gl_ind ne '1' and
*                         sp_gl_ind ne '2' and
*                         sp_gl_ind ne '4' and
                         sp_gl_ind ne '6' and
                         sp_gl_ind ne '7' and
                         sp_gl_ind ne '0' ).
*                         sp_gl_ind ne '5' .




  sort lt_line by comp_code doc_no fisc_year .
  delete adjacent duplicates from lt_line comparing comp_code doc_no sp_gl_ind fisc_year .

  loop at lt_line .

* Çek ..
    if (  ( ( lt_line-sp_gl_ind eq '0' and lt_line-currency eq 'TRY' ) or  ( lt_line-sp_gl_ind eq '1' and lt_line-currency ne 'TRY' ) ) or
          ( ( lt_line-sp_gl_ind eq '4' and lt_line-currency eq 'TRY' ) or  ( lt_line-sp_gl_ind eq '5' and lt_line-currency ne 'TRY' ) )
       ) .
      t_cek-seqno = t_cek-seqno + 1.

      move : lt_line-bline_date    to t_cek-zfbdt ,
             lt_line-amt_doccur    to t_cek-netwr ,
             lt_line-currency      to t_cek-waers .

      select boeno into t_cek-boeno from bsed up to 1 rows
                                    where bukrs eq i_bukrs
                                    and   belnr eq lt_line-doc_no
                                    and   gjahr eq lt_line-fisc_year
                   order by primary key.
      endselect.

      append t_cek .

* Senet ..
    elseif  ( lt_line-sp_gl_ind eq '6' and lt_line-currency eq 'TRY' ) or ( lt_line-sp_gl_ind eq '7' and lt_line-currency ne 'TRY' )   .
      t_senet-seqno = t_senet-seqno + 1.

      move : lt_line-bline_date        to t_senet-zfbdt ,
             lt_line-amt_doccur        to t_senet-netwr ,
             lt_line-currency          to t_senet-waers .
      select boeno into t_senet-boeno from bsed up to 1 rows
                                       where bukrs eq i_bukrs
                                       and   belnr eq lt_line-doc_no
                                       and   gjahr eq lt_line-fisc_year
                  order by primary key.
      endselect.


      append t_senet .

    endif .

**    endloop .

  endloop .

  check t_cek[] is not initial or t_senet[] is not initial .

*******
*********Toplam Çek senet durum başlangıc
*******
*******  lv_text_v = 'Bakiyenizde çek senet durumunuz aşağıdaki gibidir.' .
*******  move lv_text_v to t_toplam-tdline . append t_toplam .
*******
*******
*******"çekdurumu
*******  clear : lt_c[] .
*******  loop at t_cek .
*******
*******    move : 1 to ls_c-count ,
*******           t_cek-netwr to ls_c-netwr ,
*******           t_cek-waers to ls_c-waers .
*******
*******    collect ls_c into lt_c .
*******
*******  endloop .
*******
*******   clear lv_text_v .
*******  loop at lt_c into ls_c  .
*******
*******    lv_count = ls_c-count .
*******    lv_netwr = ls_c-netwr .
*******
*******    replace '.' with ',' into lv_netwr .
*******
*******    call function 'FKK_AMOUNT_CHECK_AND_CONVERT'
*******      exporting
*******        i_amount   = lv_netwr
*******        i_waers    = ls_c-waers
*******      importing
*******        e_amount_c = lv_netwr.
*******
*******    concatenate lv_text_v lv_count 'Adet' lv_netwr ls_c-waers '-' into lv_text_v separated by space .
*******
*******  endloop .
*******
*******  if sy-subrc eq 0 .
*******    concatenate lv_text_v 'tutarlı çekiniz' into t_toplam-tdline separated by space .append t_toplam .
*******  endif .
*******
*******
*******
**********senet
*******clear lt_c[] .
*******
*******  loop at t_senet .
*******
*******    move : 1 to ls_c-count ,
*******           t_senet-netwr to ls_c-netwr ,
*******           t_senet-waers to ls_c-waers .
*******    collect ls_c into lt_c .
*******
*******  endloop .
*******
*******  clear lv_text_v .
*******  loop at lt_c into ls_c  .
*******
*******    lv_count = ls_c-count .
*******    lv_netwr = ls_c-netwr .
*******
*******    replace '.' with ',' into lv_netwr .
*******
*******    call function 'FKK_AMOUNT_CHECK_AND_CONVERT'
*******      exporting
*******        i_amount   = lv_netwr
*******        i_waers    = ls_c-waers
*******      importing
*******        e_amount_c = lv_netwr.
*******
*******    lv_tutar = lv_netwr.
*******    concatenate '-' lv_tutar INTO lv_tutar.
*******    concatenate lv_text_v lv_count 'Adet'  lv_tutar ls_c-waers '-' into lv_text_v separated by space .
*******
*******  endloop .
*******
*******  if sy-subrc eq 0 .
*******
*******    if t_cek[] is not initial .
*******      read table t_toplam index 2 .
*******      concatenate t_toplam-tdline ';' into t_toplam-tdline .
*******      modify t_toplam index 2 .
*******    endif .
*******
*******    concatenate lv_text_v 'tutarlı senediniz bulunmaktadır.' into t_toplam-tdline separated by space .append t_toplam .
*******  else . " Senet yok ..
*******    if t_cek[] is not initial .
*******      read table t_toplam index 2 .
*******      concatenate t_toplam-tdline 'bulunmaktadır.' into t_toplam-tdline separated by space .
*******      modify t_toplam index 2 .
*******    endif .
*******
*******
*******  endif .
**********senet
*******
*******
*********Toplam Çek senet durum bitiş

*
*
** Vadesi gelmemişler ..
  clear : lt_c[] .
  loop at t_cek .
*  loop at t_cek where zfbdt gt i_begda .

    move : 1 to ls_c-count ,
           t_cek-netwr to ls_c-netwr ,
           t_cek-waers to ls_c-waers .

    collect ls_c into lt_c .

  endloop .

  lv_text_v = 'Toplam vadesi gelmemiş çek senet durumunuz aşağıdaki gibidir.' .
  move lv_text_v to t_toplam-tdline . append t_toplam .

  clear lv_text_v .
  loop at lt_c into ls_c  .

    lv_count = ls_c-count .
    lv_netwr = ls_c-netwr .

    replace '.' with ',' into lv_netwr .

    call function 'FKK_AMOUNT_CHECK_AND_CONVERT'
      exporting
        i_amount   = lv_netwr
        i_waers    = ls_c-waers
      importing
        e_amount_c = lv_netwr.

    concatenate lv_text_v lv_count 'Adet' lv_netwr ls_c-waers '-' into lv_text_v separated by space .

  endloop .

  if sy-subrc eq 0 .
    concatenate lv_text_v 'tutarlı çekiniz' into t_toplam-tdline separated by space .append t_toplam .
  endif .


  clear lt_c[] .

  loop at t_senet .
*  loop at t_senet where zfbdt gt i_begda .

    move : 1 to ls_c-count ,
           t_senet-netwr to ls_c-netwr ,
           t_senet-waers to ls_c-waers .
    collect ls_c into lt_c .

  endloop .

  clear lv_text_v .
  loop at lt_c into ls_c  .

    lv_count = ls_c-count .
    lv_netwr = ls_c-netwr .

    replace '.' with ',' into lv_netwr .

    call function 'FKK_AMOUNT_CHECK_AND_CONVERT'
      exporting
        i_amount   = lv_netwr
        i_waers    = ls_c-waers
      importing
        e_amount_c = lv_netwr.

    lv_tutar = lv_netwr.
    concatenate '-' lv_tutar into lv_tutar.
    concatenate lv_text_v lv_count 'Adet'  lv_tutar ls_c-waers '-' into lv_text_v separated by space .

  endloop .

  if sy-subrc eq 0 .

    if t_cek[] is not initial .
      read table t_toplam index 2 .
      concatenate t_toplam-tdline ';' into t_toplam-tdline .
      modify t_toplam index 2 .
    endif .

    concatenate lv_text_v 'tutarlı senediniz bulunmaktadır.' into t_toplam-tdline separated by space .append t_toplam .
  else . " Senet yok ..
    if t_cek[] is not initial .
      read table t_toplam index 2 .
      concatenate t_toplam-tdline 'bulunmaktadır.' into t_toplam-tdline separated by space .
      modify t_toplam index 2 .
    endif .
  endif .

endfunction.
