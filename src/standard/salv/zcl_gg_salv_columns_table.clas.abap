CLASS zcl_gg_salv_columns_table DEFINITION PUBLIC INHERITING FROM zcl_gg_salv_columns_list GLOBAL FRIENDS zcl_gg_salv_table.
  PUBLIC SECTION.

  PROTECTED SECTION.
    METHODS create_column REDEFINITION.

ENDCLASS.

CLASS zcl_gg_salv_columns_table IMPLEMENTATION.
  METHOD create_column.
    value = NEW zcl_gg_salv_column_table( columnname = columnname ).
  ENDMETHOD.
ENDCLASS.
