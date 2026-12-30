* The functions of a table or a hierarchical-sequential list.
CLASS zcl_gg_salv_functions_list DEFINITION PUBLIC INHERITING FROM zcl_gg_salv_functions GLOBAL FRIENDS zcl_gg_salv_table.
  PUBLIC SECTION.

    METHODS set_default
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_group_sort
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_group_filter
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_group_aggregation
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_group_subtotal
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_group_view
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_group_export
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_group_layout
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_abc_analysis
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_aggregation_average
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_aggregation_count
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_aggregation_maximum
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_aggregation_minimum
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_aggregation_total
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_detail
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_export_folder
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_export_html
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_export_localfile
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_export_mail
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_export_send
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_export_spreadsheet
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_export_wordprocessor
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_export_xml
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_filter
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_filter_delete
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_find
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_find_more
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_graphics
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_layout_change
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_layout_load
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_layout_maintain
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_layout_save
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_print
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_print_preview
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_sort_asc
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_sort_desc
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_subtotals
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_subtotals_outline
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_view_crystal
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_view_excel
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_view_grid
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

    METHODS set_view_lotus
      IMPORTING
        value TYPE abap_bool DEFAULT abap_true.

  PROTECTED SECTION.
    METHODS generic_functions REDEFINITION.

ENDCLASS.

