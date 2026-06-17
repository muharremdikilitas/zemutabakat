*&**********************************************************************
*&                         Medepia IT Consulting                       *
*&**********************************************************************
*&  Program : ZEM_P004                                                 *
*&  Version : 1.0                      Date  : 23.08.2016              *
*&  T.Code  :                          Owner : medepia IT Consulting   *
*&**********************************************************************
*&  Program Description:                                               *
*&  E Mutabakat Veri Temizleme                                         *
*&**********************************************************************
*&  Program - Changes                                                  *
*&  +-----------------------------------------------------------------+*
*&  | Programmer    | Title / Change                                  |*
*&  +-----------------------------------------------------------------+*
*&  | OKAYA   | NEW                                                   |*
*&  +-----------------------------------------------------------------+*
************************************************************************
report  zem_p004.

* Data ..

tables : zem_t050.

* Selection Screen ..

selection-screen  begin of block  blk1 with frame title text-001.
parameters : p_bukrs like zem_t050-bukrs obligatory,
             p_gjahr like zem_t050-gjahr obligatory,
             p_perio like zem_t050-perio obligatory.
selection-screen end of block blk1 .


selection-screen  begin of block  blk2 with frame title text-001.
parameters : p_mtbkt as checkbox,
             p_bynnm  as checkbox.
selection-screen end of block blk2 .

*
initialization .

*
start-of-selection.

  perform delt.

end-of-selection.

*&---------------------------------------------------------------------*
*&      form  delt
*&---------------------------------------------------------------------*
form delt .
*
  if p_mtbkt eq 'X' and p_bynnm eq 'X'.

    perform delete using 'ZEM_T050'.
    perform delete using 'ZEM_T051'.
    perform delete using 'ZEM_T052'.
    perform delete using 'ZEM_T053'.
    perform delete using 'ZEM_T011'.

  elseif p_mtbkt eq 'X'.

    perform delete using 'ZEM_T050'.
    perform delete using 'ZEM_T051'.

    delete from zem_t011
    where bukrs eq p_bukrs
    and gjahr eq p_gjahr
    and perio eq p_perio
    and statu eq '1'.

  elseif p_bynnm eq 'X'.

    perform delete using 'ZEM_T052'.
    perform delete using 'ZEM_T053'.

    delete from zem_t011
    where bukrs eq p_bukrs
    and gjahr eq p_gjahr
    and perio eq p_perio
    and statu ne '1'.

  else.
    message 'Seçeneklerden en az birini seçmelisiniz' type 'W'.
  endif.

  if sy-subrc = 0 .
    message 'Veriler Silindi' type 'S' .
  else.
    message 'Veriler silinemedi' type 'W'.
  endif.

endform.                    " delt

*&---------------------------------------------------------------------*
*&      form  delete
*&---------------------------------------------------------------------*
form delete using p_tblnm.
*
  delete from (p_tblnm) where bukrs eq p_bukrs
                        and gjahr eq p_gjahr
                        and perio eq p_perio.

endform.                    " delete
