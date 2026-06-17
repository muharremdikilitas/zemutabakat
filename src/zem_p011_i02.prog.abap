*&---------------------------------------------------------------------*
*&  Include           ZEM_P011_I02
*&---------------------------------------------------------------------*

SELECTION-SCREEN BEGIN OF BLOCK blk1 WITH FRAME TITLE text-001.
PARAMETERS : rb_cust RADIOBUTTON GROUP rg1 DEFAULT 'X' USER-COMMAND bp,
             rb_vend RADIOBUTTON GROUP rg1.
SELECTION-SCREEN END OF BLOCK blk1 .

SELECTION-SCREEN BEGIN OF BLOCK blk2 WITH FRAME TITLE text-002.
SELECT-OPTIONS : s_bukrs FOR gs_sel-bukrs NO INTERVALS NO-EXTENSION.
SELECT-OPTIONS : s_kunnr FOR gs_sel-kunnr NO INTERVALS NO-EXTENSION MODIF ID cus,
                 s_lifnr FOR gs_sel-lifnr NO INTERVALS NO-EXTENSION MODIF ID ven.
SELECT-OPTIONS : s_budat FOR gs_sel-budat ,
                 s_umskz FOR gs_sel-umskz ,
                 s_waers FOR gs_sel-waers .
SELECTION-SCREEN END OF BLOCK blk2 .

SELECTION-SCREEN BEGIN OF BLOCK blk3 WITH FRAME TITLE text-003.
PARAMETERS: cb_sitms AS CHECKBOX,
            cb_oitms AS CHECKBOX,
            cb_vitms AS CHECKBOX MODIF ID cus,
            cb_citms AS CHECKBOX MODIF ID ven.
SELECTION-SCREEN END OF BLOCK blk3.

SELECTION-SCREEN BEGIN OF BLOCK blk4 WITH FRAME TITLE text-004.
PARAMETERS : p_fname TYPE rlgrap-filename .
PARAMETERS : cb_head AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN END OF BLOCK blk4.

SELECTION-SCREEN FUNCTION KEY 1.
