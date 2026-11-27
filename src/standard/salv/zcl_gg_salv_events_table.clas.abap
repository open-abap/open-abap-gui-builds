CLASS zcl_gg_salv_events_table DEFINITION PUBLIC INHERITING FROM zcl_gg_salv_events GLOBAL FRIENDS zcl_gg_salv_table.
  PUBLIC SECTION.

    INTERFACES zif_gg_salv_events_actions_tab.

    EVENTS double_click
      EXPORTING
        VALUE(row)    TYPE zgg_salv_de_row
        VALUE(column) TYPE zgg_salv_de_column.

    EVENTS link_click
      EXPORTING
        VALUE(row)    TYPE zgg_salv_de_row
        VALUE(column) TYPE zgg_salv_de_column.

  PROTECTED SECTION.
    METHODS raise_double_click
      IMPORTING
        row    TYPE zgg_salv_de_row
        column TYPE zgg_salv_de_column.

    METHODS raise_link_click
      IMPORTING
        row    TYPE zgg_salv_de_row
        column TYPE zgg_salv_de_column.

ENDCLASS.

CLASS zcl_gg_salv_events_table IMPLEMENTATION.

  METHOD raise_double_click.
    RAISE EVENT double_click
      EXPORTING
        row    = row
        column = column.
  ENDMETHOD.

  METHOD raise_link_click.
    RAISE EVENT link_click
      EXPORTING
        row    = row
        column = column.
  ENDMETHOD.

ENDCLASS.
