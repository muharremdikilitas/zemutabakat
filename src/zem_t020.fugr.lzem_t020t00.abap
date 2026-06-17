*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T020........................................*
DATA:  BEGIN OF STATUS_ZEM_T020                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T020                      .
CONTROLS: TCTRL_ZEM_T020
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T020                      .
TABLES: ZEM_T020                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
