CLASS zcl_gg_salv_events_tree DEFINITION PUBLIC INHERITING FROM zcl_gg_salv_events GLOBAL FRIENDS zcl_gg_salv_tree.
  PUBLIC SECTION.

    INTERFACES zif_gg_salv_events_tree.

    EVENTS link_click
      EXPORTING
        VALUE(columnname) TYPE zgg_lvc_fname
        VALUE(node_key)   TYPE zgg_salv_de_node_key.

    EVENTS double_click
      EXPORTING
        VALUE(columnname) TYPE zgg_lvc_fname
        VALUE(node_key)   TYPE zgg_salv_de_node_key.

    EVENTS checkbox_change
      EXPORTING
        VALUE(columnname) TYPE zgg_lvc_fname
        VALUE(node_key)   TYPE zgg_salv_de_node_key
        VALUE(checked)    TYPE abap_bool.

    EVENTS keypress
      EXPORTING
        VALUE(columnname) TYPE zgg_lvc_fname
        VALUE(node_key)   TYPE zgg_salv_de_node_key
        VALUE(key)        TYPE zgg_salv_de_constant.

    EVENTS expand_empty_folder
      EXPORTING
        VALUE(node_key) TYPE zgg_salv_de_node_key.

  PRIVATE SECTION.

    METHODS raise_link_click
      IMPORTING
        columnname TYPE zgg_lvc_fname
        node_key   TYPE zgg_salv_de_node_key.

    METHODS raise_double_click
      IMPORTING
        columnname TYPE zgg_lvc_fname
        node_key   TYPE zgg_salv_de_node_key.

    METHODS raise_checkbox_change
      IMPORTING
        columnname TYPE zgg_lvc_fname
        node_key   TYPE zgg_salv_de_node_key
        checked    TYPE abap_bool.

    METHODS raise_keypress
      IMPORTING
        columnname TYPE zgg_lvc_fname
        node_key   TYPE zgg_salv_de_node_key
        key        TYPE zgg_salv_de_constant.

    METHODS raise_expand_empty_folder
      IMPORTING
        node_key TYPE zgg_salv_de_node_key.

ENDCLASS.

CLASS zcl_gg_salv_events_tree IMPLEMENTATION.

  METHOD raise_link_click.
    RAISE EVENT link_click
      EXPORTING
        columnname = columnname
        node_key   = node_key.
  ENDMETHOD.

  METHOD raise_double_click.
    RAISE EVENT double_click
      EXPORTING
        columnname = columnname
        node_key   = node_key.
  ENDMETHOD.

  METHOD raise_checkbox_change.
    RAISE EVENT checkbox_change
      EXPORTING
        columnname = columnname
        node_key   = node_key
        checked    = checked.
  ENDMETHOD.

  METHOD raise_keypress.
    RAISE EVENT keypress
      EXPORTING
        columnname = columnname
        node_key   = node_key
        key        = key.
  ENDMETHOD.

  METHOD raise_expand_empty_folder.
    RAISE EVENT expand_empty_folder
      EXPORTING
        node_key = node_key.
  ENDMETHOD.

ENDCLASS.
