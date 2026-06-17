*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T004........................................*
DATA:  BEGIN OF STATUS_ZEM_T004                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T004                      .
CONTROLS: TCTRL_ZEM_T004
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T004                      .
TABLES: ZEM_T004                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
