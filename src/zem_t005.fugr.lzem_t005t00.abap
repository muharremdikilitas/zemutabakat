*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T005........................................*
DATA:  BEGIN OF STATUS_ZEM_T005                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T005                      .
CONTROLS: TCTRL_ZEM_T005
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T005                      .
TABLES: ZEM_T005                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
