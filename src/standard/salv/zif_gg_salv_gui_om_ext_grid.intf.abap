INTERFACE zif_gg_salv_gui_om_ext_grid PUBLIC.

  METHODS editable_restricted
    RETURNING
      VALUE(value) TYPE REF TO zif_gg_salv_gui_om_edit_restr.

ENDINTERFACE.
