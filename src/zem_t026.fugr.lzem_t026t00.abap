*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T026........................................*
DATA:  BEGIN OF STATUS_ZEM_T026                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T026                      .
CONTROLS: TCTRL_ZEM_T026
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T026                      .
TABLES: ZEM_T026                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
