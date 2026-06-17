*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T025........................................*
DATA:  BEGIN OF STATUS_ZEM_T025                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T025                      .
CONTROLS: TCTRL_ZEM_T025
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T025                      .
TABLES: ZEM_T025                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
