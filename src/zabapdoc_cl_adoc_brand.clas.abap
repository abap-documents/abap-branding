CLASS zabapdoc_cl_adoc_brand DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_profile,
             name TYPE string, primary TYPE string, accent TYPE string,
             font TYPE string, size TYPE i, margin TYPE i,
             header TYPE string, footer TYPE string, logo TYPE xstring,
             table_style TYPE string,
           END OF ty_profile.
    "! True for # and six hexadecimal digits in either case, for example #164758
    CLASS-METHODS valid_color IMPORTING color TYPE string RETURNING VALUE(ok) TYPE abap_bool.
    "! True if the name is filled, both colors are valid, the font is Arial, Georgia or Verdana,
    "! the size is 8 to 24 points, the margin 5 to 40 mm and the logo at most 250000 bytes.
    "! Header, footer, table style and the content of the logo are not checked.
    CLASS-METHODS valid IMPORTING profile TYPE ty_profile RETURNING VALUE(ok) TYPE abap_bool.
    "! Profile for Classic, Modern, Industrial, Minimal or Corporate, spelled exactly so.
    "! Any other name returns an initial profile, which is not valid.
    CLASS-METHODS theme IMPORTING name TYPE string RETURNING VALUE(profile) TYPE ty_profile.
ENDCLASS.

CLASS zabapdoc_cl_adoc_brand IMPLEMENTATION.
  METHOD valid_color.
    IF strlen( color ) = 7 AND color(1) = '#' AND color+1 CO '0123456789ABCDEFabcdef'.
      ok = abap_true.
    ENDIF.
  ENDMETHOD.

  METHOD valid.
    IF profile-name IS NOT INITIAL AND valid_color( profile-primary ) = abap_true
        AND valid_color( profile-accent ) = abap_true AND profile-size BETWEEN 8 AND 24
        AND profile-margin BETWEEN 5 AND 40 AND xstrlen( profile-logo ) <= 250000
        AND ( profile-font = 'Arial' OR profile-font = 'Georgia' OR profile-font = 'Verdana' ).
      ok = abap_true.
    ENDIF.
  ENDMETHOD.

  METHOD theme.
    CLEAR profile.
    profile-name = name.
    profile-font = `Arial`.
    profile-size = 11.
    profile-margin = 18.
    profile-table_style = `lined`.
    CASE name.
      WHEN 'Classic'.
        profile-primary = '#243653'.
        profile-accent = '#995427'.
        profile-font = 'Georgia'.
      WHEN 'Modern'.
        profile-primary = '#164758'.
        profile-accent = '#087867'.
        profile-table_style = 'striped'.
      WHEN 'Industrial'.
        profile-primary = '#303947'.
        profile-accent = '#B54209'.
        profile-font = 'Verdana'.
      WHEN 'Minimal'.
        profile-primary = '#222222'.
        profile-accent = '#545454'.
        profile-table_style = 'plain'.
      WHEN 'Corporate'.
        profile-primary = '#123476'.
        profile-accent = '#6040AC'.
      WHEN OTHERS.
        CLEAR profile.
    ENDCASE.
  ENDMETHOD.
ENDCLASS.
