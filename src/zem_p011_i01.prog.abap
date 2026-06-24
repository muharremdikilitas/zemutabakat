*&---------------------------------------------------------------------*
*&  Include           ZEM_P011_I01
*&---------------------------------------------------------------------*

TYPE-POOLS : abap, icon.

TABLES : sscrfields.

CLASS lcl_main DEFINITION DEFERRED.

DATA : go_main TYPE REF TO lcl_main.

TYPES : BEGIN OF ty_sel,
          bukrs TYPE bkpf-bukrs,
          budat TYPE bkpf-budat,
          waers TYPE bkpf-waers,
          kunnr TYPE kna1-kunnr,
          lifnr TYPE lfa1-lifnr,
          umskz TYPE bseg-umskz,
        END OF ty_sel.

DATA : gs_sel TYPE ty_sel.

*&SPWIZARD: FUNCTION CODES FOR TABSTRIP 'EKSTRE_TAB'
CONSTANTS: BEGIN OF c_ekstre_tab,
             tab1 LIKE sy-ucomm VALUE 'TAB_FC1',
             tab2 LIKE sy-ucomm VALUE 'TAB_FC2',
             tab3 LIKE sy-ucomm VALUE 'TAB_FC3',
             tab4 LIKE sy-ucomm VALUE 'TAB_FC4',
           END OF c_ekstre_tab.
*&SPWIZARD: DATA FOR TABSTRIP 'EKSTRE_TAB'
CONTROLS:  ekstre_tab TYPE TABSTRIP.
DATA:      BEGIN OF g_ekstre_tab,
             subscreen   LIKE sy-dynnr,
             prog        LIKE sy-repid VALUE 'ZEM_P011',
             pressed_tab LIKE sy-ucomm VALUE c_ekstre_tab-tab1,
           END OF g_ekstre_tab.
DATA:      ok_code LIKE sy-ucomm.
