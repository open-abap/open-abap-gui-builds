CLASS zcl_gg_salv_func_settings DEFINITION PUBLIC.
  PUBLIC SECTION.
    METHODS get_hyperlinks
      RETURNING
        VALUE(value) TYPE REF TO zcl_gg_salv_hyperlinks.
  PRIVATE SECTION.
    DATA mo_hyperlinks TYPE REF TO zcl_gg_salv_hyperlinks.
ENDCLASS.

CLASS zcl_gg_salv_func_settings IMPLEMENTATION.
  METHOD get_hyperlinks.
    IF mo_hyperlinks IS NOT BOUND.
      mo_hyperlinks = NEW zcl_gg_salv_hyperlinks( ).
    ENDIF.
    value = mo_hyperlinks.
  ENDMETHOD.
ENDCLASS.
