class ZCL_MAIL_CL002 definition
  public
  final
  create public .

public section.

  methods ADD_NEW_MAIL
    importing
      !IS_MAIL_HEADER type ZEM_MAIL_S001
      !IS_DOCUMENT_DATA type SODOCCHGI1
      !IT_PACKING_LIST type SOPCKLSTI1_T
      !IT_CONTENTS_TXT type SRM_T_SOLISTI1
      !IT_RECEIVERS type SOMLRECI1_T
    exporting
      value(EV_SUBRC) type SY-SUBRC
    exceptions
      INTERVAL_NOT_FOUND
      NUMBER_RANGE_NOT_INTERN
      OBJECT_NOT_FOUND
      QUANTITY_IS_0
      QUANTITY_IS_NOT_1
      INTERVAL_OVERFLOW
      BUFFER_OVERFLOW .
  methods CONTROL_MAILS
    importing
      !IT_CHECK type ZEM_MAIL_TT002
      !IV_WAIT type I optional
    exporting
      !ET_CHECK type ZEM_MAIL_TT002 .
  methods SEND_MAILS
    importing
      !IT_MAILS type ZEM_MAIL_TT002
      !IV_WAIT type I optional
    exporting
      !ET_MAILS type ZEM_MAIL_TT002 .
protected section.
private section.
ENDCLASS.



CLASS ZCL_MAIL_CL002 IMPLEMENTATION.


  method ADD_NEW_MAIL.
**-
*    data ls_t001 type zem_mail_t001 .
*    data ls_t003 type zem_mail_t003 .
*    data lt_t004 type table of zem_mail_t004 .
*    data ls_t004 type zem_mail_t004 .
*    data lt_t005 type table of zem_mail_t005 .
*    data ls_t005 type zem_mail_t005 .
*    data lt_t006 type table of zem_mail_t006 .
*    data ls_t006 type zem_mail_t006 .
**-
*    data ls_packing_list type line of ehfndt_sopcklsti1 .
*    data ls_contents_txt type line of ehfndt_solisti1 .
*    data ls_receivers    type line of ehfndt_somlrec1 .
*
**-
*    move-corresponding is_mail_header to ls_t001 .
*
*    ls_t001-stat_date = sy-datum .
*    ls_t001-stat_time = sy-uzeit .
*    ls_t001-creator   = sy-uname .
*    ls_t001-statu = '1' .
*
**-
*    call function 'NUMBER_GET_NEXT'
*      exporting
*        nr_range_nr             = '01'
*        object                  = 'ZEM_MAIL'
*      importing
*        number                  = ls_t001-mail_id
*      exceptions
*        interval_not_found      = 1
*        number_range_not_intern = 2
*        object_not_found        = 3
*        quantity_is_0           = 4
*        quantity_is_not_1       = 5
*        interval_overflow       = 6
*        buffer_overflow         = 7
*        others                  = 8.
*
*    if sy-subrc <> 0.
*      ev_subrc = 4 . raise interval_not_found.
*    endif.
**-
*    modify zem_mail_t001 from ls_t001 .
*    ev_subrc = sy-subrc .
*
*    move-corresponding is_document_data to ls_t003 .
*
*    move : is_mail_header-proce_id to ls_t003-proce_id ,
*           ls_t001-mail_id         to ls_t003-mail_id  .
*
*    modify zem_mail_t003 from ls_t003 .
*    ev_subrc = sy-subrc .
*
**-
*    loop at it_packing_list into ls_packing_list .
*
*      move-corresponding ls_packing_list to ls_t004 .
*      move : is_mail_header-proce_id to ls_t004-proce_id ,
*             ls_t001-mail_id         to ls_t004-mail_id  .
*
*      add 1 to ls_t004-seqno . unpack ls_t004-seqno to ls_t004-seqno .
*      append ls_t004 to lt_t004 .
*
*    endloop .
*
*    modify zem_mail_t004 from table lt_t004 .
*
**-
*    loop at it_contents_txt into ls_contents_txt .
*
*      move-corresponding ls_contents_txt to ls_t005 .
*      move : is_mail_header-proce_id to ls_t005-proce_id ,
*             ls_t001-mail_id         to ls_t005-mail_id  .
*
*      add 1 to ls_t005-seqno . unpack ls_t005-seqno to ls_t005-seqno .
*      append ls_t005 to lt_t005 .
*
*    endloop .
*
*    modify zem_mail_t005 from table lt_t005 .
*
**-
*    loop at it_receivers into ls_receivers .
*
*      move-corresponding ls_receivers to ls_t006 .
*      move : is_mail_header-proce_id to ls_t006-proce_id ,
*             ls_t001-mail_id         to ls_t006-mail_id  .
*
*      add 1 to ls_t006-seqno . unpack ls_t006-seqno to ls_t006-seqno .
*      append ls_t006 to lt_t006 .
*
*    endloop .
*
*    modify zem_mail_t006 from table lt_t006 .
*
*    commit work and wait .
return.
  endmethod.


  method CONTROL_MAILS.
    data: lcl_send type ref to zcl_mail_cl002.

    create object lcl_send.

    types: BEGIN OF t_receivers_sel,
      PROCE_ID      Type ZEM_MAIL_DE003,
      MAIL_ID     Type  ZEM_MAIL_DE001,
      SEQNO         Type  SEQNO,
      RECEIVER     Type SO_RECNAME,

      END OF T_RECEIVERS_SEL.

    data: lt_receivers type TABLE OF T_RECEIVERS_SEL,
          lt_mails     type zem_mail_tt002,
          lt_sent      type zem_mail_tt002.

