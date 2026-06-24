function zem_f001_40.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_PERIO) TYPE  ZEM_DE_011 OPTIONAL
*"     VALUE(I_GJAHR) TYPE  GJAHR OPTIONAL
*"     VALUE(I_MTYPE) TYPE  ZEM_DE_002 OPTIONAL
*"     VALUE(I_BUKRS) TYPE  ZEM_TT033 OPTIONAL
*"     VALUE(I_SUSER) TYPE  ZEM_DE_086 OPTIONAL
*"  EXPORTING
*"     REFERENCE(E_DBRD) TYPE  ZEM_S013
*"     REFERENCE(E_BUKRS) TYPE  ZEM_TT033
*"----------------------------------------------------------------------


  data: "lv_budat  type char10,
        lv_erdat  type zem_de_026,
        lv_erdat2 type zem_de_026,
"        lv_bukrs  type bukrs,
        ls_bukrs  type rng_bukrs.

  if i_perio is not initial.
    gr_perio_opt-sign = 'I'.
    gr_perio_opt-option = 'EQ'.
    gr_perio_opt-low = i_perio.
    append gr_perio_opt.
  endif.

  if i_gjahr is not initial.
    gr_gjahr_opt-sign = 'I'.
    gr_gjahr_opt-option = 'EQ'.
    gr_gjahr_opt-low = i_gjahr.
    append gr_gjahr_opt.
  endif.

  if i_mtype is not initial.
    gr_mtype_opt-sign = 'I'.
    gr_mtype_opt-option = 'EQ'.
    gr_mtype_opt-low = i_mtype.
    append gr_mtype_opt.
  endif.

  if i_suser is not initial.
    gr_suser_opt-sign = 'I'.
    gr_suser_opt-option = 'EQ'.
    gr_suser_opt-low = i_suser.
    append gr_suser_opt.
  endif.

  if i_bukrs is initial.
"hana deleted begin meozdemir 11.06.2018.
*    select single bukrs from zem_t009 into ls_bukrs-low where uname eq sy-uname.
"hana deleted end meozdemir 11.06.2018.

"hana added begin meozdemir 11.06.2018.
     select bukrs into ls_bukrs-low from zem_t009 up to 1 rows
                                    where uname eq sy-uname
                  order by primary key.
     endselect.
"hana added end meozdemir 11.06.2018.

    if ls_bukrs-low is not initial.
    ls_bukrs-sign = 'I'.
    ls_bukrs-option = 'EQ'.
    append ls_bukrs to i_bukrs.
    endif.
  endif.


  concatenate i_gjahr i_perio '01' into lv_erdat.
  concatenate i_gjahr i_perio '31' into lv_erdat2.


  if i_perio is not initial and i_gjahr is not initial.

    gr_erdat_opt-sign = 'I'.
    gr_erdat_opt-option = 'BT'.
    gr_erdat_opt-low = lv_erdat.
    gr_erdat_opt-high = lv_erdat2.
    append gr_erdat_opt.

  elseif i_perio is initial and i_gjahr is not initial.

    gr_erdat_opt-sign = 'I'.
    gr_erdat_opt-option = 'EQ'.
    gr_erdat_opt-low = lv_erdat.

    append gr_erdat_opt.

  endif.

  data  : lv_count   type int4,
          lv_formn   type zem_de_001,
          lv_seqno   type seqno.


  types: BEGIN OF tt_mdata_sel,
    mstat type zem_s010-MSTAT,
    netwr type zem_s010-NETWR,
    ernam  type zem_s010-ERNAM,
    formn  type zem_s010-FORMN,
    seqno  type zem_s010-SEQNO,
    end of tt_mdata_sel.

  data  : lv_mdata    type table of tt_mdata_sel,
          ls_lv_mdata type zem_s010,
          lv_acpct type int4,
          lv_refct type int4,
          lv_expct type int4,
          lv_unsct type int4.

  clear : zem_t003.

  data : begin of lt_t003 occurs 0,
           formn type zem_de_001,
         end of lt_t003.

* Yeniden Gönderilen Mutabakat Sayısı
  if i_mtype eq '03' or i_mtype eq '04'.

    select FORMN
          MSTAT from zem_t003 into CORRESPONDING FIELDS OF zem_t003
            where seqno ne '001'       and
                  perio in gr_perio_opt and
                  gjahr in gr_gjahr_opt and
                  bukrs in i_bukrs     and
                  mtype in gr_mtype_opt and
                  ernam in gr_suser_opt.  "#EC CI_NOORDER

      select max( seqno ) into lv_seqno from zem_t003 where formn eq zem_t003-formn.


      lv_formn = zem_t003-formn.

      clear: zem_t003.

"hana deleted begin mozdemie 11.06.2018
*      select single * from  zem_t003
*               where formn eq lv_formn and
*                     perio in gr_perio_opt and
*                     gjahr in gr_gjahr_opt and
*                     bukrs in i_bukrs and
*                     seqno eq lv_seqno    and
*                     ernam in gr_suser_opt.
"hana deleted end mozdemie 11.06.2018

 "hana added begin mozdemir 11.06.2018
      select formn mstat from zem_t003 INTO CORRESPONDING FIELDS OF zem_t003 up to 1 rows
                            where formn eq lv_formn    and
                                  perio in gr_perio_opt and
                                  gjahr in gr_gjahr_opt and
                                  bukrs in i_bukrs     and
                                  seqno eq lv_seqno    and
                                  ernam in gr_suser_opt
                            order by primary key.
      endselect.
 "hana added end mozdemir 11.06.2018

      read table lt_t003 with key formn = zem_t003-formn transporting no fields.  "#EC CI_STDSEQ
      if sy-subrc ne 0 and zem_t003-mstat ne '5'.

        move zem_t003-formn to lt_t003.
        append lt_t003.

      endif.

      clear: lv_count,lv_seqno, zem_t003.

    endselect.

  elseif i_mtype eq '01' or i_mtype eq '02'.

    select formn mstat from zem_t003 into  CORRESPONDING FIELDS OF zem_t003
          where seqno ne '001'       and
