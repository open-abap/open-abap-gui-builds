CLASS zcl_gg_salv_tooltip DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CONSTANTS c_type_exception TYPE zgg_salv_de_constant VALUE 1.
    CONSTANTS c_type_icon TYPE zgg_salv_de_constant VALUE 2.
    CONSTANTS c_type_symbol TYPE zgg_salv_de_constant VALUE 3.
    CONSTANTS c_type_color TYPE zgg_salv_de_constant VALUE 4.
    CONSTANTS c_type_tree_style TYPE zgg_salv_de_constant VALUE 5.

    METHODS constructor
      IMPORTING
        tooltip TYPE zgg_lvc_tip
        type    TYPE zgg_salv_de_constant DEFAULT c_type_exception
        value   TYPE zgg_lvc_value.

    METHODS get_tooltip
      RETURNING
        VALUE(value) TYPE zgg_lvc_tip.

    METHODS get_type
      RETURNING
        VALUE(value) TYPE zgg_salv_de_constant.

    METHODS get_value
      RETURNING
        VALUE(value) TYPE zgg_lvc_value.

    METHODS set_tooltip
      IMPORTING
        value TYPE zgg_lvc_tip.

  PRIVATE SECTION.
    DATA tooltip TYPE zgg_lvc_tip.
    DATA type TYPE zgg_salv_de_constant.
    DATA value TYPE zgg_lvc_value.
ENDCLASS.

CLASS zcl_gg_salv_tooltip IMPLEMENTATION.
  METHOD constructor.
    me->tooltip = tooltip.
    me->type = type.
    me->value = value.
  ENDMETHOD.

  METHOD get_tooltip.
    value = tooltip.
  ENDMETHOD.

  METHOD get_type.
    value = type.
  ENDMETHOD.

  METHOD get_value.
    value = me->value.
  ENDMETHOD.

  METHOD set_tooltip.
    tooltip = value.
  ENDMETHOD.
ENDCLASS.
