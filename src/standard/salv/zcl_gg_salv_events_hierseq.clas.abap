CLASS zcl_gg_salv_events_hierseq DEFINITION PUBLIC INHERITING FROM zcl_gg_salv_events GLOBAL FRIENDS zcl_gg_salv_hierseq_table.
  PUBLIC SECTION.

    EVENTS link_click
      EXPORTING
        VALUE(level)  TYPE i
        VALUE(row)    TYPE i
        VALUE(column) TYPE zgg_lvc_fname.

    EVENTS double_click
      EXPORTING
        VALUE(level)  TYPE i
        VALUE(row)    TYPE i
        VALUE(column) TYPE zgg_lvc_fname.

ENDCLASS.

CLASS zcl_gg_salv_events_hierseq IMPLEMENTATION.
ENDCLASS.