*               erdat in gr_erdat_opt and
                perio in gr_perio_opt and
                gjahr in gr_gjahr_opt and
                bukrs in i_bukrs and
                mtype in gr_mtype_opt and
                ernam in gr_suser_opt.  "#EC CI_NOORDER

      select max( seqno ) into lv_seqno from zem_t003 where formn eq zem_t003-formn.

      lv_formn = zem_t003-formn.

      clear: zem_t003.
"hana deleted begin mozdemir 11.06.2018
*      select single * from  zem_t003
*               where formn eq lv_formn and
**                  erdat in gr_erdat_opt and
*                     perio in gr_perio_opt and
*                     gjahr in gr_gjahr_opt and
*                     bukrs in i_bukrs and
*                     seqno eq lv_seqno    and
*                     ernam in gr_suser_opt.
"hana deleted end mozdemir 11.06.2018

"hana added begin mozdemir 11.06.2018
      select formn mstat from zem_t003 into CORRESPONDING FIELDS OF zem_t003 up to 1 rows
               where formn eq lv_formn and
*                  erdat in gr_erdat_opt and
                     perio in gr_perio_opt and
                     gjahr in gr_gjahr_opt and
                     bukrs in i_bukrs     and
                     seqno eq lv_seqno    and
                     ernam in gr_suser_opt
               order by primary key.
        endselect.
"hana added end mozdemir 11.06.2018


      read table lt_t003 with key formn = zem_t003-formn transporting no fields.  "#EC CI_STDSEQ
      if sy-subrc ne 0 and zem_t003-mstat ne '5'.

        move zem_t003-formn to lt_t003.
        append lt_t003.

      endif.

      clear:  lv_count,lv_seqno, zem_t003.

    endselect.

  endif.

  delete adjacent duplicates from lt_t003 comparing formn.

  describe table lt_t003 lines lv_count.

  e_dbrd-revrcnt = lv_count. refresh lt_t003.  clear lv_count.

  if i_mtype eq '03' or i_mtype eq '04'.

    select
       mstat
       netwr
       ernam
       formn
       seqno
       from zem_t003 into corresponding fields of table lv_mdata "#EC CI_ALL_FIELDS_NEEDED
        where perio in gr_perio_opt and
              gjahr in gr_gjahr_opt and
              bukrs in i_bukrs and
              mtype in gr_mtype_opt and
              ernam in gr_suser_opt.  "#EC CI_NOORDER

  else.
    select
       mstat
       netwr
       ernam
       formn
       seqno
       from zem_t003 into corresponding fields of table lv_mdata "#EC CI_ALL_FIELDS_NEEDED
      where perio in gr_perio_opt and
            gjahr in gr_gjahr_opt and
            bukrs in i_bukrs and
            mtype in gr_mtype_opt and
            ernam in gr_suser_opt.  "#EC CI_NOORDER


  endif.

  sort lv_mdata by formn ascending seqno descending.
  delete adjacent duplicates from lv_mdata comparing formn.

  if gr_suser_opt-low is not initial.
    delete lv_mdata where ernam ne gr_suser_opt-low.  "#EC CI_STDSEQ
  endif.

  lv_expct  = 0. lv_refct  = 0. lv_acpct  = 0.

  loop at lv_mdata into ls_lv_mdata.  "#EC CI_NESTED
    case ls_lv_mdata-mstat.
      when '1'.
        lv_expct = lv_expct + 1.
      when '2'.
        lv_acpct = lv_acpct + 1.
      when '3'.
        lv_refct = lv_refct + 1.
      when '5'.
        lv_unsct = lv_unsct + 1.
      when '7'.
        lv_expct = lv_expct + 1.
      when others.
    endcase.
  endloop.

* Kabul Edilen Mutabakat Sayısı
  e_dbrd-acprcnt = lv_acpct.

* Red Edilen Mutabakat Sayısı
  e_dbrd-refrcnt = lv_refct.

* Cevap Bekleyen Mutabakat Sayısı
  e_dbrd-exprcnt = lv_expct.

* Gönderilemeyen Mutabakat Sayısı
  e_dbrd-unsrcnt = lv_unsct.


* Cevaplanan Mutabakat Sayısı

  e_dbrd-ansrcnt = e_dbrd-acprcnt + e_dbrd-refrcnt.

* Gönderilen Mutabakat Sayısı

  e_dbrd-senrcnt = e_dbrd-ansrcnt + e_dbrd-exprcnt.

* Toplam Mutabakat Sayısı

  e_dbrd-ttlrcnt = e_dbrd-unsrcnt + e_dbrd-senrcnt.

 e_bukrs = i_bukrs.

  clear: lv_expct, lv_acpct, lv_refct, lv_unsct , lv_mdata, ls_lv_mdata, i_bukrs,
         gr_perio_opt, gr_mtype_opt, gr_gjahr_opt, gr_suser_opt,
         gr_perio_opt[], gr_mtype_opt[], gr_gjahr_opt[], gr_suser_opt[].






endfunction.
