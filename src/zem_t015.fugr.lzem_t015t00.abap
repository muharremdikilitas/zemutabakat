*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T015........................................*
DATA:  BEGIN OF STATUS_ZEM_T015                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T015                      .
CONTROLS: TCTRL_ZEM_T015
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T015                      .
TABLES: ZEM_T015                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
