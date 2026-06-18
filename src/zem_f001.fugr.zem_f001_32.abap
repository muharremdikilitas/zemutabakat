FUNCTION ZEM_F001_32.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(I_PARNR) TYPE  PARNR
*"  EXPORTING
*"     REFERENCE(E_AIDETAIL) TYPE  ZEM_S028
*"----------------------------------------------------------------------

  select single  * from zem_t015
                   into corresponding fields of e_aidetail
                  where parnr eq i_parnr.

*  select single vtext from tpfkt into E_AIDETAIL-paftx
*  where PAFKT eq e_aidetail-pafkt.

"hana deleted begin meozdemir 11.06.2018.
*  select single text from ddcds_customer_domain_value_t into E_AIDETAIL-paftx
*    where domainname eq 'ZEM_DO_040'
*    and   value_low eq @e_aidetail-pafkt .
"hana deleted end meozdemir 11.06.2018.

"hana added begin meozdemir 11.06.2018.
      select text into E_AIDETAIL-paftx from ddcds_customer_domain_value_t( p_domain_name = 'ZEM_DO_040' ) up to 1 rows where value_low eq @e_aidetail-pafkt
                    order by primary key.
      endselect.
"hana added end meozdemir 11.06.2018.




ENDFUNCTION.

