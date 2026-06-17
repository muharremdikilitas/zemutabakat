*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T500........................................*
DATA:  BEGIN OF STATUS_ZEM_T500                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T500                      .
CONTROLS: TCTRL_ZEM_T500
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T500                      .
TABLES: ZEM_T500                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
