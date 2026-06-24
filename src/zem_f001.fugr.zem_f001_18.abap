function zem_f001_18.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_BUKRS) TYPE  BUKRS
*"  EXPORTING
*"     VALUE(E_USRSETTINGS) TYPE  ZEM_S015
*"     VALUE(E_USERS) TYPE  ZEM_TT026
*"     VALUE(E_LANGUAGE) TYPE  STRING
*"     VALUE(E_SABIT_DIL) TYPE  STRING
*"----------------------------------------------------------------------

  types:BEGIN OF tt_t101_sel,
    seqnr type zem_t101-SEQNR,
     spras type zem_t101-SPRAS,
     textl type zem_t101-TEXTL,
    END OF tt_t101_sel.

  data : lt_t100  type standard table of zem_t100,
         ls_t100  type zem_t100,
         lt_t101  type standard table of tt_t101_sel,
         ls_t101  type tt_t101_sel,
         lv_spras type char1.


  select
UNAME
ENAME
EMAIL
TELNO
FAXNO
AUTYP
SPRAS
   from zem_t009 into corresponding fields of e_usrsettings up to 1 rows
                                                   where uname eq sy-uname
                                                     and bukrs eq i_bukrs ORDER BY PRIMARY KEY.
    ENDSELECT.


data: lt_users type table of zem_t009.
  select mandt bukrs uname spras ename email telno faxno autyp from zem_t009 into corresponding fields of table lt_users where bukrs eq i_bukrs.  "#EC CI_NOORDER

e_users = lt_users .

  select single  * from zem_t005 into corresponding fields of e_usrsettings "#EC CI_ALL_FIELDS_NEEDED
*    up to 1 rows
    where bukrs = i_bukrs.
*  endselect.


  if e_usrsettings-spras is initial.
    e_usrsettings-spras = 'TR'.
  endif.


  call function 'CONVERSION_EXIT_ISOLA_INPUT'
    exporting
      input  = e_usrsettings-spras
    importing
      output = lv_spras.





  select mandt seqnr spras textl from zem_t100 into CORRESPONDING FIELDS OF table lt_t100 where spras = e_usrsettings-spras or spras = lv_spras.  "#EC CI_NOORDER
  sort lt_t100 ascending by seqnr.

  e_language = '['.

  loop at lt_t100 into ls_t100.
    if sy-tabix = 1.
      concatenate  e_language  '"' ls_t100-textl  '"' into e_language .
    else.
      concatenate  e_language  ',"' ls_t100-textl  '"' into e_language .
    endif.
  endloop.

  concatenate e_language ']'  into e_language .


  select seqnr spras textl from zem_t101 into corresponding fields of table lt_t101 where spras = e_usrsettings-spras or spras = lv_spras.  "#EC CI_NOORDER
  sort lt_t101 ascending by seqnr.

  e_sabit_dil = '['.
  loop at lt_t101 into ls_t101.
    if sy-tabix = 1.
      concatenate  e_sabit_dil  '"' ls_t101-textl  '"' into e_sabit_dil .
    else.
      concatenate  e_sabit_dil  ',"' ls_t101-textl  '"' into e_sabit_dil .
    endif.
  endloop.
  concatenate e_sabit_dil ']'  into e_sabit_dil .



  select ddtext into e_usrsettings-autnm1 from dd07t up to 1 rows  where domname eq 'ZEM_DE_029'
                                                                  and ( ddlanguage = e_usrsettings-spras or ddlanguage = lv_spras )
                                                                  and domvalue_l eq e_usrsettings-autyp order by primary key.
  endselect.


endfunction.
