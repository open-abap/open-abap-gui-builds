CLASS zcl_gg_salv_filter DEFINITION PUBLIC.
  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        columnname TYPE zgg_lvc_fname.

    METHODS get_columnname
      RETURNING
        VALUE(value) TYPE zgg_lvc_fname.

    METHODS add_selopt
      IMPORTING
        sign         TYPE zgg_salv_de_selopt_sign DEFAULT 'I'
        option       TYPE zgg_salv_de_selopt_option DEFAULT 'EQ'
        low          TYPE zgg_salv_de_selopt_low OPTIONAL
        high         TYPE zgg_salv_de_selopt_high OPTIONAL
      RETURNING
        VALUE(value) TYPE REF TO zcl_gg_salv_selopt
      RAISING
        zcx_gg_salv_data_error.

    METHODS get
      RETURNING
        VALUE(value) TYPE zgg_salv_t_selopt.

    METHODS clear.

  PRIVATE SECTION.
    DATA mv_columnname TYPE zgg_lvc_fname.
    DATA mt_selopt TYPE zgg_salv_t_selopt.

ENDCLASS.

CLASS zcl_gg_salv_filter IMPLEMENTATION.

  METHOD constructor.
    mv_columnname = columnname.
  ENDMETHOD.

  METHOD get_columnname.
    value = mv_columnname.
  ENDMETHOD.

  METHOD add_selopt.
    value = NEW zcl_gg_salv_selopt( sign   = sign
                                option = option
                                low    = low
                                high   = high ).
* The setters check the sign and the option.
    value->set_sign( sign ).
    value->set_option( option ).
    APPEND value TO mt_selopt.
  ENDMETHOD.

  METHOD get.
    value = mt_selopt.
  ENDMETHOD.

  METHOD clear.
    CLEAR mt_selopt.
  ENDMETHOD.

ENDCLASS.
