CLASS zcl_gg_salv_selopt DEFINITION PUBLIC.
  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        sign   TYPE zgg_salv_de_selopt_sign
        option TYPE zgg_salv_de_selopt_option
        low    TYPE zgg_salv_de_selopt_low
        high   TYPE zgg_salv_de_selopt_high OPTIONAL.

    METHODS get_sign
      RETURNING
        VALUE(value) TYPE zgg_salv_de_selopt_sign.

    METHODS get_option
      RETURNING
        VALUE(value) TYPE zgg_salv_de_selopt_option.

    METHODS get_low
      RETURNING
        VALUE(value) TYPE zgg_salv_de_selopt_low.

    METHODS get_high
      RETURNING
        VALUE(value) TYPE zgg_salv_de_selopt_high.

    METHODS set_sign
      IMPORTING
        value TYPE zgg_salv_de_selopt_sign
      RAISING
        zcx_gg_salv_data_error.

    METHODS set_option
      IMPORTING
        value TYPE zgg_salv_de_selopt_option
      RAISING
        zcx_gg_salv_data_error.

    METHODS set_low
      IMPORTING
        value TYPE zgg_salv_de_selopt_low.

    METHODS set_high
      IMPORTING
        value TYPE zgg_salv_de_selopt_high.

  PRIVATE SECTION.
    DATA mv_sign TYPE zgg_salv_de_selopt_sign.
    DATA mv_option TYPE zgg_salv_de_selopt_option.
    DATA mv_low TYPE zgg_salv_de_selopt_low.
    DATA mv_high TYPE zgg_salv_de_selopt_high.

ENDCLASS.

CLASS zcl_gg_salv_selopt IMPLEMENTATION.

  METHOD constructor.
    mv_sign = sign.
    mv_option = option.
    mv_low = low.
    mv_high = high.
  ENDMETHOD.

  METHOD get_sign.
    value = mv_sign.
  ENDMETHOD.

  METHOD get_option.
    value = mv_option.
  ENDMETHOD.

  METHOD get_low.
    value = mv_low.
  ENDMETHOD.

  METHOD get_high.
    value = mv_high.
  ENDMETHOD.

  METHOD set_sign.
    IF value <> 'I' AND value <> 'E'.
      RAISE EXCEPTION TYPE zcx_gg_salv_data_error.
    ENDIF.
    mv_sign = value.
  ENDMETHOD.

  METHOD set_option.
    CASE value.
      WHEN 'EQ' OR 'NE' OR 'BT' OR 'NB' OR 'GE' OR 'GT' OR 'LE' OR 'LT' OR 'CP' OR 'NP'.
        mv_option = value.
      WHEN OTHERS.
        RAISE EXCEPTION TYPE zcx_gg_salv_data_error.
    ENDCASE.
  ENDMETHOD.

  METHOD set_low.
    mv_low = value.
  ENDMETHOD.

  METHOD set_high.
    mv_high = value.
  ENDMETHOD.

ENDCLASS.
