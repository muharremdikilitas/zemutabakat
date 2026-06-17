*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T018........................................*
DATA:  BEGIN OF STATUS_ZEM_T018                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T018                      .
CONTROLS: TCTRL_ZEM_T018
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T018                      .
TABLES: ZEM_T018                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
