*&**********************************************************************
*&                         MDP Group                                   *
*&**********************************************************************
*&  Program : ZEM_MAIL_P001                                            *
*&  Version : 1.0                          Creation Date: 01.02.2018   *
*&  T.Code  : ZEM_M01                                                  *
*&  Author  : Enver DÖNERTAŞ                                           *
*&**********************************************************************
*&  Program Description: Ön kayıtlı faturaların raporlanması           *
*&                       ve muhasebeleştirilmesi                       *
*&**********************************************************************
*&  Program - Changes                                                  *
*&  +-----------------------------------------------------------------+*
*&  | Code           | Programmer    | Title / Change                 |*
*&  +-----------------------------------------------------------------+*
*&  |                | EDONERTAS     | NEW                            |*
*&  +-----------------------------------------------------------------+*
*&  Email : enver.donertas@mdpgroup.com                                *
************************************************************************

report zem_mail_p001.

include zem_mail_p001_i01.    " Data Definitions
include zem_mail_p001_i02.    " Selection Screen Definitions
include zem_mail_p001_i03.    " Class Definitions
include zem_mail_p001_i04.    " Events Definitions
*include zem_mail_p001_i05.    " Forms Definitions
