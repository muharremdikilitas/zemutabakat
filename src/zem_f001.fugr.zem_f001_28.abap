FUNCTION ZEM_F001_28.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_FORMN) TYPE  ZEM_DE_001
*"     REFERENCE(I_SEQNO) TYPE  SEQNO
*"     REFERENCE(I_PARNR) TYPE  PARNR
*"  TABLES
*"      T_ATTACH TYPE  ZEM_TT024
*"----------------------------------------------------------------------

    data: ls_attach type zem_s025,
          ls_014   type zem_t014,
          lv_count type i.

    select count( * ) from zem_t014 into lv_count
        where formn eq i_formn
          and seqno eq i_seqno
          and parnr eq i_parnr.

    if lv_count le 10.

       loop at t_attach into ls_attach.  "#EC CI_NESTED
         move-corresponding ls_attach to ls_014.
         move i_formn to ls_014-formn.
         move i_seqno to ls_014-seqno.
         move i_parnr to ls_014-parnr.
         insert into zem_t014 values ls_014.
       endloop .

    endif.




ENDFUNCTION.
