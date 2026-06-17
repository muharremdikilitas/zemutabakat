function-pool zem_f001.                     "MESSAGE-ID ..

*
tables : zem_t003 ,
         zem_t004 ,
         zem_t005 ,
         zem_t008 ,
         zem_t009 ,
         zem_t013 ,
"         zem_t001  ,
         zem_t015 ,
         zem_t015_eimza,
         zem_t017 ,
         zem_t010 ,
         kna1     ,
         lfa1     .
"         adr6     ,
        " knb1     .
"         lfb1     .


types: begin of tt_bf15_eimza_sel,
  accno type zem_t015_eimza-ACCNO,
  parnr type zem_t015_eimza-parnr,
  email type zem_t015_eimza-email,
  end of tT_BF15_EIMZA_SEL.

  types: begin of tt_bf15_sel,
  mandt type zem_t015-mandt,
  parnr type zem_t015-parnr,
  accno type zem_t015-ACCNO,
  btype type zem_t015-btype,
  bukrs type zem_t015-bukrs,
  name1 type zem_t015-name1,
  namev type zem_t015-namev,
  email type zem_t015-email,
  telnr type zem_t015-telnr,
  faxnr type zem_t015-faxnr,
  pafkt type zem_t015-PAFKT,
  end of tT_BF15_SEL.





data : gt_t015           type zem_t015 occurs 0 with header line,
       gt_bf15           type table of tT_BF15_SEL ,
      " gs_bf15           type zem_t015 ,
       gt_bf15_eimza     type table of  tT_BF15_EIMZA_SEL ,
       gs_bf15_eimza      type tT_BF15_EIMZA_SEL,
"       gt_lfbk           type lfbk     occurs 0 with header line,
       gt_knb1           type knb1     occurs 0 with header line,
       gt_lfb1           type lfb1     occurs 0 with header line,
       go_serializer    type ref to ZCL_CL_JSON_SERIALIZER,
      " go_send_request   type ref to cl_bcs,
       "go_sender         type ref to cl_cam_address_bcs,
       gv_sender         type        soextreci1-receiver,
       gv_url(500)       type c,
       gv_url_2(500)     type c,
       gv_guid           like  sysuuid-c,
       gv_gsber          type gsber,
       gv_accno          type zem_de_005,
           gs_t004           type zem_t004,
       gv_mail_sender(2) type c.

ranges gr_perio_opt for zem_t003-perio.
ranges gr_gjahr_opt for zem_t003-gjahr.
ranges gr_erdat_opt for zem_t003-erdat.
ranges gr_mtype_opt for zem_t003-mtype.
ranges gr_bukrs_opt for zem_t003-bukrs.
ranges gr_suser_opt for zem_t003-ernam.



* Send Mail
data: gs_docdata type sodocchgi1,
      gs_mail_objtxt  type solisti1,
      gs_objpack type sopcklsti1,
      gs_reclist type somlreci1,
      gv_lines   type i,
      gt_objtxt  type table of solisti1,
      gt_objpack type table of sopcklsti1,
      gt_reclist type table of somlreci1,
      gt_lines  type tlinetab with header line,
      gs_objtxt type solisti1.



types : begin of ty_receipt,
          accno type zem_de_005,
          parnr like adr6-persnumber,
          email type ad_smtpadr,
        end of ty_receipt .




data: "gs_receipt       type ty_receipt,
"      gs_receipt_eimza type ty_receipt,
      gt_receipt       type table of ty_receipt,
      gs_receipt       type ty_receipt,
      gt_receipt_eimza type ty_receipt occurs 0 with header line,
      gv_seqno         type seqno.

define netwr .

  replace '.' with ',' into &1 .

  call function 'FKK_AMOUNT_CHECK_AND_CONVERT'
    exporting
      i_amount   = &1
      i_waers    = 'TRY'
    importing
      e_amount_c = &2.


end-of-definition .

define netwrzero .

  if &1 < 0 .
    &1 = &1 * -1.
  endif.

end-of-definition .

define netwrconvert .

  call function 'HRCM_STRING_TO_AMOUNT_CONVERT'
    exporting
      string              = &1
      decimal_separator   = ','
      thousands_separator = '.'
      waers               = 'TRY'
    importing
      betrg               = &2.

end-of-definition .


define date .

  concatenate &1+6(2) '.' &1+4(2) '.'  &1+0(4) into &2.

end-of-definition .

define uzeit .

  concatenate &1+0(2) ':' &1+2(2) ':'  &1+4(2) into &2.

end-of-definition .

*&---------------------------------------------------------------------*
*&      form  control_form
*&---------------------------------------------------------------------*
