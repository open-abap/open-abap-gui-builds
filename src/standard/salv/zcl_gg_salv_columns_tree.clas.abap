CLASS zcl_gg_salv_columns_tree DEFINITION PUBLIC INHERITING FROM zcl_gg_salv_columns GLOBAL FRIENDS zcl_gg_salv_tree.
  PUBLIC SECTION.

    METHODS set_exception_column
      IMPORTING
        value TYPE zgg_lvc_fname
        group TYPE zgg_salv_de_constant DEFAULT 0
      RAISING
        zcx_gg_salv_data_error.

    METHODS get_exception_column
      RETURNING
        VALUE(value) TYPE zgg_lvc_fname.

  PROTECTED SECTION.
    METHODS create_column REDEFINITION.

  PRIVATE SECTION.
    DATA mv_exception_column TYPE zgg_lvc_fname.

ENDCLASS.

CLASS zcl_gg_salv_columns_tree IMPLEMENTATION.

  METHOD set_exception_column.
    mv_exception_column = value.
  ENDMETHOD.

  METHOD get_exception_column.
    value = mv_exception_column.
  ENDMETHOD.

  METHOD create_column.
    value = NEW zcl_gg_salv_column_tree( columnname = columnname ).
  ENDMETHOD.

ENDCLASS.
