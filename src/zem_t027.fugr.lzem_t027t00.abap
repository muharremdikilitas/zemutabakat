*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T027........................................*
DATA:  BEGIN OF STATUS_ZEM_T027                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T027                      .
CONTROLS: TCTRL_ZEM_T027
            TYPE TABLEVIEW USING SCREEN '0002'.
*.........table declarations:.................................*
TABLES: *ZEM_T027                      .
TABLES: ZEM_T027                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
