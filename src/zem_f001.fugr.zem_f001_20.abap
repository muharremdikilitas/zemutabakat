function zem_f001_20.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_KUNNR) TYPE  KUNNR OPTIONAL
*"     VALUE(I_LIFNR) TYPE  LIFNR OPTIONAL
*"     VALUE(I_PARTNER) TYPE  KUNNR OPTIONAL
*"     VALUE(I_STCD2) TYPE  STCD2 OPTIONAL
*"     VALUE(I_BUKRS) TYPE  BUKRS OPTIONAL
*"     VALUE(I_BPID) TYPE  KUNNR OPTIONAL
*"  EXPORTING
*"     REFERENCE(BAINT) TYPE  XUBNAME
*"     REFERENCE(BSINT) TYPE  XUBNAME
*"     REFERENCE(ACINT) TYPE  XUBNAME
*"     REFERENCE(ACNAM) TYPE  TEXT100
*"     REFERENCE(PRSJS) TYPE  STRING
*"----------------------------------------------------------------------


  types: BEGIN OF ty_lt_t015_sel,
mandt type zem_t015-mandt,
PARNR type zem_t015-parnr,
ACCNO     type zem_t015-accno,
BTYPE     type zem_t015-btype,
BUKRS     type zem_t015-bukrs,
NAME1     type zem_t015-name1,
NAMEV     type zem_t015-namev,
EMAIL      type zem_t015-email,
TELNR       type zem_t015-telnr,
FAXNR       type zem_t015-faxnr,
PAFKT       type zem_t015-pafkt,
    END OF ty_lt_t015_sel.








  data : ls_t017       type zem_t017,
         lt_t015       type table of ty_lt_t015_sel,
         ls_t015       type ty_lt_t015_sel,
         lt_t015_eimza type table of zem_t015_eimza,
         ls_t015_eimza type zem_t015_eimza,
         lv_accno      type zem_de_005,
         lv_name1      type text100,
         lv_count      type i,
         lv_tabix      type i,
         lv_eimza      type char1,
         lv_str1       type string,
         lv_text       type text20.

