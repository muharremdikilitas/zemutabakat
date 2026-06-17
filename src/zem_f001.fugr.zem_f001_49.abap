function zem_f001_49.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_WEBTR) TYPE  WEBTR OPTIONAL
*"     VALUE(I_FRMT) TYPE  ZEM_DE_201 OPTIONAL
*"     VALUE(I_WEBTR_TXT) TYPE  CHAR20 OPTIONAL
*"  EXPORTING
*"     VALUE(E_SONUC) TYPE  STRING
*"     VALUE(E_SONUC_) TYPE  CHAR20
*"     VALUE(E_WEBTR) TYPE  WEBTR
*"----------------------------------------------------------------------


  data : lv_len       type i,
         lv_satir       type i,
         lv_satir2      type i,
         ls_test_string type string,
         ls_s1       type string,
         ls_s2       type string,
         ls_s3       type string.

  if i_webtr_txt is initial.

    ls_test_string = i_webtr.
    split ls_test_string at '.' into  ls_s1 ls_s2.

    lv_len = strlen( ls_s1 ).
    lv_satir = lv_len - 1.
    lv_satir2 = 0.
    data lv_v type p DECIMALS 2 .
    lv_v = ( lv_len / 3 ) .
    if lv_v >= 0 .
      do.
        data lv_lv_satir2 type i .
        lv_lv_satir2 = lv_satir2 mod 3 .
        if  ( lv_lv_satir2 = 0 ) and ( lv_satir2 > 0 ).
          if i_frmt = '1' or i_frmt is initial .
            concatenate  ls_s1+lv_satir(1) '.'  ls_s3  into ls_s3.
          elseif i_frmt = '2' .
            concatenate  ls_s1+lv_satir(1) ','  ls_s3  into ls_s3.
          endif..
        else.
          concatenate  ls_s1+lv_satir(1) ls_s3 into ls_s3.
        endif.

        if lv_satir = 0.
          exit.
        else.
          lv_satir = lv_satir - 1.
          lv_satir2 = lv_satir2 + 1.
        endif.
      enddo.
      if i_frmt = '1' or i_frmt is initial .
        concatenate ls_s3 ',' ls_s2 into e_sonuc.
      elseif i_frmt = '2'  .
        concatenate ls_s3 '.' ls_s2 into e_sonuc.
      endif.
    else.
      e_sonuc = ls_test_string .
    endif.


    e_sonuc_ = e_sonuc.


  else.



    if i_frmt = '2'.

      replace all occurrences of ',' in i_webtr_txt with space.
      replace all occurrences of ' ' in i_webtr_txt with space.
      split i_webtr_txt at '.' into  ls_s1 ls_s2.

    elseif i_frmt = '1'  or i_frmt is initial.

      replace all occurrences of '.' in i_webtr_txt with space.
      replace all occurrences of ' ' in i_webtr_txt with space.
      split i_webtr_txt at ',' into  ls_s1 ls_s2.

    endif.

    concatenate ls_s1 '.' ls_s2 into i_webtr_txt.
    condense i_webtr_txt no-gaps.
    e_webtr = i_webtr_txt.


  endif.


endfunction.
