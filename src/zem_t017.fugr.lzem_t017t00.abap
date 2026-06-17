*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T017........................................*
DATA:  BEGIN OF STATUS_ZEM_T017                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T017                      .
CONTROLS: TCTRL_ZEM_T017
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T017                      .
TABLES: ZEM_T017                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
