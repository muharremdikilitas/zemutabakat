function zem_f002_05 .
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_OPERATION) TYPE  CHAR1 OPTIONAL
*"     VALUE(FORMN) TYPE  ZEM_DE_001 OPTIONAL
*"     VALUE(SEQNO) TYPE  SEQNO OPTIONAL
*"     VALUE(PARNR) TYPE  PARNR OPTIONAL
*"     VALUE(FGUID) TYPE  GUID_32 OPTIONAL
*"     VALUE(T_ATTACH) TYPE  ZEM_TT024 OPTIONAL
*"     VALUE(LV_TYPE) TYPE  CHAR100 OPTIONAL
*"  EXPORTING
*"     VALUE(T_ATTACH2) TYPE  ZEM_TT024
*"     VALUE(E_SUBRC) TYPE  SY-SUBRC
*"----------------------------------------------------------------------

  case i_operation .
    when '1' .
      delete from zem_t014 where formn eq formn
                            and  seqno eq seqno
                            and  parnr eq parnr
                            and  fguid eq fguid.
    when '2' .

      call function 'ZEM_F001_28'
        exporting
          i_formn  = formn
          i_seqno  = seqno
          i_parnr  = parnr
        tables
          t_attach = t_attach.


      clear: t_attach2 .

      select * from zem_t014 into corresponding fields of table t_attach2 "#EC CI_ALL_FIELDS_NEEDED
              where formn eq formn
                and seqno eq seqno
                and parnr eq parnr.

    when '3'.
      data : lt_t026 type standard table of zem_t026.
             "ls_t026 type zem_t026.

      select  MANDT
FTYPE
BUKRS
  from zem_t026  into table lt_t026  where bukrs eq formn+6(4) .
      read table lt_t026 TRANSPORTING NO FIELDS with key ftype = lv_type. "#EC CI_STDSEQ
      e_subrc = sy-subrc.

  endcase .

endfunction.
