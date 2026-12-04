CLASS zcl_gg_salv_tooltips DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS add_tooltip
      IMPORTING
        type             TYPE zgg_salv_de_constant DEFAULT zcl_gg_salv_tooltip=>c_type_exception
        value            TYPE zgg_lvc_value
        tooltip          TYPE zgg_lvc_tip
      RETURNING
        VALUE(r_tooltip) TYPE REF TO zcl_gg_salv_tooltip
      RAISING
        zcx_gg_salv_existing.

    METHODS get_tooltip
      IMPORTING
        type             TYPE zgg_salv_de_constant DEFAULT zcl_gg_salv_tooltip=>c_type_exception
        value            TYPE zgg_lvc_value
      RETURNING
        VALUE(r_tooltip) TYPE REF TO zcl_gg_salv_tooltip.

    METHODS remove_tooltip
      IMPORTING
        type  TYPE zgg_salv_de_constant DEFAULT zcl_gg_salv_tooltip=>c_type_exception
        value TYPE zgg_lvc_value.

    METHODS clear.

  PRIVATE SECTION.
    DATA t_tooltips TYPE STANDARD TABLE OF REF TO zcl_gg_salv_tooltip WITH DEFAULT KEY.
ENDCLASS.

CLASS zcl_gg_salv_tooltips IMPLEMENTATION.
  METHOD add_tooltip.
    IF get_tooltip( type  = type
                    value = value ) IS BOUND.
      RAISE EXCEPTION TYPE zcx_gg_salv_existing.
    ENDIF.
    r_tooltip = NEW #( tooltip = tooltip
                       type    = type
                       value   = value ).
    APPEND r_tooltip TO t_tooltips.
  ENDMETHOD.

  METHOD get_tooltip.
    LOOP AT t_tooltips INTO DATA(lo_tooltip).
      IF lo_tooltip->get_type( ) = type AND lo_tooltip->get_value( ) = value.
        r_tooltip = lo_tooltip.
        RETURN.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD remove_tooltip.
    DATA(lo_tooltip) = get_tooltip( type  = type
                                    value = value ).
    DELETE t_tooltips WHERE table_line = lo_tooltip.
  ENDMETHOD.

  METHOD clear.
    CLEAR t_tooltips.
  ENDMETHOD.
ENDCLASS.
