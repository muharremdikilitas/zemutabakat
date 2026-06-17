*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T023........................................*
DATA:  BEGIN OF STATUS_ZEM_T023                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T023                      .
CONTROLS: TCTRL_ZEM_T023
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T023                      .
TABLES: ZEM_T023                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
