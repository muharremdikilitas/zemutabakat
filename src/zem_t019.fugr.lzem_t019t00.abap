*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_T019........................................*
DATA:  BEGIN OF STATUS_ZEM_T019                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_T019                      .
CONTROLS: TCTRL_ZEM_T019
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_T019                      .
TABLES: ZEM_T019                       .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
