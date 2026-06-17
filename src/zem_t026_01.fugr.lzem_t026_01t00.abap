*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T026_01.....................................*
DATA:  BEGIN OF STATUS_ZEM_T026_01                   .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T026_01                   .
CONTROLS: TCTRL_ZEM_T026_01
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T026_01                   .
TABLES: ZEM_T026_01                    .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
