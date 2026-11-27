CLASS zcl_gg_dd_button_element DEFINITION PUBLIC INHERITING FROM zcl_gg_dd_form_element
  GLOBAL FRIENDS zcl_gg_dd_form_area.
  PUBLIC SECTION.

    EVENTS clicked
      EXPORTING
        VALUE(sender) TYPE REF TO zcl_gg_dd_button_element.

  PRIVATE SECTION.
    DATA label TYPE string.
    DATA tooltip TYPE string.
    DATA a11y_label TYPE string.

ENDCLASS.

CLASS zcl_gg_dd_button_element IMPLEMENTATION.

ENDCLASS.
