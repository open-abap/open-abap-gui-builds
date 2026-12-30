CLASS ltcl_metadata DEFINITION FINAL FOR TESTING DURATION SHORT RISK LEVEL HARMLESS.
  PRIVATE SECTION.
    METHODS filters_become_criteria FOR TESTING RAISING cx_static_check.
    METHODS sorts_become_criteria FOR TESTING RAISING cx_static_check.

* The filters and sorts of a list accept its own columns only.
    METHODS new_list
      RETURNING
        VALUE(result) TYPE REF TO zcl_gg_salv_table
      RAISING
        cx_static_check.
ENDCLASS.

CLASS ltcl_metadata IMPLEMENTATION.
  METHOD new_list.
    TYPES: BEGIN OF ty_flight,
             carrid TYPE c LENGTH 3,
           END OF ty_flight.
    DATA lt_flights TYPE STANDARD TABLE OF ty_flight WITH DEFAULT KEY.

    zcl_gg_salv_table=>factory( IMPORTING r_salv_table = result
                            CHANGING  t_table      = lt_flights ).
  ENDMETHOD.

  METHOD filters_become_criteria.
    DATA(lo_filters) = new_list( )->get_filters( ).
    cl_abap_unit_assert=>assert_initial( zcl_gg_salv_controller_meta=>get_lvc_filter( lo_filters ) ).
    lo_filters->add_filter( columnname = 'CARRID'
                            low        = 'LH' ).
    DATA(lt_filter) = zcl_gg_salv_controller_meta=>get_lvc_filter( lo_filters ).
    cl_abap_unit_assert=>assert_equals( act = lines( lt_filter )
                                        exp = 1 ).
    cl_abap_unit_assert=>assert_equals( act = |{ lt_filter[ 1 ]-fieldname } { lt_filter[ 1 ]-sign }{ lt_filter[ 1 ]-option } { lt_filter[ 1 ]-low }|
                                        exp = `CARRID IEQ LH` ).
  ENDMETHOD.

  METHOD sorts_become_criteria.
    DATA(lo_sorts) = new_list( )->get_sorts( ).
    lo_sorts->add_sort( columnname = 'CARRID'
                        sequence   = zif_gg_salv_c_sort=>sort_down ).
    DATA(lt_sort) = zcl_gg_salv_controller_meta=>get_lvc_sort( lo_sorts ).
    cl_abap_unit_assert=>assert_equals( act = lines( lt_sort )
                                        exp = 1 ).
    cl_abap_unit_assert=>assert_equals( act = lt_sort[ 1 ]-down
                                        exp = abap_true ).
  ENDMETHOD.
ENDCLASS.
