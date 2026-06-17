*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T028........................................*
DATA:  BEGIN OF STATUS_ZEM_T028                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T028                      .
CONTROLS: TCTRL_ZEM_T028
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T028                      .
TABLES: ZEM_T028                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
