*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T030........................................*
DATA:  BEGIN OF STATUS_ZEM_T030                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T030                      .
CONTROLS: TCTRL_ZEM_T030
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T030                      .
TABLES: ZEM_T030                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
