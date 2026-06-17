*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T001........................................*
DATA:  BEGIN OF STATUS_ZEM_T001                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T001                      .
CONTROLS: TCTRL_ZEM_T001
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T001                      .
TABLES: ZEM_T001                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
