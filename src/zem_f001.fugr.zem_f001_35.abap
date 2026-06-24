function zem_f001_35.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_SPRAS) TYPE  SPRAS
*"  EXPORTING
*"     REFERENCE(E_JSON) TYPE  STRING
*"----------------------------------------------------------------------

  data : lt_t001 type table of zem_t001 .

  select MANDT
SEQNR
SPRAS
TEXTL from zem_t001 into corresponding fields of table lt_t001
          where spras eq i_spras
            and seqnr gt 142.  "#EC CI_NOORDER

  sort lt_t001 by seqnr .

  create object go_serializer
    exporting
      i_data = lt_t001[].

  go_serializer->serialize( ).
  e_json = go_serializer->get_data( ) .

endfunction.
