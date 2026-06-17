*&---------------------------------------------------------------------*
*& include          zem_mail_p001_i01
*&---------------------------------------------------------------------*

type-pools : iconn .

tables : zem_mail_t001 .

class  : lcl_report definition deferred.

data   : go_report type ref to lcl_report,
         go_check  type ref to zcl_mail_cl002.

data   : gv_subrc type sy-subrc .