*  select * from zem_t005 up to 1 rows order by primary key. "#EC CI_ALL_FIELDS_NEEDED
*  endselect.


  if i_bpid is not initial.

    select * into corresponding fields of ls_t017 "#EC CI_ALL_FIELDS_NEEDED
          from zem_t017 as t017
   left outer join kna1 as k1 on t017~accno eq k1~kunnr
       where t017~accno eq i_bpid
         and t017~btype eq 'B'
         and t017~bukrs eq i_bukrs order by t017~accno.
    endselect.

    select single name1 from kna1 into lv_name1 where kunnr eq i_bpid.

    if lv_name1 is  initial.

      select * into corresponding fields of ls_t017 from zem_t017 as t017 "#EC CI_ALL_FIELDS_NEEDED
                                             left outer join lfa1 as k1 on t017~accno eq k1~lifnr
                                                 where t017~accno eq i_bpid
                                                   and t017~btype eq 'B'
                                                   and t017~bukrs eq i_bukrs order by t017~accno.
      endselect.

      select single name1 from lfa1 into lv_name1 where lifnr eq i_bpid.
      perform user_exit_account_name(zem_p000) using 'K' i_bpid changing lv_name1 .   "#EC PF_NUM_ARG

    else.

      perform user_exit_account_name(zem_p000) using 'D' i_bpid changing lv_name1 .   "#EC PF_NUM_ARG

    endif.

    baint = ls_t017-bares.
    bsint = ls_t017-bsres.
    acint = ls_t017-cares.
    acnam = lv_name1.

    clear ls_t017.

    call function 'CONVERSION_EXIT_ALPHA_INPUT'
      exporting
        input  = i_bpid
      importing
        output = lv_accno.

    select mandt
           PARNR
           ACCNO
           BTYPE
           BUKRS
           NAME1
           NAMEV
           EMAIL
           TELNR
           FAXNR
           PAFKT
       from zem_t015
             into corresponding fields of table lt_t015
            where accno eq lv_accno
              and btype eq 'B'
              and bukrs eq i_bukrs.

    describe table lt_t015 lines lv_count.

    loop at lt_t015 into ls_t015.

      lv_tabix = sy-tabix.

      select ddtext into lv_text from dd07t up to 1 rows
                                 where domname eq 'ZEM_DO_040'
                                 and   domvalue_l eq ls_t015-pafkt order by primary key.
      endselect.

      if lv_count ne lv_tabix.

        concatenate lv_str1 '{"parnr":"'          ls_t015-parnr
                           '","namev":"'          ls_t015-namev
                           '","name1":"'          ls_t015-name1
                           '","paftx":"'          lv_text
                           '","pafkt":"'          ls_t015-pafkt '"},' into lv_str1.
      else.

        concatenate lv_str1 '{"parnr":"'          ls_t015-parnr
                           '","namev":"'          ls_t015-namev
                           '","name1":"'          ls_t015-name1
                           '","paftx":"'          lv_text
                           '","pafkt":"'          ls_t015-pafkt '"}' into lv_str1.
      endif.


      clear: ls_t015, lv_text.
    endloop.

  elseif i_kunnr is not initial.


    select * into corresponding fields of ls_t017 "#EC CI_ALL_FIELDS_NEEDED
         from zem_t017 as t017 left outer join kna1 as k1 on t017~accno eq k1~kunnr

              where t017~accno eq i_kunnr
                and t017~btype eq 'D'
                and t017~bukrs eq i_bukrs  order by t017~accno.

    endselect.


    select single name1 from kna1 into lv_name1 where kunnr eq i_kunnr.

    perform user_exit_account_name(zem_p000) using 'D'    "#EC PF_NUM_ARG
                                                   i_kunnr
                                          changing lv_name1 .

    baint = ls_t017-bares.
    bsint = ls_t017-bsres.
    acint = ls_t017-cares.
    acnam = lv_name1.

    clear ls_t017.

    call function 'CONVERSION_EXIT_ALPHA_INPUT'
      exporting
        input  = i_kunnr
      importing
        output = lv_accno.

    select mandt
           PARNR
           ACCNO
           BTYPE
           BUKRS
           NAME1
           NAMEV
           EMAIL
           TELNR
           FAXNR
           PAFKT
       from zem_t015  into corresponding fields of table lt_t015 where accno eq lv_accno
                                                                         and btype eq 'D'
                                                                         and bukrs eq i_bukrs.

    select * from zem_t015_eimza  into corresponding fields of table lt_t015_eimza where accno eq lv_accno "#EC CI_ALL_FIELDS_NEEDED
                                                                                     and btype eq 'D'
                                                                                     and bukrs eq i_bukrs.

    describe table lt_t015 lines lv_count.
    sort lt_t015_eimza by parnr.
    loop at lt_t015 into ls_t015.

      lv_tabix = sy-tabix.

      clear:ls_t015_eimza,lv_eimza.
      read table lt_t015_eimza into ls_t015_eimza with key parnr = ls_t015-parnr binary search.
      if ls_t015_eimza is not initial.
        move-corresponding ls_t015_eimza to ls_t015.
        lv_eimza = 'X'.
      endif.

      select ddtext into lv_text from dd07t up to 1 rows
                                 where domname eq 'ZEM_DO_040'
                              and   domvalue_l eq ls_t015-pafkt order by primary key.
      endselect.



      if lv_count ne lv_tabix.

        concatenate lv_str1 '{"parnr":"'          ls_t015-parnr
                           '","namev":"'          ls_t015-namev
                           '","name1":"'          ls_t015-name1
                           '","eimza":"'          lv_eimza
                           '","tc":"'             ls_t015_eimza-stcd2
                           '","paftx":"'          lv_text
                           '","pafkt":"'          ls_t015-pafkt '"},' into lv_str1.
      else.

        concatenate lv_str1 '{"parnr":"'          ls_t015-parnr
                           '","namev":"'          ls_t015-namev
                           '","name1":"'          ls_t015-name1
                           '","eimza":"'          lv_eimza
                           '","tc":"'             ls_t015_eimza-stcd2
                           '","paftx":"'          lv_text
                           '","pafkt":"'          ls_t015-pafkt '"}' into lv_str1.
      endif.

      clear: ls_t015, lv_text.


    endloop.

  elseif i_lifnr is not initial.

    select * into corresponding fields of ls_t017 "#EC CI_ALL_FIELDS_NEEDED
         from zem_t017 as t017 left outer join lfa1 as ll on t017~accno eq ll~lifnr up to 1 rows
            where t017~accno eq i_lifnr
              and t017~btype eq 'K'
              and t017~bukrs eq i_bukrs order by ll~lifnr.
    endselect.

    select single name1 from lfa1 into lv_name1
            where lifnr eq i_lifnr.

    baint = ls_t017-bares.
    bsint = ls_t017-bsres.
    acint = ls_t017-cares.
    acnam = lv_name1.

    clear ls_t017.

    call function 'CONVERSION_EXIT_ALPHA_INPUT'
      exporting
        input  = i_lifnr
      importing
        output = lv_accno.

    select
      mandt
      PARNR
      ACCNO
      BTYPE
      BUKRS
      NAME1
      NAMEV
      EMAIL
      TELNR
      FAXNR
      PAFKT
       from zem_t015 into corresponding fields of table lt_t015 where accno eq lv_accno
                                                                        and btype eq 'K'
                                                                        and bukrs eq i_bukrs.

    select * from zem_t015_eimza into corresponding fields of table lt_t015_eimza  where accno eq lv_accno "#EC CI_ALL_FIELDS_NEEDED
                                                                                    and btype eq 'K'
                                                                                    and bukrs eq i_bukrs.
    describe table lt_t015 lines lv_count.
    sort lt_t015_eimza by parnr.
    loop at lt_t015 into ls_t015.

      lv_tabix = sy-tabix.

      clear:ls_t015_eimza,lv_eimza.
      read table lt_t015_eimza into ls_t015_eimza with key parnr = ls_t015-parnr binary search.
      if ls_t015_eimza is not initial.
        move-corresponding ls_t015_eimza to ls_t015.
        lv_eimza = 'X'.
      endif.

      select ddtext into lv_text from dd07t up to 1 rows
                                 where domname eq 'ZEM_DO_040'
                                 and   domvalue_l eq ls_t015-pafkt
                   order by primary key.
      endselect.

      if lv_count ne lv_tabix.

        concatenate lv_str1 '{"parnr":"'          ls_t015-parnr
                           '","namev":"'          ls_t015-namev
                           '","name1":"'          ls_t015-name1
                           '","eimza":"'          lv_eimza
                           '","tc":"'             ls_t015_eimza-stcd2
                           '","paftx":"'          lv_text
                           '","pafkt":"'          ls_t015-pafkt '"},' into lv_str1.
      else.

        concatenate lv_str1 '{"parnr":"'          ls_t015-parnr
                           '","namev":"'          ls_t015-namev
                           '","name1":"'          ls_t015-name1
                           '","eimza":"'          lv_eimza
                           '","tc":"'             ls_t015_eimza-stcd2
                           '","paftx":"'          lv_text
                           '","pafkt":"'          ls_t015-pafkt '"}' into lv_str1.
      endif.
      clear: ls_t015, lv_text.
    endloop.

  elseif i_partner is not initial .

