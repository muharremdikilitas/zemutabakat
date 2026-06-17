*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T100........................................*
DATA:  BEGIN OF STATUS_ZEM_T100                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T100                      .
CONTROLS: TCTRL_ZEM_T100
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T100                      .
TABLES: ZEM_T100                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
