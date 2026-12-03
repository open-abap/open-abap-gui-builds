CLASS zcl_gg_salv_columns_table DEFINITION PUBLIC INHERITING FROM zcl_gg_salv_columns_list GLOBAL FRIENDS zcl_gg_salv_table.
  PUBLIC SECTION.
    METHODS set_cell_type_column
      IMPORTING value TYPE string.
    METHODS set_hyperlink_entry_column
      IMPORTING
        value TYPE any.

  PROTECTED SECTION.
    METHODS create_column REDEFINITION.

ENDCLASS.

CLASS zcl_gg_salv_columns_table IMPLEMENTATION.
  METHOD create_column.
    value = NEW zcl_gg_salv_column_table( columnname = columnname ).
  ENDMETHOD.

  METHOD set_hyperlink_entry_column.
    TRY.
        get_column( CONV zgg_lvc_fname( value ) )->set_technical( abap_true ).
      CATCH cx_root.
        RETURN.
    ENDTRY.
  ENDMETHOD.

  METHOD set_cell_type_column.
    TRY.
        get_column( CONV zgg_lvc_fname( value ) )->set_technical( abap_true ).
      CATCH cx_root.
        RETURN.
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
