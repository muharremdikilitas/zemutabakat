*&---------------------------------------------------------------------*
*&  Include           ZEM_P012_I02
*&---------------------------------------------------------------------*

selection-screen begin of block blk1 with frame title text-001.

parameters       p_gjahr type gjahr default sy-datum.   " Mali yıl
select-options   s_bukrs for zem_t003-bukrs.            " Şirket kodu
parameters     : p_perio type zem_t003-perio,           " E Mutabakat Dönem
                 p_mtype type zem_t003-mtype no-display." Mutabakat Tipi
select-options : s_suser for zem_t003-ernam.            " Kullanıcı adı
*                s_mstat for zem_t003-mstat.            " Mutabakat Durumu


selection-screen end of block blk1.

selection-screen begin of block blk2 with frame title text-001.

parameters p_check1 type c as checkbox. "01 Müşteri Cari Mutabakatı
parameters p_check2 type c as checkbox. "02 Satıcı Cari Mutabakatı
parameters p_check3 type c as checkbox. "03 BA Mutabakatı
parameters p_check4 type c as checkbox. "04 BS Mutabakatı

selection-screen end of block blk2.
