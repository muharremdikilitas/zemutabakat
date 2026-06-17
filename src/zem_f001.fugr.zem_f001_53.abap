function zem_f001_53.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_MTYPE) TYPE  ZEM_DE_002
*"     REFERENCE(I_BUKRS) TYPE  BUKRS
*"     REFERENCE(I_GJAHR) TYPE  GJAHR
*"     REFERENCE(I_PERIO) TYPE  ZEM_DE_011
*"----------------------------------------------------------------------
  data : lt_t051_sort type standard table of zem_t051_short,
         ls_t051_sort type zem_t051_short,

         lt_t050_sort type standard table of zem_t050_short,
         ls_t050_sort type zem_t050_short,

         lt_zem_tt002 type zem_tt002,
         ls_zem_tt002 type zem_s002.

  if i_mtype = '03'.


    delete from zem_t051_short where bukrs = i_bukrs and gjahr = i_gjahr and perio =  i_perio."sildim
    commit work and wait.


    clear:lt_zem_tt002 , ls_zem_tt002 ,ls_t050_sort ,lt_t050_sort,ls_t051_sort ,lt_t051_sort.
    call function 'ZEM_F001_02'
      exporting
        i_mtype   = i_mtype
        i_bukrs   = i_bukrs
        i_gjahr   = i_gjahr
        i_alldoc  = 'X'
        i_perio   = i_perio
      tables
        e_stcdcol = lt_zem_tt002.

    loop at lt_zem_tt002 into ls_zem_tt002.

      clear:ls_t051_sort.

      ls_t051_sort-bukrs = i_bukrs.
      ls_t051_sort-gjahr = i_gjahr.
      ls_t051_sort-perio = i_perio.

      move :  ls_zem_tt002-stcd2 to  ls_t051_sort-stcd2,
              ls_zem_tt002-stcd1 to  ls_t051_sort-stcd1,
              ls_zem_tt002-land1 to  ls_t051_sort-land1,
              ls_zem_tt002-name1 to  ls_t051_sort-name1,
              ls_zem_tt002-invcn to  ls_t051_sort-invcn,
              ls_zem_tt002-dnetm to  ls_t051_sort-dnetm,
              ls_zem_tt002-dntam to  ls_t051_sort-dntam,
              ls_zem_tt002-waers to  ls_t051_sort-waers.
      append ls_t051_sort to lt_t051_sort.
    endloop.


    if lt_t051_sort is not initial.

      modify zem_t051_short  from table lt_t051_sort.
      commit work and wait.

    endif.

  elseif i_mtype = '04'.
    delete from zem_t050_short where bukrs = i_bukrs and gjahr = i_gjahr and perio =  i_perio."sildim
    commit work and wait.



    clear:lt_zem_tt002 , ls_zem_tt002 ,ls_t050_sort ,lt_t050_sort,ls_t051_sort ,lt_t051_sort.
    call function 'ZEM_F001_02'
      exporting
        i_mtype   = i_mtype
        i_bukrs   = i_bukrs
        i_gjahr   = i_gjahr
        i_alldoc  = 'X'
        i_perio   = i_perio
      tables
        e_stcdcol = lt_zem_tt002.

    loop at lt_zem_tt002 into ls_zem_tt002.
      clear:ls_t050_sort.
      ls_t050_sort-bukrs = i_bukrs.
      ls_t050_sort-gjahr = i_gjahr.
      ls_t050_sort-perio = i_perio.

      move :  ls_zem_tt002-stcd2 to  ls_t050_sort-stcd2,
              ls_zem_tt002-stcd1 to  ls_t050_sort-stcd1,
              ls_zem_tt002-land1 to  ls_t050_sort-land1,
              ls_zem_tt002-name1 to  ls_t050_sort-name1,
              ls_zem_tt002-invcn to  ls_t050_sort-invcn,
              ls_zem_tt002-dnetm to  ls_t050_sort-dnetm,
              ls_zem_tt002-dntam to  ls_t050_sort-dntam,
              ls_zem_tt002-waers to  ls_t050_sort-waers.

      append ls_t050_sort to lt_t050_sort.

    endloop.


    if lt_t050_sort is not initial.

      modify zem_t050_short  from table lt_t050_sort.
      commit work and wait.

    endif.
  endif.


endfunction.
