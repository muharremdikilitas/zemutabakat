*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T016........................................*
DATA:  BEGIN OF STATUS_ZEM_T016                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T016                      .
CONTROLS: TCTRL_ZEM_T016
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T016                      .
TABLES: ZEM_T016                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
