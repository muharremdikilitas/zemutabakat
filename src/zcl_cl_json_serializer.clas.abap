class ZCL_CL_JSON_SERIALIZER definition
  public
  final
  create public .

*"* public components of class ZCL_CL_JSON_SERIALIZER
*"* do not include other source files here!!!
public section.

  class-methods CLASS_CONSTRUCTOR .
  methods CONSTRUCTOR
    importing
      !I_DATA type DATA .
  methods SERIALIZE .
  methods GET_DATA
    returning
      value(r_RVAL) type STRING .
protected section.
*"* protected components of class CL_TREX_JSON_SERIALIZER
*"* do not include other source files here!!!
private section.
*"* private components of class CL_TREX_JSON_SERIALIZER
*"* do not include other source files here!!!

  data FRAGMENTS type TREXT_STRING .
  data DATA_REF type ref to DATA .
  class-data GV_COLON type STRING .
  class-data GV_COMMA type STRING .

  methods RECURSE
    importing
      !I_DATA type DATA .
ENDCLASS.



CLASS ZCL_CL_JSON_SERIALIZER IMPLEMENTATION.


method CLASS_CONSTRUCTOR.
  cl_abap_string_utilities=>c2str_preserving_blanks(
      exporting source = ': '
      importing dest   = gv_colon ) .
  cl_abap_string_utilities=>c2str_preserving_blanks(
      exporting source = ', '
      importing dest   = gv_comma ) .
endmethod.


method CONSTRUCTOR.
  get reference of i_data into me->data_ref .
endmethod.


method GET_DATA.
  concatenate lines of me->fragments into r_rval .
endmethod.


method RECURSE.
  data:
    lv_type  type c ,
    lv_comps type i ,
    lv_lines type i ,
    lv_index type i ,
    lv_value type string .
  field-symbols:
    <itab> type any table ,
    <comp> type any .

  describe field i_data type lv_type components lv_comps .

  if lv_type = cl_abap_typedescr=>typekind_table .
*   itab -> array
    append '[' to me->fragments .
    assign i_data to <itab> .
    lv_lines = lines( <itab> ) .
    loop at <itab> assigning <comp> .
      add 1 to lv_index .
      recurse( <comp> ) .
      if lv_index < lv_lines .
        append gv_comma to me->fragments .
      endif .
    endloop .
    append ']' to fragments .
  else .
    if lv_comps is initial .
*     field -> scalar
*     todo: format
      lv_value = i_data .
      replace all occurrences of '\' in lv_value with '\\' .
*      replace all occurrences of '''' in l_value with '\\''' .
*      replace all occurrences of '"' in l_value with '''' .
      replace all occurrences of '"' in lv_value with '\"' .
*      replace all occurrences of '&' in l_value with '\&' .
      replace all occurrences of cl_abap_char_utilities=>cr_lf in lv_value with '\r\n' .
      replace all occurrences of cl_abap_char_utilities=>newline in lv_value with '\n' .
      replace all occurrences of cl_abap_char_utilities=>horizontal_tab in lv_value with '\t' .
      replace all occurrences of cl_abap_char_utilities=>backspace in lv_value with '\b' .
      replace all occurrences of cl_abap_char_utilities=>form_feed in lv_value with '\f' .
      concatenate '"' lv_value '"' into lv_value .
      append lv_value to me->fragments .
    else .
*     structure -> object
      data lv_typedescr type ref to cl_abap_structdescr .
      field-symbols <abapcomp> type abap_compdescr .

      append '{' to me->fragments .
      lv_typedescr ?= cl_abap_typedescr=>describe_by_data( i_data ) .
      loop at lv_typedescr->components assigning <abapcomp> .
        lv_index = sy-tabix .
*        concatenate <abapcomp>-name gv_colon into l_value .
        concatenate '"' <abapcomp>-name '"' gv_colon into lv_value .
        translate lv_value to lower case .
        append lv_value to me->fragments .
        assign component <abapcomp>-name of structure i_data to <comp> .
        recurse( <comp> ) .
        if lv_index < lv_comps .
          append gv_comma to me->fragments .
        endif .
      endloop .
      append '}' to me->fragments .
    endif .
  endif .
endmethod.


method SERIALIZE.
  field-symbols <data> type data .

  assign me->data_ref->* to <data> .
  recurse( <data> ) .
endmethod.
ENDCLASS.
