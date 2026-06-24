function zem_f001_16.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_FORMN) TYPE  ZEM_DE_001
*"     REFERENCE(I_GUUID) TYPE  SYSUUID_C
*"     REFERENCE(I_SEQNO) TYPE  SEQNO
*"     REFERENCE(I_PARNR) TYPE  PARNR
*"     REFERENCE(I_SPRAS) TYPE  SPRAS
*"  TABLES
*"      E_MINFO TYPE  ZEM_TT015
*"----------------------------------------------------------------------

  data : lv_seqno type seqno,
       "  lv_stcd2 type stcd2,
         lv_subrc type sy-subrc,
         ls_minfo type zem_s010,
         lv_tabix type sy-tabix.

  data : begin of ls_003,
           bukrs type bukrs,
           stcd2 type stcd2,
           accno type zem_de_005,
           mtype type zem_de_002,
         end of ls_003.

  data : ls_t001 type zem_t001,
         lt_t001 like table of ls_t001.

  select seqnr textl from zem_t001 into corresponding fields of ls_t001
          where spras eq i_spras
            and seqnr gt 142.  "#EC CI_NOORDER
    append ls_t001 to lt_t001.
  endselect.
  clear: ls_t001.

  perform control_form using    i_formn i_guuid i_parnr i_seqno
                       changing lv_subrc .

  check lv_subrc ne 1 .



  "hana deleted begin meozdemir 11.06.2018.
* select single *  from zem_t003 into CORRESPONDING FIELDS OF  ls_003
*                  where formn eq i_formn.
  "hana deleted end meozdemir 11.06.2018.

  "hana added begin meozdemir 11.06.2018.
  select * into corresponding fields of ls_003 "#EC CI_ALL_FIELDS_NEEDED
           from zem_t003 up to 1 rows
           where formn eq i_formn
       order by primary key.
  endselect.
  "hana added end meozdemir 11.06.2018.

  if ls_003-mtype eq '03' or ls_003-mtype eq '04'.
"--- Uyumluluk için ara tip ---
types: BEGIN OF ty_t003_compat,
        accno  type zem_t003-accno,
        budat  type zem_t003-budat,
        dcoun  type zem_t003-dcoun,
        ernam  type zem_t003-ernam,
        formn  type zem_t003-formn,
        gjahr  type zem_t003-gjahr,
        mstat  type zem_t003-mstat,
        mtype  type zem_t003-mtype,
        netwr  type zem_t003-netwr,
        perio  type zem_t003-perio,
        seqno  type zem_t003-seqno,
        shkzg  type zem_t003-shkzg,
        waers  type zem_t003-waers,
       END OF ty_t003_compat.

data: lt_t003_compat type standard table of ty_t003_compat,
      ls_t003_compat type ty_t003_compat.

"--- Veriyi al ---
select accno budat dcoun ernam formn gjahr mstat mtype netwr perio seqno shkzg waers
  from zem_t003
  into corresponding fields of table lt_t003_compat
  where accno = ls_003-accno
    and bukrs = ls_003-bukrs
    and mtype = ls_003-mtype
    and mstat ne 1 and mstat ne 7.  "#EC CI_NOORDER

"--- Hedef tabloya aktar ---
clear lt_t003_compat.
loop at lt_t003_compat into ls_t003_compat.
  clear ls_minfo.
  move-corresponding ls_t003_compat to ls_minfo.
  append ls_minfo to e_minfo.
endloop.

    sort e_minfo by formn ascending seqno descending.
    delete adjacent duplicates from e_minfo comparing perio gjahr formn.

  else.





"--- Veriyi al ---
select accno budat dcoun ernam formn gjahr mstat mtype netwr perio seqno shkzg waers
  from zem_t003
  into corresponding fields of table lt_t003_compat
  where accno = ls_003-accno
    and bukrs = ls_003-bukrs
    and mtype = ls_003-mtype
    and mstat ne 1 and mstat ne 7.  "#EC CI_NOORDER


clear ls_t003_compat.
loop at lt_t003_compat into ls_t003_compat.
  clear ls_minfo.
  move-corresponding ls_t003_compat to ls_minfo.
  append ls_minfo to e_minfo.
