FUNCTION ZEM_F001_21.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_KUNNR) TYPE  KUNNR OPTIONAL
*"     REFERENCE(I_LIFNR) TYPE  LIFNR OPTIONAL
*"     REFERENCE(I_BAINT) TYPE  XUBNAME
*"     REFERENCE(I_BSINT) TYPE  XUBNAME
*"     REFERENCE(I_ACINT) TYPE  XUBNAME
*"     REFERENCE(I_BUKRS) TYPE  BUKRS
*"     REFERENCE(I_CASE) TYPE  CHAR1 OPTIONAL
*"  EXPORTING
*"     REFERENCE(E_SUBRC) TYPE  SY-SUBRC
*"----------------------------------------------------------------------

  data : lv_count  type i.
  data : lv_count2 type i.

  if i_kunnr is not initial.

    select count( * ) from zem_t017 into lv_count where accno eq i_kunnr
                                                    and bukrs eq i_bukrs
                                                    and btype eq 'D'.
    select count( * ) from i_customer into @lv_count2 where customer eq @i_kunnr.

    if lv_count eq 0 and lv_count2 gt 0.

        move : i_bukrs to zem_t017-bukrs,
               i_kunnr to zem_t017-accno,
               'D'     to zem_t017-btype.

        modify zem_t017.

    endif.
    clear: lv_count, lv_count2.

    if i_case eq 'T'.

     if i_baint is not initial.

      update zem_t017 set bares = i_baint
                    where accno eq i_kunnr
                      and btype eq 'D'
                      and bukrs eq i_bukrs.
     endif.

     if i_bsint is not initial.
      update zem_t017 set bsres = i_bsint
                    where accno eq i_kunnr
                      and btype eq 'D'
                      and bukrs eq i_bukrs.
     endif.

     if i_acint is not initial.
      update zem_t017 set cares = i_acint
                    where accno eq i_kunnr
                      and btype eq 'D'
                      and bukrs eq i_bukrs.
     endif.

    else.

      update zem_t017 set bares = i_baint
                          bsres = i_bsint
                          cares = i_acint
                    where accno eq i_kunnr
                      and btype eq 'D'
                      and bukrs eq i_bukrs.

    endif.

    e_subrc = sy-subrc.

  elseif i_lifnr is not initial.

    select count( * ) from zem_t017 into lv_count where accno eq i_lifnr
                                                    and bukrs eq i_bukrs
                                                    and btype eq 'K'.
    select count( * ) from i_supplier into @lv_count2 where supplier eq @i_lifnr.

    if lv_count eq 0 and lv_count2 gt 0.

        move : i_bukrs to zem_t017-bukrs,
               i_lifnr to zem_t017-accno,
               'K'     to zem_t017-btype.

        modify zem_t017.

    endif.

    clear: lv_count, lv_count2.

    if i_case eq 'T'.

     if i_baint is not initial.
      update zem_t017 set bares = i_baint
                    where accno eq i_lifnr
                      and btype eq 'K'
                      and bukrs eq i_bukrs.
     endif.

     if i_bsint is not initial.
      update zem_t017 set bsres = i_bsint
                    where accno eq i_lifnr
                      and btype eq 'K'
                      and bukrs eq i_bukrs.
     endif.

     if i_acint is not initial.
      update zem_t017 set cares = i_acint
                    where accno eq i_lifnr
                      and btype eq 'K'
                      and bukrs eq i_bukrs.
     endif.

    else.

      update zem_t017 set bares = i_baint
                          bsres = i_bsint
                          cares = i_acint
                    where accno eq i_lifnr
                      and btype eq 'K'
                      and bukrs eq i_bukrs.

    endif.

    e_subrc = sy-subrc.

  endif.


ENDFUNCTION.
