*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T006........................................*
DATA:  BEGIN OF STATUS_ZEM_T006                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T006                      .
CONTROLS: TCTRL_ZEM_T006
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T006                      .
TABLES: ZEM_T006                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
