*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T101........................................*
DATA:  BEGIN OF STATUS_ZEM_T101                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T101                      .
CONTROLS: TCTRL_ZEM_T101
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T101                      .
TABLES: ZEM_T101                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
