CLASS zcl_gg_dragdropobject DEFINITION PUBLIC GLOBAL FRIENDS zcl_gg_gui_control.
  PUBLIC SECTION.
    DATA object TYPE REF TO object.
    DATA effect TYPE i.

    DATA flavor TYPE c LENGTH 40 READ-ONLY.
    DATA state TYPE i VALUE 0 READ-ONLY.

    METHODS abort.
ENDCLASS.

CLASS zcl_gg_dragdropobject IMPLEMENTATION.
  METHOD abort.
    state = -1.
    CLEAR effect.
  ENDMETHOD.

ENDCLASS.
