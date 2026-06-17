*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T024........................................*
DATA:  BEGIN OF STATUS_ZEM_T024                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T024                      .
CONTROLS: TCTRL_ZEM_T024
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T024                      .
TABLES: ZEM_T024                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
