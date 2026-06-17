*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T022........................................*
DATA:  BEGIN OF STATUS_ZEM_T022                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T022                      .
CONTROLS: TCTRL_ZEM_T022
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T022                      .
TABLES: ZEM_T022                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
