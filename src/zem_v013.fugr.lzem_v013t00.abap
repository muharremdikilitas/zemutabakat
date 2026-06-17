*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_V013........................................*
TABLES: ZEM_V013, *ZEM_V013. "view work areas
CONTROLS: TCTRL_ZEM_V013
TYPE TABLEVIEW USING SCREEN '0001'.
DATA: BEGIN OF STATUS_ZEM_V013. "state vector
          INCLUDE STRUCTURE VIMSTATUS.
DATA: END OF STATUS_ZEM_V013.
* Table for entries selected to show on screen
DATA: BEGIN OF ZEM_V013_EXTRACT OCCURS 0010.
INCLUDE STRUCTURE ZEM_V013.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZEM_V013_EXTRACT.
* Table for all entries loaded from database
DATA: BEGIN OF ZEM_V013_TOTAL OCCURS 0010.
INCLUDE STRUCTURE ZEM_V013.
          INCLUDE STRUCTURE VIMFLAGTAB.
DATA: END OF ZEM_V013_TOTAL.

*.........table declarations:.................................*
TABLES: ZEM_T013                       .