*    data: "ls_mail type zem_mail_t001,
*          ls_temp type zem_mail_t001.

    data: "lv_count type i,
"          lv_max   type i,
          lv_wait  type i.

    lv_wait = iv_wait.

    data: lt_overlap type table of zem_mail_t008.

    lt_mails[] = it_check[].

*Ardışık job'lar arası çakışma kontrolü
    select *
      from zem_mail_t008
      into table lt_overlap.

    loop at lt_mails into data(ls_mails).
      read table lt_overlap into data(ls_overlap) with key proce_id = ls_mails-proce_id "#EC CI_STDSEQ
                                                           mail_id  = ls_mails-mail_id.

      if ls_overlap is not initial.
        delete lt_mails.
        clear ls_overlap.
        continue.
      endif.
    endloop.

    loop at lt_overlap into ls_overlap.
      delete zem_mail_t008 from ls_overlap.
    endloop.

    clear lt_overlap.

    loop at lt_mails into ls_mails.
      ls_overlap-proce_id = ls_mails-proce_id.
      ls_overlap-mail_id  = ls_mails-mail_id.

      modify zem_mail_t008 from ls_overlap.
      clear ls_overlap.
    endloop.

*Mail alıcılarının çekilmesi
  if it_check is not initial.
    select    "#EC CI_ALL_FIELDS_NEEDED
       PROCE_ID
       MAIL_ID
       SEQNO
       RECEIVER
  from zem_mail_t006
      into corresponding fields of table lt_receivers
      for all entries in it_check
      where
        proce_id eq it_check-proce_id and
        mail_id  eq it_check-mail_id.
      endif.

*Alıcıların gönderilicek mailler tablosuyla birleştirilmesi
    loop at lt_mails assigning field-symbol(<check>).
      if <check> is assigned.
        read table lt_receivers assigning field-symbol(<receiver>) with key mail_id = <check>-mail_id.  "#EC CI_STDSEQ

        if <receiver> is assigned.
          <check>-seqno    = <receiver>-seqno.
          <check>-receiver = <receiver>-receiver.
          unassign: <receiver>.
        endif.
      endif.
    endloop.

*15.08.2021 - Maillerin konu ve vkn üzerinden kontrolü
    sort lt_mails by proce_id descending
                     mail_id  descending.

    loop at lt_mails assigning <check>.
      if <check> is assigned.
        if <check>-receiver    is initial or
           <check>-objdes      is initial or
           <check>-control_key is initial.

          <check>-is_allowed  = 'EMP'.
          <check>-statu       = 3.
          continue.
        endif.

        read table lt_sent into data(ls_sent) with key receiver    = <check>-receiver "#EC CI_STDSEQ
                                                       objdes      = <check>-objdes.

        if ls_sent is initial.
          read table lt_sent into ls_sent with key control_key = <check>-control_key  "#EC CI_STDSEQ
                                                   objdes      = <check>-objdes.

          if ls_sent is initial.
            ls_sent = <check>.
            append ls_sent to lt_sent.
            clear ls_sent.

          else.

            clear ls_sent.
            <check>-is_allowed  = 'MAX'.
            <check>-statu       = 3.
            continue.
          endif.

        else.

          clear ls_sent.
          <check>-is_allowed  = 'MAX'.
          <check>-statu       = 3.
          continue.
        endif.

        if <check>-is_allowed eq 'CTR'.
          <check>-is_allowed  = 'YES'.

          <check>-send_date = sy-datum.
          <check>-send_time = sy-uzeit.
        endif.
      endif.
    endloop.

