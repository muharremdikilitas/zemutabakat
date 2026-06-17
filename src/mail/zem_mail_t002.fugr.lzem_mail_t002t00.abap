*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZEM_MAIL_T002...................................*
DATA:  BEGIN OF STATUS_ZEM_MAIL_T002                 .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZEM_MAIL_T002                 .
CONTROLS: TCTRL_ZEM_MAIL_T002
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZEM_MAIL_T002                 .
TABLES: *ZEM_MAIL_T002_T               .
TABLES: ZEM_MAIL_T002                  .
TABLES: ZEM_MAIL_T002_T                .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
