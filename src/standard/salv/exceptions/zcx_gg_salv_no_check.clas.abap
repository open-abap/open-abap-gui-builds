CLASS zcx_gg_salv_no_check DEFINITION PUBLIC INHERITING FROM cx_no_check.
  PUBLIC SECTION.
    INTERFACES zif_gg_alv_message.
ENDCLASS.

CLASS zcx_gg_salv_no_check IMPLEMENTATION.

  METHOD zif_gg_alv_message~get_message.
    RETURN. " todo, implement method
  ENDMETHOD.

ENDCLASS.
