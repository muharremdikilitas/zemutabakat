
process before output.

  module status_0100.

  call subscreen subscreen_101 including sy-repid '101'.

***

process after input.

  call subscreen subscreen_101.
  field subj module user_command_0100.

***

process on value-request.
  field attch  module f4_attch.
  field attch2 module f4_attch2.
  field attch3 module f4_attch3.
