CLASS zcl_gg_salv_functions DEFINITION PUBLIC GLOBAL FRIENDS zcl_gg_salv_table.
  PUBLIC SECTION.
    METHODS add_function
        IMPORTING
        name     TYPE any
        icon     TYPE any OPTIONAL
        text     TYPE any OPTIONAL
        tooltip  TYPE any
        position TYPE any.

    METHODS set_function
      IMPORTING
        name    TYPE zgg_salv_de_function
        boolean TYPE abap_bool
      RAISING
        zcx_gg_salv_not_found
        zcx_gg_salv_wrong_call.

    METHODS enable_function
      IMPORTING
        name    TYPE zgg_salv_de_function
        boolean TYPE abap_bool
      RAISING
        zcx_gg_salv_wrong_call
        zcx_gg_salv_not_found.

    METHODS set_all
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS get_functions
      RETURNING
        VALUE(value) TYPE zgg_salv_t_ui_func.

    METHODS remove_function
      IMPORTING
        name TYPE zgg_salv_de_function
      RAISING
        zcx_gg_salv_not_found
        zcx_gg_salv_wrong_call.

  PROTECTED SECTION.
    TYPES: BEGIN OF ty_function_state,
             name     TYPE zgg_salv_de_function,
             function TYPE REF TO zcl_gg_salv_function,
           END OF ty_function_state.
    TYPES ty_function_states TYPE STANDARD TABLE OF ty_function_state WITH DEFAULT KEY.
    DATA mt_functions TYPE ty_function_states.
    DATA mv_all TYPE abap_bool.
* Functions the program disabled; the toolbar does not grey them out yet.
    DATA mt_disabled TYPE STANDARD TABLE OF zgg_salv_de_function WITH DEFAULT KEY.

    METHODS set_named_visibility
      IMPORTING
        name  TYPE zgg_salv_de_function
        value TYPE abap_bool.

ENDCLASS.

CLASS zcl_gg_salv_functions IMPLEMENTATION.
  METHOD set_function.
    READ TABLE mt_functions INTO DATA(ls_function) WITH KEY name = name.
    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_gg_salv_not_found.
    ENDIF.
    ls_function-function->set_visible( boolean ).
    MODIFY mt_functions FROM ls_function INDEX sy-tabix.
  ENDMETHOD.

  METHOD enable_function.
    IF NOT line_exists( mt_functions[ name = name ] ).
      RAISE EXCEPTION TYPE zcx_gg_salv_not_found.
    ENDIF.
    DELETE mt_disabled WHERE table_line = name.
    IF boolean = abap_false.
      APPEND name TO mt_disabled.
    ENDIF.
  ENDMETHOD.

  METHOD remove_function.
    READ TABLE mt_functions TRANSPORTING NO FIELDS WITH KEY name = name.
    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_gg_salv_not_found.
    ENDIF.
    DELETE mt_functions INDEX sy-tabix.
  ENDMETHOD.

  METHOD get_functions.
    DATA ls_value LIKE LINE OF value.
    LOOP AT mt_functions INTO DATA(ls_function).
      ls_value-r_function = ls_function-function.
      APPEND ls_value TO value.
    ENDLOOP.
  ENDMETHOD.

  METHOD set_all.
    mv_all = value.
    LOOP AT mt_functions INTO DATA(ls_function).
      ls_function-function->set_visible( value ).
      MODIFY mt_functions FROM ls_function INDEX sy-tabix.
    ENDLOOP.
  ENDMETHOD.

  METHOD add_function.
    DATA lv_name TYPE zgg_salv_de_function.
    lv_name = name.
    IF line_exists( mt_functions[ name = lv_name ] ).
      RETURN.
    ENDIF.
    DATA(lo_function) = NEW zcl_gg_salv_function( ).
    lo_function->set_name( lv_name ).
    lo_function->set_icon( CONV string( icon ) ).
    lo_function->set_text( CONV string( text ) ).
    lo_function->set_tooltip( CONV string( tooltip ) ).
    lo_function->set_visible( abap_true ).
    APPEND VALUE #( name = lv_name function = lo_function ) TO mt_functions.
  ENDMETHOD.

  METHOD set_named_visibility.
    READ TABLE mt_functions INTO DATA(ls_function) WITH KEY name = name.
    IF sy-subrc = 0.
      ls_function-function->set_visible( value ).
      MODIFY mt_functions FROM ls_function INDEX sy-tabix.
    ELSE.
      add_function(
        name     = name
        tooltip  = name
        position = 0 ).
      READ TABLE mt_functions INTO ls_function WITH KEY name = name.
      IF sy-subrc = 0.
        ls_function-function->set_visible( value ).
        MODIFY mt_functions FROM ls_function INDEX sy-tabix.
      ENDIF.
    ENDIF.
  ENDMETHOD.

ENDCLASS.