*Kontrol sonrası mailleri göndericek metoda maillerin aktarılması
    lcl_send->send_mails(
      exporting
        it_mails = lt_mails
        iv_wait  = lv_wait
      importing
        et_mails = et_check ).
  endmethod.


  method SEND_MAILS.
    data: ls_mail_header   type zem_mail_s001,
          ls_document_data type sodocchgi1,
          lt_packing_list  type sopcklsti1_t,
          lt_contents_txt  type srm_t_solisti1,
          lt_receivers     type somlreci1_t.

    data: lv_proceid type zem_mail_de003,
          lv_mailid  type zem_mail_de001,
          lv_sender  type soextreci1-receiver,
          ls_mail    type zem_mail_t001,
          lt_mails   type zem_mail_tt002.

    lt_mails[] = it_mails[].

    loop at lt_mails assigning field-symbol(<mail>).
      if <mail> is assigned.
        if <mail>-is_allowed eq 'YES'.
          lv_proceid = <mail>-proce_id.
          lv_mailid  = <mail>-mail_id.

        else.
          clear: lv_proceid, lv_mailid, ls_mail.
          move-corresponding <mail> to ls_mail.
          modify zem_mail_t001 from ls_mail.
          continue.
        endif.
      endif.

      clear: ls_mail_header,  ls_document_data,
             lt_packing_list, lt_contents_txt,
             lt_receivers,    lv_sender.

  if lv_proceid is not initial and lv_mailid is not initial.
        select single sender
          from zem_mail_t001
          into corresponding fields of ls_mail_header
          where
            proce_id = lv_proceid and
            mail_id  = lv_mailid.

        lv_sender = ls_mail_header-sender.

        select single *
          from zem_mail_t003
          into corresponding fields of ls_document_data
          where
            proce_id = lv_proceid and
            mail_id  = lv_mailid.

        select *
          from zem_mail_t004
          into corresponding fields of table lt_packing_list
          where
            proce_id = lv_proceid and
            mail_id  = lv_mailid.

        select *
          from zem_mail_t005
          into corresponding fields of table lt_contents_txt
          where
            proce_id = lv_proceid and
            mail_id  = lv_mailid.

        select *
          from zem_mail_t006
          into corresponding fields of table lt_receivers
          where
            proce_id = lv_proceid and
            mail_id  = lv_mailid.
      endif.

      if ls_mail_header   is not initial and
         ls_document_data is not initial and
         lt_packing_list  is not initial and
         lt_contents_txt  is not initial and
         lt_receivers     is not initial and
         lv_sender        is not initial.

        call function 'SO_DOCUMENT_SEND_API1'
          exporting
            document_data              = ls_document_data
            put_in_outbox              = 'X'
            commit_work                = 'X'
            sender_address             = lv_sender
            sender_address_type        = 'SMTP'
          tables
            packing_list               = lt_packing_list
            contents_txt               = lt_contents_txt
            receivers                  = lt_receivers
          exceptions
            too_many_receivers         = 1
            document_not_sent          = 2
            document_type_not_exist    = 3
            operation_no_authorization = 4
            parameter_error            = 5
            x_error                    = 6
            enqueue_error              = 7
            others                     = 8.

        if sy-subrc eq 0.
          <mail>-statu = 2.
        endif.

        clear ls_mail.
        move-corresponding <mail> to ls_mail.
        modify zem_mail_t001 from ls_mail.

      endif.

      wait up to iv_wait seconds.
    endloop.

    et_mails[] = lt_mails.
  endmethod.
ENDCLASS.
