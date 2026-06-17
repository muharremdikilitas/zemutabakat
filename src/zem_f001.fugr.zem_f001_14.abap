function zem_f001_14 .
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_MTYPE) TYPE  ZEM_DE_002 OPTIONAL
*"     VALUE(I_BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(I_GJAHR) TYPE  GJAHR OPTIONAL
*"     VALUE(I_PERIO) TYPE  ZEM_DE_011 OPTIONAL
*"     REFERENCE(I_STATU) TYPE  ZEM_DE_032
*"  TABLES
*"      E_DATA TYPE  ZEM_TT014
*"----------------------------------------------------------------------
*
  tables : zem_t011 , zem_t054 .

  move : i_bukrs to zem_t054-bukrs ,
         i_gjahr to zem_t054-gjahr ,
         i_perio to zem_t054-perio .

  loop at e_data .
    move-corresponding e_data to zem_t054 .
    case i_mtype .
      when '03' . modify zem_t054 from zem_t054 .
      when '04' . modify zem_t055 from zem_t054 .
    endcase .
  endloop .


"hana deleted begin meozdemir 11.06.2018.
*  select single * from zem_t011 where bukrs eq i_bukrs
*                                and   gjahr eq i_gjahr
*                                and   perio eq i_perio
*                                and   mtype eq i_mtype .
"hana deleted end meozdemir 11.06.2018.


"hana added begin meozdemir 11.06.2018.
        select erdat ernam erzet statu from zem_t011 into CORRESPONDING FIELDS OF zem_t011 up to 1 rows "#EC CI_ALL_FIELDS_NEEDED
                 where bukrs eq i_bukrs
                 and   gjahr eq i_gjahr
                 and   perio eq i_perio
                 and   mtype eq i_mtype
           order by primary key.
       endselect.
"hana added end meozdemir 11.06.2018.

  zem_t011-statu = i_statu  .
  zem_t011-erdat = sy-datum .
  zem_t011-ernam = sy-uname .
  zem_t011-erzet = sy-uzeit .

  modify zem_t011 .

endfunction.
