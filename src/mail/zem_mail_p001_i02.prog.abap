*&---------------------------------------------------------------------*
*& include          zem_mail_p001_i02
*&---------------------------------------------------------------------*

selection-screen begin of block blk1 with frame title text-001.

select-options : s_prcid for zem_mail_t001-proce_id  ,
                 s_stdat for zem_mail_t001-stat_date ,
                 s_sddat for zem_mail_t001-send_date ,
                 s_sdtim for zem_mail_t001-send_time ,
                 s_sendr for zem_mail_t001-sender   ,
                 s_creat for zem_mail_t001-creator  .

PARAMETERS: p_amount TYPE i DEFAULT 0,
            p_wait   TYPE i DEFAULT 2.

selection-screen skip 1 .

selection-screen begin of line.
parameters : p_c1 as checkbox default 'X' .
selection-screen comment 3(25) for field p_c1.
selection-screen position 35.
parameters p_c2 as checkbox default 'X' .
selection-screen comment 48(25) for field p_c2.
selection-screen end of line.

selection-screen begin of line.
parameters : p_c3 as checkbox default 'X' .
selection-screen comment 3(25) for field p_c3.
selection-screen position 35.
parameters p_c4 as checkbox .
selection-screen comment 48(28) for field p_c4.
selection-screen end of line.

selection-screen skip 1 .

selection-screen begin of line.
parameters p_c6 as checkbox .
selection-screen comment 3(25) for field p_c6.
selection-screen end of line.

selection-screen end of block blk1.
