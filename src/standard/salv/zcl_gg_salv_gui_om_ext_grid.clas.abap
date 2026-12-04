CLASS zcl_gg_salv_gui_om_ext_grid DEFINITION PUBLIC FINAL.
  PUBLIC SECTION.
    INTERFACES zif_gg_salv_gui_om_ext_grid.

    METHODS constructor
      IMPORTING
        columns TYPE REF TO zcl_gg_salv_columns_table.

  PRIVATE SECTION.
    DATA mo_columns TYPE REF TO zcl_gg_salv_columns_table.
    DATA mo_editable TYPE REF TO zif_gg_salv_gui_om_edit_restr.
ENDCLASS.

CLASS zcl_gg_salv_gui_om_ext_grid IMPLEMENTATION.

  METHOD constructor.
    mo_columns = columns.
  ENDMETHOD.

  METHOD zif_gg_salv_gui_om_ext_grid~editable_restricted.
    IF mo_editable IS NOT BOUND.
      mo_editable = NEW zcl_gg_salv_gui_om_edit_restr( mo_columns ).
    ENDIF.
    value = mo_editable.
  ENDMETHOD.

ENDCLASS.
