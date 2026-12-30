INTERFACE zif_gg_salv_c_function_tree PUBLIC.

  CONSTANTS expand TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_expand.
  CONSTANTS collapse TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_collapse.
  CONSTANTS find TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_find.
  CONSTANTS agg_average TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_calculate_avg.
  CONSTANTS agg_totals TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_calculate_sum.
  CONSTANTS agg_max TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_calculate_max.
  CONSTANTS agg_min TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_calculate_min.
  CONSTANTS print_view TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_print_back.
  CONSTANTS print_all TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_print_back_all.
  CONSTANTS print_view_preview TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_print_prev.
  CONSTANTS print_all_preview TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_print_prev_all.
  CONSTANTS layout_change TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_current_variant.
  CONSTANTS layout_load TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_load_variant.
  CONSTANTS layout_save TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_save_variant.
  CONSTANTS layout_maintain TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_maintain_variant.
  CONSTANTS agg TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_calculate.
  CONSTANTS optimize TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_col_optimize.
  CONSTANTS invisible TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_col_invisible.
  CONSTANTS help TYPE zgg_salv_de_function VALUE zcl_gg_alv_tree_base=>mc_fc_help.

ENDINTERFACE.
