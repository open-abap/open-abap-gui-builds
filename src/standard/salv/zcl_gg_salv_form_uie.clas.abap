CLASS zcl_gg_salv_form_uie DEFINITION PUBLIC INHERITING FROM zcl_gg_salv_form_element
  GLOBAL FRIENDS zcl_gg_salv_form_uie_lay_grid.
  PUBLIC SECTION.

    METHODS get_layout_data
      RETURNING
        VALUE(value) TYPE REF TO zcl_gg_salv_form_layout_data.

  PROTECTED SECTION.
    METHODS set_layout_data
      IMPORTING
        value TYPE REF TO zcl_gg_salv_form_layout_data.

  PRIVATE SECTION.
    DATA mo_layout_data TYPE REF TO zcl_gg_salv_form_layout_data.
ENDCLASS.

CLASS zcl_gg_salv_form_uie IMPLEMENTATION.

  METHOD set_layout_data.
    mo_layout_data = value.
  ENDMETHOD.

  METHOD get_layout_data.
    value = mo_layout_data.
  ENDMETHOD.

ENDCLASS.
