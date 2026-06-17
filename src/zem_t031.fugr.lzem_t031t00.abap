*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T031........................................*
DATA:  BEGIN OF STATUS_ZEM_T031                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T031                      .
CONTROLS: TCTRL_ZEM_T031
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T031                      .
TABLES: ZEM_T031                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
