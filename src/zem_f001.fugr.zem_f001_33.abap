function zem_f001_33.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  CHANGING
*"     REFERENCE(C_UTF8) TYPE  STRING
*"----------------------------------------------------------------------

  replace all occurrences of :'&#304;'      in c_utf8 with 'İ',
                              '&#305;'      in c_utf8 with 'ı',
                              '&#214;'      in c_utf8 with 'Ö',
                              '&#246;'      in c_utf8 with 'ö',
                              '&#220;'      in c_utf8 with 'Ü',
                              '&#252;'      in c_utf8 with 'ü',
                              '&#199;'      in c_utf8 with 'Ç',
                              '&#231;'      in c_utf8 with 'ç',
                              '&#286;'      in c_utf8 with 'Ğ',
                              '&#287;'      in c_utf8 with 'ğ',
                              '&#350;'      in c_utf8 with 'Ş',
                              '&#351;'      in c_utf8 with 'ş',
                              '&#8356;'     in c_utf8 with '#',
                              '_|_304;'      in c_utf8 with 'İ',
                              '_|_305;'      in c_utf8 with 'ı',
                              '_|_214;'      in c_utf8 with 'Ö',
                              '_|_246;'      in c_utf8 with 'ö',
                              '_|_220;'      in c_utf8 with 'Ü',
                              '_|_252;'      in c_utf8 with 'ü',
                              '_|_199;'      in c_utf8 with 'Ç',
                              '_|_231;'      in c_utf8 with 'ç',
                              '_|_286;'      in c_utf8 with 'Ğ',
                              '_|_287;'      in c_utf8 with 'ğ',
                              '_|_350;'      in c_utf8 with 'Ş',
                              '_|_351;'      in c_utf8 with 'ş',
                              '_|_8356;'     in c_utf8 with '#',
                              '_|_n;'     in c_utf8 with ` `.

endfunction.
