*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T058........................................*
DATA:  BEGIN OF STATUS_ZEM_T058                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T058                      .
CONTROLS: TCTRL_ZEM_T058
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T058                      .
TABLES: ZEM_T058                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
