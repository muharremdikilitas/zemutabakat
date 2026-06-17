*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T033........................................*
DATA:  BEGIN OF STATUS_ZEM_T033                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T033                      .
CONTROLS: TCTRL_ZEM_T033
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T033                      .
TABLES: ZEM_T033                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
