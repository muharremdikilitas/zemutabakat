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
         zem_t010 .
"         adr6     ,
        " knb1     .
"         lfb1     .

types: begin of ty_knb1_key,
         kunnr type kunnr,
       end of ty_knb1_key,
       begin of ty_lfb1_key,
         lifnr type lifnr,
       end of ty_lfb1_key.

types: begin of ty_soli,
         line type c length 255,
       end of ty_soli.

types: begin of ty_tline,
         tdformat type c length 2,
         tdline   type c length 132,
       end of ty_tline.

types: begin of ty_sodocchgi1,
         obj_name  type c length 12,
         obj_descr type c length 50,
         doc_size  type i,
       end of ty_sodocchgi1.

types: begin of ty_sopcklsti1,
         transf_bin type c length 1,
         head_start type i,
         head_num   type i,
         body_start type i,
         body_num   type i,
         doc_type   type c length 3,
         obj_name   type c length 12,
         obj_descr  type c length 50,
         doc_size   type i,
       end of ty_sopcklsti1.

types: begin of ty_somlreci1,
         receiver   type c length 241,
         rec_type   type c length 1,
         com_type   type c length 3,
         express    type c length 1,
         copy       type c length 1,
         blind_copy type c length 1,
       end of ty_somlreci1.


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
       gt_knb1           type ty_knb1_key occurs 0 with header line,
       gt_lfb1           type ty_lfb1_key occurs 0 with header line,
       go_serializer    type ref to ZCL_CL_JSON_SERIALIZER,
      " go_send_request   type ref to cl_bcs,
       "go_sender         type ref to cl_cam_address_bcs,
       gv_sender         type        c length 241,
       gv_url(500)       type c,
       gv_url_2(500)     type c,
       gv_guid           type c length 32,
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
data: gs_docdata type ty_sodocchgi1,
      gs_mail_objtxt  type ty_soli,
      gs_objpack type ty_sopcklsti1,
      gs_reclist type ty_somlreci1,
      gv_lines   type i,
      gt_objtxt  type table of ty_soli,
      gt_objpack type table of ty_sopcklsti1,
      gt_reclist type table of ty_somlreci1,
      gt_lines  type ty_tline occurs 0 with header line,
      gs_objtxt type ty_soli.



types : begin of ty_receipt,
          accno type zem_de_005,
          parnr type c length 10,
          email type c length 241,
        end of ty_receipt .




data: "gs_receipt       type ty_receipt,
"      gs_receipt_eimza type ty_receipt,
      gt_receipt       type table of ty_receipt,
      gs_receipt       type ty_receipt,
      gt_receipt_eimza type ty_receipt occurs 0 with header line,
      gv_seqno         type seqno.

define netwr .

  replace '.' with ',' into &1 .
  &2 = &1.
  condense &2 no-gaps.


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
