"Name: \PR:ZEM_P000\FO:USER_EXIT_SAPTR_DATA_CHANGE\SE:BEGIN\EI
ENHANCEMENT 0 ZEM_USEREXIT.
*
  delete t_itabbsd where kunnr cp '00002*'
                   or    lifnr cp '00002*'.

  delete t_itabbad where kunnr cp '00002*'
                   or    lifnr cp '00002*'.

ENDENHANCEMENT.
