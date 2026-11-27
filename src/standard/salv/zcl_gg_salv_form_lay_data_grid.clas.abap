CLASS zcl_gg_salv_form_lay_data_grid DEFINITION PUBLIC INHERITING FROM zcl_gg_salv_form_layout_data.
  PUBLIC SECTION.

    METHODS set_h_align
      IMPORTING
        value TYPE i.

    METHODS get_h_align
      RETURNING
        VALUE(value) TYPE i.
  PRIVATE SECTION.
    DATA mv_h_align TYPE i.

ENDCLASS.

CLASS zcl_gg_salv_form_lay_data_grid IMPLEMENTATION.

  METHOD set_h_align.
    mv_h_align = value.
  ENDMETHOD.

  METHOD get_h_align.
    value = mv_h_align.
  ENDMETHOD.

ENDCLASS.
