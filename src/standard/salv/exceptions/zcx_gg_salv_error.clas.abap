CLASS zcx_gg_salv_error DEFINITION PUBLIC INHERITING FROM cx_static_check.
  PUBLIC SECTION.
    INTERFACES zif_gg_alv_message.

    ALIASES get_message FOR zif_gg_alv_message~get_message.
ENDCLASS.

CLASS zcx_gg_salv_error IMPLEMENTATION.

  METHOD zif_gg_alv_message~get_message.
    RETURN. " todo, implement method
  ENDMETHOD.

ENDCLASS.
