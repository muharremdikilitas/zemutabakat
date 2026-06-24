function zem_f002_05 .
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_OPERATION) TYPE  CHAR1 OPTIONAL
*"     VALUE(I_FORMN) TYPE  ZEM_DE_001 OPTIONAL
*"     VALUE(I_SEQNO) TYPE  SEQNO OPTIONAL
*"     VALUE(I_PARNR) TYPE  PARNR OPTIONAL
*"     VALUE(I_FGUID) TYPE  GUID_32 OPTIONAL
*"     VALUE(I_ATTACH) TYPE  ZEM_TT024 OPTIONAL
*"     VALUE(I_TYPE) TYPE  CHAR100 OPTIONAL
*"  EXPORTING
*"     VALUE(E_ATTACH2) TYPE  ZEM_TT024
*"     VALUE(E_SUBRC) TYPE  SY-SUBRC
*"----------------------------------------------------------------------

  case i_operation .
    when '1' .
      delete from zem_t014 where formn eq i_formn
                            and  seqno eq i_seqno
                            and  parnr eq i_parnr
                            and  fguid eq i_fguid.
    when '2' .

      call function 'ZEM_F001_28'
        exporting
          i_formn  = i_formn
          i_seqno  = i_seqno
          i_parnr  = i_parnr
        tables
          t_attach = i_attach.


      clear: e_attach2 .

      select * from zem_t014 into corresponding fields of table e_attach2 "#EC CI_ALL_FIELDS_NEEDED
              where formn eq i_formn
                and seqno eq i_seqno
                and parnr eq i_parnr.  "#EC CI_NOORDER

    when '3'.
      data : lt_t026 type standard table of zem_t026.
             "ls_t026 type zem_t026.

      select  MANDT
FTYPE
BUKRS
  from zem_t026  into table lt_t026  where bukrs eq i_formn+6(4) .  "#EC CI_NOORDER
      read table lt_t026 TRANSPORTING NO FIELDS with key ftype = i_type. "#EC CI_STDSEQ
      e_subrc = sy-subrc.

  endcase .

endfunction.
