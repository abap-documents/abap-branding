CLASS ltcl_test DEFINITION FINAL FOR TESTING DURATION SHORT RISK LEVEL HARMLESS.
  PRIVATE SECTION.
    METHODS scenario FOR TESTING.
    METHODS every_theme_is_valid FOR TESTING.
    METHODS unknown_theme FOR TESTING.
    METHODS colors FOR TESTING.
    METHODS limits FOR TESTING.
ENDCLASS.

CLASS ltcl_test IMPLEMENTATION.
  METHOD scenario.
    DATA p TYPE zabapdoc_cl_adoc_brand=>ty_profile.
    p = zabapdoc_cl_adoc_brand=>theme( `Classic` ).
    cl_abap_unit_assert=>assert_true( zabapdoc_cl_adoc_brand=>valid( p ) ).
    p-primary = '#12ZZ00'.
    cl_abap_unit_assert=>assert_false( zabapdoc_cl_adoc_brand=>valid( p ) ).
    cl_abap_unit_assert=>assert_false( zabapdoc_cl_adoc_brand=>valid_color( `x` ) ).
  ENDMETHOD.

  METHOD every_theme_is_valid.
    DATA names TYPE string_table.
    DATA temp1 TYPE string_table.
    CLEAR temp1.
    INSERT `Classic` INTO TABLE temp1.
    INSERT `Modern` INTO TABLE temp1.
    INSERT `Industrial` INTO TABLE temp1.
    INSERT `Minimal` INTO TABLE temp1.
    INSERT `Corporate` INTO TABLE temp1.
    names = temp1.
    DATA name LIKE LINE OF names.
    LOOP AT names INTO name.
      cl_abap_unit_assert=>assert_true( act = zabapdoc_cl_adoc_brand=>valid( zabapdoc_cl_adoc_brand=>theme( name ) )
                                        msg = name ).
    ENDLOOP.
  ENDMETHOD.

  METHOD unknown_theme.
    DATA p TYPE zabapdoc_cl_adoc_brand=>ty_profile.
    p = zabapdoc_cl_adoc_brand=>theme( `modern` ).
    cl_abap_unit_assert=>assert_initial( p ).
    cl_abap_unit_assert=>assert_false( zabapdoc_cl_adoc_brand=>valid( p ) ).
  ENDMETHOD.

  METHOD colors.
    cl_abap_unit_assert=>assert_true( zabapdoc_cl_adoc_brand=>valid_color( `#aBcDeF` ) ).
    cl_abap_unit_assert=>assert_false( zabapdoc_cl_adoc_brand=>valid_color( `` ) ).
    cl_abap_unit_assert=>assert_false( zabapdoc_cl_adoc_brand=>valid_color( `#12345` ) ).
    cl_abap_unit_assert=>assert_false( zabapdoc_cl_adoc_brand=>valid_color( `#1234567` ) ).
    cl_abap_unit_assert=>assert_false( zabapdoc_cl_adoc_brand=>valid_color( `1234567` ) ).
    cl_abap_unit_assert=>assert_false( zabapdoc_cl_adoc_brand=>valid_color( `#12345 ` ) ).
  ENDMETHOD.

  METHOD limits.
    DATA p TYPE zabapdoc_cl_adoc_brand=>ty_profile.
    p = zabapdoc_cl_adoc_brand=>theme( `Modern` ).
    p-size = 8.
    p-margin = 40.
    cl_abap_unit_assert=>assert_true( zabapdoc_cl_adoc_brand=>valid( p ) ).
    p-size = 7.
    cl_abap_unit_assert=>assert_false( zabapdoc_cl_adoc_brand=>valid( p ) ).
    p-size = 24.
    p-margin = 5.
    cl_abap_unit_assert=>assert_true( zabapdoc_cl_adoc_brand=>valid( p ) ).
    p-margin = 4.
    cl_abap_unit_assert=>assert_false( zabapdoc_cl_adoc_brand=>valid( p ) ).
    p-margin = 5.
    p-font = `Comic Sans`.
    cl_abap_unit_assert=>assert_false( zabapdoc_cl_adoc_brand=>valid( p ) ).
    p-font = `Arial`.
    CLEAR p-name.
    cl_abap_unit_assert=>assert_false( zabapdoc_cl_adoc_brand=>valid( p ) ).
  ENDMETHOD.
ENDCLASS.
