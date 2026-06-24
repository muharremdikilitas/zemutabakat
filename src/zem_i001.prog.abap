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
*         bukrs LIKE bkpf-bukrs,
*         belnr LIKE bkpf-belnr,
*         gjahr LIKE bkpf-gjahr,
*         bldat LIKE bkpf-bldat,
*         blart LIKE bkpf-blart,
*         usnam LIKE bkpf-usnam,
*         waers LIKE bkpf-waers,
*         cpudt LIKE bkpf-cpudt,
*         awtyp LIKE bkpf-awtyp,
*         awkey LIKE bkpf-awkey,
*       END OF gt_bkpf            .

*DATA : BEGIN OF gt_bseg OCCURS 0 ,
*         bukrs LIKE bseg-bukrs,
*         belnr LIKE bseg-belnr,
*         gjahr LIKE bseg-gjahr,
*         koart LIKE bseg-koart,
*         wrbtr LIKE bseg-wrbtr,
*         dmbtr LIKE bseg-dmbtr,
*         umskz LIKE bseg-umskz,
*         mwskz LIKE bseg-mwskz,
*         shkzg LIKE bseg-shkzg,
*         zuonr LIKE bseg-zuonr,
*         hkont LIKE bseg-hkont,
*         kunnr LIKE bseg-kunnr,
*         lifnr LIKE bseg-lifnr,
*       END OF gt_bseg            .
*
*DATA : BEGIN OF gt_kstcd OCCURS 0 ,
*         kunnr TYPE kna1-kunnr,
*         land1 TYPE kna1-land1,
*         stcd1 TYPE kna1-stcd1,
*         stcd2 TYPE kna1-stcd2,
*         stcd3 TYPE kna1-stcd3,
*       END OF gt_kstcd            .

*DATA : BEGIN OF gt_lstcd OCCURS 0 ,
*         lifnr TYPE lfa1-lifnr,
*         land1 TYPE lfa1-land1,
*         stcd1 TYPE lfa1-stcd1,
*         stcd2 TYPE lfa1-stcd2,
*         stcd3 TYPE lfa1-stcd3,
*       END OF gt_lstcd             .

"DATA gt_t006 TYPE zem_t006 OCCURS 0 WITH HEADER LINE .
"DATA gt_t007 TYPE zem_t007 OCCURS 0 WITH HEADER LINE .
"DATA gt_t016 TYPE zem_t016 OCCURS 0 WITH HEADER LINE .
"DATA gt_t019 TYPE zem_t019 OCCURS 0 WITH HEADER LINE .
"DATA gt_t021 TYPE zem_t021 OCCURS 0 WITH HEADER LINE .
