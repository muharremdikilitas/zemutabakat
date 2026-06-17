*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_V033........................................*
TABLES: ZEM_V033, *ZEM_V033. "view work areas
CONTROLS: TCTRL_ZEM_V033
TYPE TABLEVIEW USING SCREEN '0001'.
DATA: BEGIN OF STATUS_ZEM_V033. "state vector
          INCLUDE STRUCTURE VIMSTATUS.
DATA: END OF STATUS_ZEM_V033.
* Table for entries selected to show on screen
DATA: BEGIN OF ZEM_V033_EXTRACT OCCURS 0010.
INCLUDE STRUCTURE ZEM_V033.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZEM_V033_EXTRACT.
* Table for all entries loaded from database
DATA: BEGIN OF ZEM_V033_TOTAL OCCURS 0010.
INCLUDE STRUCTURE ZEM_V033.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZEM_V033_TOTAL.

*.........table declarations:.................................*
TABLES: ZEM_T033                       .
