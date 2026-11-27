INTERFACE zif_gg_salv_events_functions PUBLIC.

  EVENTS added_function
    EXPORTING
      VALUE(e_salv_function) TYPE zgg_salv_de_function.

  EVENTS before_salv_function
    EXPORTING
      VALUE(e_salv_function) TYPE zgg_salv_de_function.

  EVENTS after_salv_function
    EXPORTING
      VALUE(e_salv_function) TYPE zgg_salv_de_function.

ENDINTERFACE.
