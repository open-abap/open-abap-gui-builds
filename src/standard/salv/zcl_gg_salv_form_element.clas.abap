* A SALV form (top or end of list) is a tree of elements. Each element renders
* itself; cl_salv_list_frame puts the HTML above or below the list.
CLASS zcl_gg_salv_form_element DEFINITION PUBLIC
  GLOBAL FRIENDS zcl_gg_salv_list_frame zcl_gg_salv_form_layout_grid zcl_gg_salv_form_layout_flow.
  PUBLIC SECTION.
  PROTECTED SECTION.
    METHODS render_html
      RETURNING
        VALUE(result) TYPE string.
ENDCLASS.

CLASS zcl_gg_salv_form_element IMPLEMENTATION.
  METHOD render_html.
    RETURN.
  ENDMETHOD.
ENDCLASS.
