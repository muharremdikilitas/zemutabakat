FUNCTION ZEM_F001_11.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_PARNR) TYPE  PARNR
*"     REFERENCE(I_GUUID) TYPE  SYSUUID_C
*"     REFERENCE(I_FORMN) TYPE  ZEM_DE_001
*"     REFERENCE(I_SEQNO) TYPE  SEQNO
*"     REFERENCE(I_SPRAS) TYPE  CHAR1
*"  EXPORTING
*"     REFERENCE(E_SUBRC) TYPE  SY-SUBRC
*"----------------------------------------------------------------------

perform control_form using    i_formn i_guuid i_parnr i_seqno
                     changing e_subrc .

check e_subrc ne 1 .

perform send_confirm_mail using i_formn i_seqno i_spras changing e_subrc.


ENDFUNCTION.
