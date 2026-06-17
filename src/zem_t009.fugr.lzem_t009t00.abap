*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T009........................................*
DATA:  BEGIN OF STATUS_ZEM_T009                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T009                      .
CONTROLS: TCTRL_ZEM_T009
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T009                      .
TABLES: ZEM_T009                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
