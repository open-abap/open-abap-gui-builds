CLASS zcl_gg_salv_aggregation DEFINITION PUBLIC.
  PUBLIC SECTION.
    METHODS constructor
      IMPORTING
        columnname  TYPE zgg_lvc_fname
        aggregation TYPE zgg_salv_de_aggregation
      RAISING
        zcx_gg_salv_data_error.

    METHODS clear.

    METHODS get
      RETURNING
        VALUE(value) TYPE zgg_salv_de_aggregation.

    METHODS get_columnname
      RETURNING
        VALUE(value) TYPE zgg_lvc_fname.

    METHODS set
      IMPORTING
        aggregation TYPE zgg_salv_de_aggregation DEFAULT zif_gg_salv_c_aggregation=>total
      RAISING
        zcx_gg_salv_data_error.

  PRIVATE SECTION.
    DATA mv_columnname TYPE zgg_lvc_fname.
    DATA mv_aggregation TYPE zgg_salv_de_aggregation.
ENDCLASS.

CLASS zcl_gg_salv_aggregation IMPLEMENTATION.
  METHOD constructor.
    mv_columnname = columnname.
    set( aggregation ).
  ENDMETHOD.

  METHOD clear.
    mv_aggregation = zif_gg_salv_c_aggregation=>none.
  ENDMETHOD.

  METHOD get.
    value = mv_aggregation.
  ENDMETHOD.

  METHOD get_columnname.
    value = mv_columnname.
  ENDMETHOD.

  METHOD set.
    IF aggregation < zif_gg_salv_c_aggregation=>none OR aggregation > zif_gg_salv_c_aggregation=>average.
      RAISE EXCEPTION TYPE zcx_gg_salv_data_error.
    ENDIF.
    mv_aggregation = aggregation.
  ENDMETHOD.

ENDCLASS.
