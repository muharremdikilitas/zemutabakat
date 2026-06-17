*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T049........................................*
DATA:  BEGIN OF STATUS_ZEM_T049                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T049                      .
CONTROLS: TCTRL_ZEM_T049
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T049                      .
TABLES: ZEM_T049                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
