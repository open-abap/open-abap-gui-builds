CLASS zcl_gg_salv_form_text DEFINITION PUBLIC INHERITING FROM zcl_gg_salv_form_uie_text_view.
  PUBLIC SECTION.
    METHODS constructor
      IMPORTING
        text    TYPE any OPTIONAL
        tooltip TYPE any OPTIONAL.
ENDCLASS.

CLASS zcl_gg_salv_form_text IMPLEMENTATION.
  METHOD constructor.
    super->constructor( ).
    mv_text = text.
    mv_tooltip = tooltip.
  ENDMETHOD.
ENDCLASS.
