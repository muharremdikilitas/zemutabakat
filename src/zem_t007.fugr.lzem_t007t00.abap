*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T007........................................*
DATA:  BEGIN OF STATUS_ZEM_T007                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T007                      .
CONTROLS: TCTRL_ZEM_T007
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T007                      .
TABLES: ZEM_T007                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