endloop.

    sort e_minfo by formn ascending seqno descending.
    delete adjacent duplicates from e_minfo comparing budat waers formn.

  endif.

  sort lt_t001 by seqnr.

  loop at e_minfo into ls_minfo.

    lv_tabix = sy-tabix.

    case ls_minfo-mtype.
        when '01'.
        clear ls_t001. read table lt_t001 into ls_t001 with key seqnr = '144' binary search.
        ls_minfo-mtext = ls_t001-textl.
        when '02'.
        clear ls_t001. read table lt_t001 into ls_t001 with key seqnr = '143' binary search.
        ls_minfo-mtext = ls_t001-textl.
      when '03'.
        clear ls_t001. read table lt_t001 into ls_t001 with key seqnr = '189' binary search.
        ls_minfo-mtext = ls_t001-textl.
      when '04'.
        clear ls_t001. read table lt_t001 into ls_t001 with key seqnr = '190' binary search.
        ls_minfo-mtext = ls_t001-textl.
    endcase.

    case ls_minfo-mstat.
      when 2.
        clear ls_t001. read table lt_t001 into ls_t001 with key seqnr = '171' binary search.
        ls_minfo-mstxt = ls_t001-textl.
      when 3.
        clear ls_t001. read table lt_t001 into ls_t001 with key seqnr = '172' binary search.
        ls_minfo-mstxt = ls_t001-textl.
      when 4.
        clear ls_t001. read table lt_t001 into ls_t001 with key seqnr = '271' binary search.
        ls_minfo-mstxt = ls_t001-textl.
    endcase.


    "hana deleted begin meozdemir 11.06.2018.
*  select single erdat from zem_t003 into ls_minfo-sdate
*                     where stcd2 eq ls_003-stcd2
*                       and bukrs eq ls_003-bukrs
*                       and formn eq ls_minfo-formn.
    "hana deleted end meozdemir 11.06.2018.

    "hana added begin meozdemir 11.06.2018.
    select erdat into ls_minfo-sdate from zem_t003 up to 1 rows
                                     where stcd2 eq ls_003-stcd2
                                       and bukrs eq ls_003-bukrs
                                       and formn eq ls_minfo-formn
               order by primary key.
    endselect.
    "hana added end meozdemir 11.06.2018.

    date  ls_minfo-sdate ls_minfo-sdate.
    netwr ls_minfo-netwr ls_minfo-netwr.

    select  max( seqno ) into lv_seqno from zem_t010
                                             where formn eq ls_minfo-formn.
    "hana deleted begin meozdemir 11.06.2018.
*  select single * from zem_t010
*                 where formn eq ls_minfo-formn
*                   and seqno eq lv_seqno
*                   and statu ne 1 and statu ne 7.
    "hana deleted end meozdemir 11.06.2018.

    "hana added begin meozdemir 11.06.2018.
    select APPDT
APPUZ
DCOUN
NETWR
PARNR
REASN
WAERS
  from zem_t010 into CORRESPONDING FIELDS OF zem_t010 up to 1 rows
              where formn eq ls_minfo-formn
              and seqno eq lv_seqno
              and statu ne 1 and statu ne 7
         order by primary key.
    endselect.
    "hana added end meozdemir 11.06.2018.

    move : zem_t010-appdt to ls_minfo-appdt ,
           zem_t010-reasn to ls_minfo-apprs ,
           zem_t010-netwr to ls_minfo-appnt ,
           zem_t010-waers to ls_minfo-appwr ,
           zem_t010-dcoun to ls_minfo-appdc ,
           zem_t010-appuz to ls_minfo-appuz .

    date  ls_minfo-appdt ls_minfo-appdt.
    uzeit ls_minfo-appuz ls_minfo-appuz.

    select NAME1
      NAMEV from zem_t015 into CORRESPONDING FIELDS OF zem_t015 where parnr eq zem_t010-parnr .  "#EC CI_NOORDER
      ENDSELECT.

    concatenate zem_t015-name1 zem_t015-namev into ls_minfo-appnm separated by space.

    if ls_minfo-seqno eq lv_seqno.
      modify e_minfo from ls_minfo.
    else.
      delete e_minfo index lv_tabix.
    endif.

    clear : ls_minfo , zem_t010, zem_t003 .

  endloop.

endfunction.
