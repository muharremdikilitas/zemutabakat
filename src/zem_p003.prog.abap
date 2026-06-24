*&**********************************************************************
*&                         Medepia IT Consulting                       *
*&**********************************************************************
*&  Program : ZEM_P003                                                 *
*&  Version : 1.0                      Date  : 22.12.2015              *
*&  T.Code  :                          Owner : medepia IT Consulting   *
*&**********************************************************************
*&  Program Description:                                               *
*&  E Mutabakat Otomatik Mail Gönderim Programı                        *
*&**********************************************************************
*&  Program - Changes                                                  *
*&  +-----------------------------------------------------------------+*
*&  | Programmer    | Title / Change                                  |*
*&  +-----------------------------------------------------------------+*
*&  | OCELIKKAYA    | NEW                                             |*
*&  +-----------------------------------------------------------------+*
************************************************************************

report  zem_p003.

*
tables :  zem_t008, zem_t010.

types: BEGIN OF tt_mdata_sel,
  formn type ZEM_S010-FORMN,
  mstat type ZEM_S010-MSTAT,
  seqno type ZEM_S010-SEQNO,
  END OF TT_MDATA_SEL.


types: BEGIN OF tt_recdt_sel,
  shkzg type ZEM_S019-shkzg,
  netwr type ZEM_S019-netwr,
  nettr type ZEM_S019-NETTR,
  WAERS type ZEM_S019-waers,
sHTXT     type ZEM_S019-shtxt,
SHKZX       type ZEM_S019-shkzx,
SEQTR       type ZEM_S019-seqtr,
SEQEN       type ZEM_S019-seqen,
CTYPE       type ZEM_S019-ctype,
ODKTP       type ZEM_S019-odktp,
NETWR2      type ZEM_S019-netwr2,
NETTR2      type ZEM_S019-nettr2,
SHKZG2      type ZEM_S019-shkzg2,
SHKZX2      type ZEM_S019-shkzx2,
SHTXT2      type ZEM_S019-shtxt2,
FCTYPE      type ZEM_S019-fctype,
FSEQEN      type ZEM_S019-fseqen,
FSEQTR      type ZEM_S019-fseqtr,
FERNAM       type ZEM_S019-fernam,
WAERS2      type ZEM_S019-waers2,
VALTR       type ZEM_S019-valtr,
  end of TT_RECDT_SEL.


  types: BEGIN OF ty_recdt_db,
  shkzg  type zem_s019-shkzg,
  netwr  type zem_s019-netwr,
  nettr  type zem_s019-nettr,
  waers  type zem_s019-waers,
  seqtr  type zem_s019-seqtr,
  seqen  type zem_s019-seqen,
  ctype  type zem_s019-ctype,
  odktp  type zem_s019-odktp,
  netwr2 type zem_s019-netwr2,
  nettr2 type zem_s019-nettr2,
  shkzg2 type zem_s019-shkzg2,
  fctype type zem_s019-fctype,
  fseqen type zem_s019-fseqen,
  fseqtr type zem_s019-fseqtr,
  fernam type zem_s019-fernam,
  valtr  type zem_s019-valtr,
END OF ty_recdt_db.

data: gt_recdt_db type table of ty_recdt_db.


  types: BEGIN OF ty_t005_compat,
        bukrs type zem_t005-bukrs,
        jcdpd type zem_t005-jcdpd,
        jcldt type zem_t005-jcldt,
        jfndt type zem_t005-jfndt,
        jhmdy type zem_t005-jhmdy,
        jstdt type zem_t005-jstdt,
       END OF ty_t005_compat.


  types: BEGIN OF ty_t003_sel,
          gjahr type zem_t003-gjahr,
          perio type zem_t003-perio,
          mtype type zem_t003-mtype,
          bukrs type zem_t003-bukrs,
          formn type zem_t003-formn,
          seqno type zem_t003-seqno,
          accno type zem_t003-accno,
          budat type zem_t003-budat,
          mstat type zem_t003-mstat,
          erdat type zem_t003-erdat,
         END OF ty_t003_sel.
*
data   : gt_mdata     type table of  TT_MDATA_SEL,
"         gv_bukrs  type bukrs,
         gs_mdata  type zem_s010,
"         gv_seqno  type seqno,
         gv_gjahr  type gjahr,
         gv_curdt  type i,
         gv_perio  type zem_de_011,
       "  gv_subrc  type sy-subrc,
         gt_t005   type table of ty_t005_compat,
         gs_t005   type ty_t005_compat,
         gv_mod    type i,
"         gv_years  type p0347-scryy,
"         gv_months type p0347-scrmm,
         gv_days   type p length 8 DECIMALS 6,
         gs_t003   type ty_t003_sel,
         gt_t003   type table of ty_t003_sel,
         gv_day1   type dats,
         gv_day2   type dats,
         gs_acdta  type zem_s018,
          gt_recdt type table of TT_RECDT_SEL,
         gt_rcdt2  type zem_tt018,
         gs_recdt  type zem_s019,
         gs_rcdt2  type zem_s019.

*
if sy-datum+4(2) eq 01.
  gv_gjahr = sy-datum+0(4) - 1.
  gv_perio = 12.
else.
  gv_perio = sy-datum+4(2) - 1.
  gv_gjahr = sy-datum+0(4).
endif.

if gv_perio lt 10.
  concatenate '0' gv_perio into gv_perio.
endif.

gv_curdt = sy-datum+6(2).

