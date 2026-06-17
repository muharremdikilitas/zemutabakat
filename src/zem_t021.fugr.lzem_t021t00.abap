*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T021........................................*
DATA:  BEGIN OF STATUS_ZEM_T021                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T021                      .
CONTROLS: TCTRL_ZEM_T021
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T021                      .
TABLES: ZEM_T021                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
