*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T011........................................*
DATA:  BEGIN OF STATUS_ZEM_T011                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T011                      .
CONTROLS: TCTRL_ZEM_T011
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T011                      .
TABLES: ZEM_T011                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
