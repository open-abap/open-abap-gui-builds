* The addresses a SALV output links to; columns and cells name them by handle.
CLASS zcl_gg_salv_hyperlinks DEFINITION PUBLIC.
  PUBLIC SECTION.
    METHODS add_hyperlink
      IMPORTING
        handle       TYPE zgg_salv_de_hyperlink_handle
        hyperlink    TYPE clike OPTIONAL
      RETURNING
        VALUE(value) TYPE REF TO zcl_gg_salv_hyperlink
      RAISING
        zcx_gg_salv_existing.

    METHODS remove_hyperlink
      IMPORTING
        handle TYPE zgg_salv_de_hyperlink_handle
      RAISING
        zcx_gg_salv_not_found.

    METHODS get_hyperlink
      IMPORTING
        handle       TYPE zgg_salv_de_hyperlink_handle
      RETURNING
        VALUE(value) TYPE REF TO zcl_gg_salv_hyperlink
      RAISING
        zcx_gg_salv_not_found.

    METHODS get
      RETURNING
        VALUE(value) TYPE zgg_salv_t_hyperlink_ref.

    METHODS get_count
      RETURNING
        VALUE(value) TYPE i.

    METHODS clear.

  PRIVATE SECTION.
    DATA mt_hyperlinks TYPE zgg_salv_t_hyperlink_ref.
ENDCLASS.

CLASS zcl_gg_salv_hyperlinks IMPLEMENTATION.
  METHOD add_hyperlink.
    IF line_exists( mt_hyperlinks[ handle = handle ] ).
      RAISE EXCEPTION TYPE zcx_gg_salv_existing.
    ENDIF.
    value = NEW #( handle    = handle
                   hyperlink = hyperlink ).
    APPEND VALUE #( handle      = handle
                    r_hyperlink = value ) TO mt_hyperlinks.
  ENDMETHOD.

  METHOD remove_hyperlink.
    READ TABLE mt_hyperlinks TRANSPORTING NO FIELDS WITH KEY handle = handle.
    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_gg_salv_not_found.
    ENDIF.
    DELETE mt_hyperlinks INDEX sy-tabix.
  ENDMETHOD.

  METHOD get_hyperlink.
    READ TABLE mt_hyperlinks INTO DATA(ls_hyperlink) WITH KEY handle = handle.
    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_gg_salv_not_found.
    ENDIF.
    value = ls_hyperlink-r_hyperlink.
  ENDMETHOD.

  METHOD get.
    value = mt_hyperlinks.
  ENDMETHOD.

  METHOD get_count.
    value = lines( mt_hyperlinks ).
  ENDMETHOD.

  METHOD clear.
    CLEAR mt_hyperlinks.
  ENDMETHOD.
ENDCLASS.
