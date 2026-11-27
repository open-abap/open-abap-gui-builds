INTERFACE zif_gg_salv_events_actions_tab PUBLIC.

  EVENTS double_click
    EXPORTING
      VALUE(row)    TYPE zgg_salv_de_row
      VALUE(column) TYPE zgg_salv_de_column.

  EVENTS link_click
    EXPORTING
      VALUE(row)    TYPE zgg_salv_de_row
      VALUE(column) TYPE zgg_salv_de_column.

ENDINTERFACE.
