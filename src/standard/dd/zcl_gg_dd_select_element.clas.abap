CLASS zcl_gg_dd_select_element DEFINITION PUBLIC INHERITING FROM zcl_gg_dd_form_element
  GLOBAL FRIENDS zcl_gg_dd_form_area.
  PUBLIC SECTION.

    DATA options TYPE sdydo_option_tab.
    DATA value TYPE sdydo_value.

    EVENTS selected
      EXPORTING
        VALUE(sender) TYPE REF TO zcl_gg_dd_select_element.

    METHODS set_value
      IMPORTING
        value TYPE sdydo_value.

  PRIVATE SECTION.
    DATA tooltip TYPE string.
    DATA a11y_label TYPE string.

ENDCLASS.

CLASS zcl_gg_dd_select_element IMPLEMENTATION.
  METHOD set_value.
    me->value = value.
    RAISE EVENT selected EXPORTING sender = me.
  ENDMETHOD.
ENDCLASS.
