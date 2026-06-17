*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T039........................................*
DATA:  BEGIN OF STATUS_ZEM_T039                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T039                      .
CONTROLS: TCTRL_ZEM_T039
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T039                      .
TABLES: ZEM_T039                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
