*&---------------------------------------------------------------------*
*&  include           zem_i001
*&---------------------------------------------------------------------*
*- Global Data ..

*TYPES: BEGIN OF ty_items .
*
*    INCLUDE STRUCTURE bapi3007_2.
*
*TYPES: END OF ty_items.

*TYPES: tt_header TYPE  ZEM_TT041,
*       tt_items  TYPE  ZEM_TT042,
*       tt_return TYPE  bapiret2,
*       tt_kacc   TYPE  zem_tt017.

*DATA : BEGIN OF gt_bkpf OCCURS 0 ,
*         bukrs LIKE bukrs,
*         belnr LIKE belnr_d,
*         gjahr LIKE gjahr,
*         bldat LIKE datum,
*         blart LIKE blart,
*         usnam LIKE bkpf-usnam,
*         waers LIKE waers,
*         cpudt LIKE bkpf-cpudt,
*         awtyp LIKE bkpf-awtyp,
*         awkey LIKE bkpf-awkey,
*       END OF gt_bkpf            .

*DATA : BEGIN OF gt_bseg OCCURS 0 ,
*         bukrs LIKE bseg-bukrs,
*         belnr LIKE bseg-belnr,
*         gjahr LIKE bseg-gjahr,
*         koart LIKE bseg-koart,
*         wrbtr LIKE p length 12 decimals 2,
*         dmbtr LIKE p length 12 decimals 2,
*         umskz LIKE umskz,
*         mwskz LIKE mwskz,
*         shkzg LIKE shkzg,
*         zuonr LIKE bseg-zuonr,
*         hkont LIKE bseg-hkont,
*         kunnr LIKE kunnr,
*         lifnr LIKE lifnr,
*       END OF gt_bseg            .
*
*DATA : BEGIN OF gt_kstcd OCCURS 0 ,
*         kunnr TYPE kunnr,
*         land1 TYPE land1,
*         stcd1 TYPE c length 16,
*         stcd2 TYPE c length 11,
*         stcd3 TYPE c length 18,
*       END OF gt_kstcd            .

*DATA : BEGIN OF gt_lstcd OCCURS 0 ,
*         lifnr TYPE lifnr,
*         land1 TYPE land1,
*         stcd1 TYPE c length 16,
*         stcd2 TYPE c length 11,
*         stcd3 TYPE c length 18,
*       END OF gt_lstcd             .

"DATA gt_t006 TYPE zem_t006 OCCURS 0 WITH HEADER LINE .
"DATA gt_t007 TYPE zem_t007 OCCURS 0 WITH HEADER LINE .
"DATA gt_t016 TYPE zem_t016 OCCURS 0 WITH HEADER LINE .
"DATA gt_t019 TYPE zem_t019 OCCURS 0 WITH HEADER LINE .
"DATA gt_t021 TYPE zem_t021 OCCURS 0 WITH HEADER LINE .
