*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T056........................................*
DATA:  BEGIN OF STATUS_ZEM_T056                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T056                      .
CONTROLS: TCTRL_ZEM_T056
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T056                      .
TABLES: ZEM_T056                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
