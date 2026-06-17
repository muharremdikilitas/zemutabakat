*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T029........................................*
DATA:  BEGIN OF STATUS_ZEM_T029                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T029                      .
CONTROLS: TCTRL_ZEM_T029
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T029                      .
TABLES: ZEM_T029                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