select bukrs,
       jcdpd,
       jcldt,
       jfndt,
       jhmdy,
       jstdt
  from zem_t005
  where bukrs is not initial
  order by primary key
  into corresponding fields of table @gt_t005.  "#EC CI_NOFIELD

loop at gt_t005 into gs_t005.

  check gs_t005-jhmdy is not initial
  and   gs_t005-jfndt is not initial
  and   gs_t005-jstdt is not initial .

  gv_mod   = ( gv_curdt - gs_t005-jstdt ) mod gs_t005-jhmdy.

  check gv_curdt ge gs_t005-jstdt
    and gv_curdt le gs_t005-jfndt
    and gv_mod   eq 0.

  if sy-uname eq 'XMEDEPIA' .
    gv_gjahr = '2018' .
    gv_perio = '09' .
  endif .
  select * from zem_t003 into corresponding fields of table gt_mdata "#EC CI_ALL_FIELDS_NEEDED
          where gjahr eq  gv_gjahr
            and perio eq  gv_perio
            and ( mtype eq '03' or mtype eq '04' )
            and bukrs eq gs_t005-bukrs.  "#EC CI_NOORDER

  sort gt_mdata by formn ascending seqno descending. "#EC CI_SORTLOOP
  delete adjacent duplicates from gt_mdata comparing formn.

  loop at gt_mdata into gs_mdata where mstat eq 1 or mstat eq 7. "#EC CI_NESTED "#EC CI_STDSEQ


    select guuid from zem_t008 into CORRESPONDING FIELDS OF zem_t008 up to 1  rows
             where formn eq gs_mdata-formn
             and seqno eq gs_mdata-seqno
        order by primary key.
    endselect.

    select parnr from zem_t010 into CORRESPONDING FIELDS OF zem_t010 up to 1 rows
             where formn eq gs_mdata-formn
               and seqno eq gs_mdata-seqno
        order by primary key.
    endselect.


    "clear gv_subrc.
    call function 'ZEM_F001_17'
      exporting
        i_parnr = zem_t010-parnr
        i_guuid = zem_t008-guuid
        i_formn = gs_mdata-formn
        i_seqno = gs_mdata-seqno.

  endloop.

  clear gv_mod.
endloop.

*
loop at gt_t005 into gs_t005.

  check gs_t005-jcdpd is not initial
and   gs_t005-jcldt is not initial.

  clear gt_t003[] .
  select
     gjahr
     perio
     mtype
     bukrs
     formn
     seqno
     accno
     budat
     mstat
     erdat
  from zem_t003 into corresponding fields of table gt_t003
          where ( mtype eq '01' or mtype eq '02' )
            and bukrs eq gs_t005-bukrs.  "#EC CI_NOORDER

  sort gt_t003 by formn ascending   "#EC CI_SORTLOOP
                  seqno descending.
  delete adjacent duplicates from gt_t003 comparing formn.

*-- Aynı carinin en son period uun gönderilmesi için...
  sort gt_t003 by accno ascending   "#EC CI_SORTLOOP
                  gjahr descending
                  perio descending.
  delete adjacent duplicates from gt_t003 comparing accno.

  loop at gt_t003 into gs_t003 where mstat eq 1 or mstat eq 7.  "#EC CI_NESTED "#EC CI_STDSEQ

    gv_day1 = sy-datum.
    gv_day2 = gs_t003-erdat.

    gv_days = gv_day1 - gv_day2 .
    gv_days = gv_days - 1.
    gv_mod  = gv_days mod gs_t005-jcdpd.

    check gv_mod  eq 0
      and gv_days ge gs_t005-jcdpd
      and gv_days le gs_t005-jcldt.

    move-corresponding gs_t003 to gs_acdta.

    case gs_acdta-mtype.
      when '01'.
      SELECT SINGLE
       CustomerName,
       Country
  FROM I_Customer
  WHERE Customer = @gs_t003-accno
  INTO (@gs_acdta-name1, @gs_acdta-land1).
      when '02'.
      SELECT SINGLE
       OrganizationBPName1,
       Country
  FROM I_Supplier
  WHERE Supplier = @gs_t003-accno
  INTO (@gs_acdta-name1, @gs_acdta-land1).
    endcase.

    clear: gt_rcdt2[], gs_rcdt2, gt_recdt[], gs_recdt.
    select   shkzg
             netwr
             nettr
             WAERS
           SEQTR
           SEQEN
           CTYPE
           ODKTP
           NETWR2
           NETTR2
           SHKZG2
           FCTYPE
           FSEQEN
           FSEQTR
           FERNAM
           VALTR
       from zem_t003 into corresponding fields of table gt_recdt_db where formn eq gs_t003-formn and "#EC CI_ALL_FIELDS_NEEDED
                                                                             seqno eq gs_t003-seqno.  "#EC CI_NOORDER

      gt_recdt = corresponding #( gt_recdt_db ).

    loop at gt_recdt into gs_recdt.   "#EC CI_NESTED
      gs_rcdt2-netwr = gs_recdt-nettr.
      append gs_rcdt2 to gt_rcdt2.
    endloop.


    call function 'ZEM_F001_26'   "#EC NO_INCOMP
      exporting
        i_accdata = gs_acdta
        i_forgetx = 'X'
      tables
        t_recdtl  = gt_recdt
        t_recdtl2 = gt_rcdt2.

  endloop.

  call function 'ZEM_F001_10'.

endloop.
