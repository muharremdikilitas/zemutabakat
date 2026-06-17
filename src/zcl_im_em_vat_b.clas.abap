class ZCL_IM_EM_VAT_B definition
  public
  final
  create public .

public section.

  interfaces /SAPTR/IF_EX_VAT_B .
protected section.
private section.
ENDCLASS.



CLASS ZCL_IM_EM_VAT_B IMPLEMENTATION.


  method /saptr/if_ex_vat_b~modify_forms.

    data lv_subrc type sy-subrc .

    call function 'ZEM_F001_36'
      importing
        subrc = lv_subrc.

    if lv_subrc eq 0 .

      call function 'ZEM_F001_37'
        tables
          itabbsd = itabbsd
          itabbad = itabbad
          itabbsh = itabbsh
          itabbah = itabbah.

      leave program .

    endif .
  endmethod.
ENDCLASS.
