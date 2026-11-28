CLASS zcl_gg_salv_columns_hierseq DEFINITION PUBLIC INHERITING FROM zcl_gg_salv_columns_list GLOBAL FRIENDS zcl_gg_salv_hierseq_level.
  PUBLIC SECTION.

    METHODS set_expand_column
      IMPORTING
        value TYPE zgg_lvc_fname
      RAISING
        zcx_gg_salv_data_error.

    METHODS get_expand_column
      RETURNING
        VALUE(value) TYPE zgg_lvc_fname.

  PROTECTED SECTION.
    METHODS create_column REDEFINITION.

  PRIVATE SECTION.
    DATA mv_expand_column TYPE zgg_lvc_fname.

ENDCLASS.

CLASS zcl_gg_salv_columns_hierseq IMPLEMENTATION.

  METHOD set_expand_column.
    mv_expand_column = value.
  ENDMETHOD.

  METHOD get_expand_column.
    value = mv_expand_column.
  ENDMETHOD.

  METHOD create_column.
    value = NEW zcl_gg_salv_column_hierseq( columnname = columnname ).
  ENDMETHOD.

ENDCLASS.
