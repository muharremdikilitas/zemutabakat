*"* local class implementation for public class
*"* use this source file for the implementation part of
*"* local helper classes

class lcl_test implementation .
  method setup .
  endmethod .
  method teardown .
    clear serializer .
  endmethod .
  method test_scalar .
    data lv_value type string .

    concatenate 'a''"&\'
      cl_abap_char_utilities=>newline
      cl_abap_char_utilities=>cr_lf
      cl_abap_char_utilities=>horizontal_tab
      cl_abap_char_utilities=>backspace
      cl_abap_char_utilities=>form_feed
      into lv_value .

    create object serializer exporting i_data = lv_value .
    serializer->serialize( ) .

    result = serializer->get_data( ) .
    assert_equals(
        exp = '"a\''\"\&\\\n\r\n\t\b\f"'
        act = result ) .

  endmethod .
  method test_struct .
    data lv_struct type t_struct .

    lv_struct-c1 = 'comp1' .
    lv_struct-c2 = 'comp2' .

    create object serializer exporting i_data = lv_struct .
    serializer->serialize( ) .

    result = serializer->get_data( ) .
    assert_equals(
        exp = '{c1: "comp1", c2: "comp2"}'
        act = result ) .
  endmethod .
  method test_itab .
    data lv_itab type standard table of string .

    append 'line1' to lv_itab .
    append 'line2' to lv_itab .

    create object serializer exporting i_data = lv_itab .
    serializer->serialize( ) .

    result = serializer->get_data( ) .
    assert_equals(
        exp = '["line1", "line2"]'
        act = result ) .
  endmethod .
  method test_deep .
    data:
      begin of lv_deep ,
        itab1 type standard table of t_struct ,
        itab2 type standard table of t_struct ,
      end of lv_deep ,
      lv_row type t_struct .

    lv_row-c1 = 'comp1' .
    lv_row-c2 = 'comp2' .
    append lv_row to lv_deep-itab1 .
    append lv_row to lv_deep-itab1 .
    append lv_row to lv_deep-itab2 .
    append lv_row to lv_deep-itab2 .

    create object serializer exporting i_data = lv_deep .
    serializer->serialize( ) .

    result = serializer->get_data( ) .

    constants c_exp_comp type string value '{c1: "comp1", c2: "comp2"}' .
    data lv_expected type string value
          '{itab1: [&comp, &comp], itab2: [&comp, &comp]}' .
    replace all occurrences of '&comp' in lv_expected with c_exp_comp .

    assert_equals(
        exp = lv_expected
        act = result ) .
  endmethod .
endclass .