CLASS zcl_gg_salv_functions_list IMPLEMENTATION.
  METHOD set_default.
    set_generic( names   = VALUE #(
                   ( zif_gg_salv_c_function=>sort_asc )
                   ( zif_gg_salv_c_function=>sort_desc )
                   ( zif_gg_salv_c_function=>find )
                   ( zif_gg_salv_c_function=>find_more )
                   ( zif_gg_salv_c_function=>filter )
                   ( zif_gg_salv_c_function=>filter_delete )
                   ( zif_gg_salv_c_function=>agg_totals )
                   ( zif_gg_salv_c_function=>agg_average )
                   ( zif_gg_salv_c_function=>agg_min )
                   ( zif_gg_salv_c_function=>agg_max )
                   ( zif_gg_salv_c_function=>agg_count )
                   ( zif_gg_salv_c_function=>subtotals )
                   ( zif_gg_salv_c_function=>outline )
                   ( zif_gg_salv_c_function=>print )
                   ( zif_gg_salv_c_function=>layout_change )
                   ( zif_gg_salv_c_function=>layout_load )
                   ( zif_gg_salv_c_function=>layout_save )
                   ( zif_gg_salv_c_function=>layout_maintain ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>default ).
  ENDMETHOD.

  METHOD set_group_sort.
    set_generic( names   = VALUE #(
                   ( zif_gg_salv_c_function=>sort_asc )
                   ( zif_gg_salv_c_function=>sort_desc ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>group ).
  ENDMETHOD.

  METHOD set_group_filter.
    set_generic( names   = VALUE #(
                   ( zif_gg_salv_c_function=>filter )
                   ( zif_gg_salv_c_function=>filter_delete ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>group ).
  ENDMETHOD.

  METHOD set_group_aggregation.
    set_generic( names   = VALUE #(
                   ( zif_gg_salv_c_function=>agg_totals )
                   ( zif_gg_salv_c_function=>agg_average )
                   ( zif_gg_salv_c_function=>agg_min )
                   ( zif_gg_salv_c_function=>agg_max )
                   ( zif_gg_salv_c_function=>agg_count ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>group ).
  ENDMETHOD.

  METHOD set_group_subtotal.
    set_generic( names   = VALUE #(
                   ( zif_gg_salv_c_function=>subtotals )
                   ( zif_gg_salv_c_function=>outline ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>group ).
  ENDMETHOD.

  METHOD set_group_view.
    set_generic( names   = VALUE #(
                   ( zif_gg_salv_c_function=>view_grid )
                   ( zif_gg_salv_c_function=>view_excel )
                   ( zif_gg_salv_c_function=>view_lotus )
                   ( zif_gg_salv_c_function=>view_crystal )
                   ( zif_gg_salv_c_function=>print_preview ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>group ).
  ENDMETHOD.

  METHOD set_group_export.
    set_generic( names   = VALUE #(
                   ( zif_gg_salv_c_function=>export_spreadsheet )
                   ( zif_gg_salv_c_function=>export_wordprocessor )
                   ( zif_gg_salv_c_function=>export_localfile )
                   ( zif_gg_salv_c_function=>export_send )
                   ( zif_gg_salv_c_function=>export_mail )
                   ( zif_gg_salv_c_function=>export_folder )
                   ( zif_gg_salv_c_function=>export_html )
                   ( zif_gg_salv_c_function=>export_xml ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>group ).
  ENDMETHOD.

  METHOD set_group_layout.
    set_generic( names   = VALUE #(
                   ( zif_gg_salv_c_function=>layout_change )
                   ( zif_gg_salv_c_function=>layout_load )
                   ( zif_gg_salv_c_function=>layout_save )
                   ( zif_gg_salv_c_function=>layout_maintain ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>group ).
  ENDMETHOD.

  METHOD set_abc_analysis.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>abc_analysis ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_aggregation_average.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>agg_average ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_aggregation_count.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>agg_count ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_aggregation_maximum.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>agg_max ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_aggregation_minimum.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>agg_min ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_aggregation_total.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>agg_totals ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_detail.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>detail ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_export_folder.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>export_folder ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_export_html.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>export_html ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_export_localfile.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>export_localfile ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_export_mail.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>export_mail ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_export_send.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>export_send ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_export_spreadsheet.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>export_spreadsheet ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_export_wordprocessor.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>export_wordprocessor ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_export_xml.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>export_xml ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_filter.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>filter ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_filter_delete.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>filter_delete ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_find.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>find ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_find_more.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>find_more ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_graphics.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>graphics ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_layout_change.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>layout_change ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_layout_load.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>layout_load ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_layout_maintain.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>layout_maintain ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_layout_save.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>layout_save ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_print.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>print ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_print_preview.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>print_preview ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_sort_asc.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>sort_asc ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_sort_desc.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>sort_desc ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_subtotals.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>subtotals ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_subtotals_outline.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>outline ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_view_crystal.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>view_crystal ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_view_excel.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>view_excel ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_view_grid.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>view_grid ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD set_view_lotus.
    set_generic( names   = VALUE #( ( zif_gg_salv_c_function=>view_lotus ) )
                 value   = value
                 flavour = zif_gg_salv_c_flavour=>single ).
  ENDMETHOD.

  METHOD generic_functions.
    result = VALUE #(
      ( zif_gg_salv_c_function=>detail )
      ( zif_gg_salv_c_function=>sort_asc )
      ( zif_gg_salv_c_function=>sort_desc )
      ( zif_gg_salv_c_function=>find )
      ( zif_gg_salv_c_function=>find_more )
      ( zif_gg_salv_c_function=>filter )
      ( zif_gg_salv_c_function=>filter_delete )
      ( zif_gg_salv_c_function=>agg_totals )
      ( zif_gg_salv_c_function=>agg_average )
      ( zif_gg_salv_c_function=>agg_min )
      ( zif_gg_salv_c_function=>agg_max )
      ( zif_gg_salv_c_function=>agg_count )
      ( zif_gg_salv_c_function=>subtotals )
      ( zif_gg_salv_c_function=>outline )
      ( zif_gg_salv_c_function=>print )
      ( zif_gg_salv_c_function=>view_grid )
      ( zif_gg_salv_c_function=>view_excel )
      ( zif_gg_salv_c_function=>view_lotus )
      ( zif_gg_salv_c_function=>view_crystal )
      ( zif_gg_salv_c_function=>print_preview )
      ( zif_gg_salv_c_function=>export_spreadsheet )
      ( zif_gg_salv_c_function=>export_wordprocessor )
      ( zif_gg_salv_c_function=>export_localfile )
      ( zif_gg_salv_c_function=>export_send )
      ( zif_gg_salv_c_function=>export_mail )
      ( zif_gg_salv_c_function=>export_folder )
      ( zif_gg_salv_c_function=>export_html )
      ( zif_gg_salv_c_function=>export_xml )
      ( zif_gg_salv_c_function=>layout_change )
      ( zif_gg_salv_c_function=>layout_load )
      ( zif_gg_salv_c_function=>layout_save )
      ( zif_gg_salv_c_function=>layout_maintain )
      ( zif_gg_salv_c_function=>graphics )
      ( zif_gg_salv_c_function=>abc_analysis )
      ( zif_gg_salv_c_function=>info ) ).
  ENDMETHOD.

ENDCLASS.
