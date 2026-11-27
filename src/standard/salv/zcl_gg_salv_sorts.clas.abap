CLASS zcl_gg_salv_sorts DEFINITION PUBLIC.
  PUBLIC SECTION.

    METHODS add_sort
      IMPORTING
        columnname   TYPE clike
        sequence     TYPE any OPTIONAL
        position     TYPE i OPTIONAL
        subtotal     TYPE abap_bool DEFAULT abap_false
        group        TYPE i OPTIONAL
        obligatory   TYPE abap_bool OPTIONAL
      RETURNING
        VALUE(value) TYPE REF TO zcl_gg_salv_sort
      RAISING
        zcx_gg_salv_not_found
        zcx_gg_salv_existing
        zcx_gg_salv_data_error.

    METHODS set_compressed_subtotal
      IMPORTING
        value TYPE zgg_lvc_fname OPTIONAL.

    METHODS clear.

    METHODS get
      RETURNING
        VALUE(value) TYPE zgg_salv_t_sort_ref.

  PRIVATE SECTION.
    DATA mt_sorts TYPE zgg_salv_t_sort_ref.
    DATA mv_compressed_subtotal TYPE zgg_lvc_fname.
ENDCLASS.

CLASS zcl_gg_salv_sorts IMPLEMENTATION.
  METHOD clear.
    CLEAR mt_sorts.
    CLEAR mv_compressed_subtotal.
  ENDMETHOD.

  METHOD set_compressed_subtotal.
    mv_compressed_subtotal = value.
  ENDMETHOD.

  METHOD add_sort.
    DATA(lv_columnname) = CONV zgg_lvc_fname( columnname ).
    IF lv_columnname IS INITIAL.
      RAISE EXCEPTION TYPE zcx_gg_salv_data_error.
    ENDIF.
    IF line_exists( mt_sorts[ columnname = lv_columnname ] ).
      RAISE EXCEPTION TYPE zcx_gg_salv_existing.
    ENDIF.
    value = NEW zcl_gg_salv_sort(
      columnname = lv_columnname
      sequence   = CONV i( sequence )
      subtotal   = subtotal
      group      = group
      obligatory = obligatory ).
    APPEND VALUE #( columnname = lv_columnname
                    r_sort     = value ) TO mt_sorts.
  ENDMETHOD.

  METHOD get.
    value = mt_sorts.
  ENDMETHOD.
ENDCLASS.