**********************************************************************

    select BARES
BSRES
CARES
       into corresponding fields of ls_t017
         from zem_t017 as t017
         where t017~accno eq i_partner
         and t017~btype eq 'A'
         and t017~bukrs eq i_bukrs
      order by t017~accno.
    endselect.

    perform user_exit_account_name(zem_p000) using    'A'   "#EC PF_NUM_ARG
                                                      i_partner
                                             changing lv_name1 .

    baint = ls_t017-bares.
    bsint = ls_t017-bsres.
    acint = ls_t017-cares.
    acnam = lv_name1.

    clear ls_t017.

    call function 'CONVERSION_EXIT_ALPHA_INPUT'
      exporting
        input  = i_partner
      importing
        output = lv_accno.

    select
      mandt
      PARNR
      ACCNO
      BTYPE
      BUKRS
      NAME1
      NAMEV
      EMAIL
      TELNR
      FAXNR
      PAFKT
       from zem_t015
             into CORRESPONDING FIELDS OF  table lt_t015
            where accno eq lv_accno
              and btype eq 'A'
              and bukrs eq i_bukrs.

    describe table lt_t015 lines lv_count.

    loop at lt_t015 into ls_t015.

      lv_tabix = sy-tabix.

      select ddtext into lv_text from dd07t up to 1 rows
                                 where domname eq 'ZEM_DO_040'
                                 and   domvalue_l eq ls_t015-pafkt
                    order by primary key.
      endselect.

      if lv_count ne lv_tabix.

        concatenate lv_str1 '{"parnr":"'          ls_t015-parnr
                           '","namev":"'          ls_t015-namev
                           '","name1":"'          ls_t015-name1
                           '","paftx":"'          lv_text
                           '","pafkt":"'          ls_t015-pafkt '"},' into lv_str1.
      else.
        concatenate lv_str1 '{"parnr":"'          ls_t015-parnr
                           '","namev":"'          ls_t015-namev
                           '","name1":"'          ls_t015-name1
                           '","paftx":"'          lv_text
                           '","pafkt":"'          ls_t015-pafkt '"}' into lv_str1.
      endif.


      clear: ls_t015, lv_text.
    endloop.


**********************************************************************
  endif.

  concatenate  '[' lv_str1 ']' into prsjs.

endfunction.
