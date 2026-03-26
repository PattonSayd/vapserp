// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i145;
import 'package:collection/collection.dart' as _i168;
import 'package:flutter/material.dart' as _i146;
import 'package:vaps_erp/features/appearance/presentation/appearance_screen.dart'
    as _i1;
import 'package:vaps_erp/features/auth/presentation/screens/email_entry_screen.dart'
    as _i31;
import 'package:vaps_erp/features/auth/presentation/screens/parameters_screen.dart'
    as _i61;
import 'package:vaps_erp/features/auth/presentation/screens/set_new_password_screen.dart'
    as _i125;
import 'package:vaps_erp/features/auth/presentation/screens/sign_in_screen.dart'
    as _i127;
import 'package:vaps_erp/features/auth/presentation/screens/sign_up_screen.dart'
    as _i128;
import 'package:vaps_erp/features/auth/presentation/screens/verify_email_code_screen.dart'
    as _i138;
import 'package:vaps_erp/features/barcodes/presentation/barcode_definition_screen.dart'
    as _i2;
import 'package:vaps_erp/features/barcodes/presentation/barcode_scanner_screen.dart'
    as _i3;
import 'package:vaps_erp/features/colors/presentation/color_groups/color_groups_def_expl.dart'
    as _i8;
import 'package:vaps_erp/features/colors/presentation/color_groups/color_groups_definition.dart'
    as _i9;
import 'package:vaps_erp/features/colors/presentation/colors/color_definitions_screen.dart'
    as _i7;
import 'package:vaps_erp/features/dashboard/presentation/dashboard_screen.dart'
    as _i30;
import 'package:vaps_erp/features/definition_cards/brands/brand_cards_screen.dart'
    as _i4;
import 'package:vaps_erp/features/definition_cards/categories/category_cards_screen.dart'
    as _i6;
import 'package:vaps_erp/features/definition_cards/main_groups/main_group_cards_screen.dart'
    as _i56;
import 'package:vaps_erp/features/definition_cards/manufactures/manufacturer_cards_screen.dart'
    as _i58;
import 'package:vaps_erp/features/definition_cards/presentation/categories/categories_definition_screen.dart'
    as _i5;
import 'package:vaps_erp/features/definition_cards/presentation/manufacturers/manufacturers_definition_screen.dart'
    as _i59;
import 'package:vaps_erp/features/definition_cards/presentation/sizes/size_groups_definition_screen.dart'
    as _i129;
import 'package:vaps_erp/features/definition_cards/shelves/shelf_cards_screen.dart'
    as _i126;
import 'package:vaps_erp/features/definition_cards/subgroups/subgroup_cards_screen.dart'
    as _i130;
import 'package:vaps_erp/features/documents/responsibility_center/resp_center_screen.dart'
    as _i102;
import 'package:vaps_erp/features/main/main_tabs_screen.dart' as _i57;
import 'package:vaps_erp/features/modules/domain/module.dart' as _i193;
import 'package:vaps_erp/features/modules/presentation/modules_screen.dart'
    as _i60;
import 'package:vaps_erp/features/modules/presentation/submodules_screen.dart'
    as _i131;
import 'package:vaps_erp/features/prices/presentation/price_type_definitions_screen.dart'
    as _i62;
import 'package:vaps_erp/features/product_definitions/domain/product_barcode_data.dart'
    as _i166;
import 'package:vaps_erp/features/product_definitions/domain/product_currency_data.dart'
    as _i171;
import 'package:vaps_erp/features/product_definitions/domain/product_groups_data.dart'
    as _i169;
import 'package:vaps_erp/features/product_definitions/domain/product_parameters_data.dart'
    as _i170;
import 'package:vaps_erp/features/product_definitions/domain/product_unit_data.dart'
    as _i167;
import 'package:vaps_erp/features/product_definitions/domain/product_warehouse_data.dart'
    as _i174;
import 'package:vaps_erp/features/product_definitions/presentation/product_barcodes_def_screen.dart'
    as _i63;
import 'package:vaps_erp/features/product_definitions/presentation/product_definition_screen.dart'
    as _i64;
import 'package:vaps_erp/features/product_definitions/presentation/product_groups_def_screen.dart'
    as _i65;
import 'package:vaps_erp/features/product_definitions/presentation/product_parameters_def_screen.dart'
    as _i66;
import 'package:vaps_erp/features/product_definitions/presentation/product_prices_def_screen.dart'
    as _i67;
import 'package:vaps_erp/features/product_definitions/presentation/product_units_def_screen.dart'
    as _i73;
import 'package:vaps_erp/features/product_definitions/presentation/product_warehouses_def_screen.dart'
    as _i74;
import 'package:vaps_erp/features/products/presentation/products_screen.dart'
    as _i75;
import 'package:vaps_erp/features/profile/profile_screen.dart' as _i76;
import 'package:vaps_erp/features/purchasing_management/documents/given_order/domain/given_order_vm.dart'
    as _i158;
import 'package:vaps_erp/features/purchasing_management/documents/given_order/presentation/given_order_catalog_screen.dart'
    as _i36;
import 'package:vaps_erp/features/purchasing_management/documents/given_order/presentation/given_order_document_details_screen.dart'
    as _i37;
import 'package:vaps_erp/features/purchasing_management/documents/given_order/presentation/given_order_documents_screen.dart'
    as _i38;
import 'package:vaps_erp/features/purchasing_management/documents/given_order/presentation/given_order_form_screen.dart'
    as _i39;
import 'package:vaps_erp/features/purchasing_management/documents/given_order/presentation/given_order_main_screen.dart'
    as _i40;
import 'package:vaps_erp/features/purchasing_management/documents/given_order/presentation/provider/given_order_form_controller.dart'
    as _i159;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_offer/domain/purchase_offer_vm.dart'
    as _i175;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_offer/presentation/provider/purchase_offer_form_controller.dart'
    as _i176;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_offer/presentation/purchase_offer_catalog_screen.dart'
    as _i77;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_offer/presentation/purchase_offer_document_details_screen.dart'
    as _i78;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_offer/presentation/purchase_offer_documents_screen.dart'
    as _i79;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_offer/presentation/purchase_offer_form_screen.dart'
    as _i80;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_offer/presentation/purchase_offer_main_screen.dart'
    as _i81;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/domain/purchase_request_vm.dart'
    as _i177;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/expense_base_form_screen.dart'
    as _i32;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/fixed_asset_base_form_screen.dart'
    as _i34;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/provider/expense_base_form_controller.dart'
    as _i154;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/provider/fixed_asset_base_form_controller.dart'
    as _i156;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/provider/purchase_request_form_controller.dart'
    as _i178;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/provider/service_base_form_controller.dart'
    as _i191;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/purchase_request_catalog_screen.dart'
    as _i82;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/purchase_request_document_details_screen.dart'
    as _i83;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/purchase_request_documents_screen.dart'
    as _i84;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/purchase_request_form_screen.dart'
    as _i85;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/purchase_request_main_screen.dart'
    as _i86;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_request/presentation/service_base_form_screen.dart'
    as _i123;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_return_waybill/presentation/provider/purchase_return_waybill_form_controller.dart'
    as _i180;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_return_waybill/presentation/purchase_return_waybill_catalog_screen.dart'
    as _i87;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_return_waybill/presentation/purchase_return_waybill_document_details_screen.dart'
    as _i88;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_return_waybill/presentation/purchase_return_waybill_documents_screen.dart'
    as _i89;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_return_waybill/presentation/purchase_return_waybill_form_screen.dart'
    as _i90;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_return_waybill/presentation/purchase_return_waybill_main_screen.dart'
    as _i91;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_waybill/domain/purchase_waybill_vm.dart'
    as _i181;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_waybill/presentation/provider/purchase_waybill_form_controller.dart'
    as _i182;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_waybill/presentation/purchase_waybill_catalog_screen.dart'
    as _i92;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_waybill/presentation/purchase_waybill_document_details_screen.dart'
    as _i93;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_waybill/presentation/purchase_waybill_documents_screen.dart'
    as _i94;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_waybill/presentation/purchase_waybill_form_screen.dart'
    as _i95;
import 'package:vaps_erp/features/purchasing_management/documents/purchase_waybill/presentation/purchase_waybill_main_screen.dart'
    as _i96;
import 'package:vaps_erp/features/sale_management/documents/received_order/domain/received_order_vm.dart'
    as _i183;
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/expense_form_screen.dart'
    as _i33;
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/fixed_asset_form_screen.dart'
    as _i35;
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/provider/expense_form_controller.dart'
    as _i155;
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/provider/fixed_asset_form_controller.dart'
    as _i157;
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/provider/received_order_form_controller.dart'
    as _i184;
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/provider/service_form_controller.dart'
    as _i192;
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/received_order_catalog_screen.dart'
    as _i97;
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/received_order_document_details_screen.dart'
    as _i98;
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/received_order_documents_screen.dart'
    as _i99;
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/received_order_form_screen.dart'
    as _i100;
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/received_order_main_screen.dart'
    as _i101;
import 'package:vaps_erp/features/sale_management/documents/received_order/presentation/service_form_screen.dart'
    as _i124;
import 'package:vaps_erp/features/sale_management/documents/sale_invoice/domain/sele_invoice_vm.dart'
    as _i185;
import 'package:vaps_erp/features/sale_management/documents/sale_invoice/presentation/provider/sale_invoice_form_controller.dart'
    as _i186;
import 'package:vaps_erp/features/sale_management/documents/sale_invoice/presentation/sale_invoice_catalog_screen.dart'
    as _i103;
import 'package:vaps_erp/features/sale_management/documents/sale_invoice/presentation/sale_invoice_document_details_screen.dart'
    as _i104;
import 'package:vaps_erp/features/sale_management/documents/sale_invoice/presentation/sale_invoice_documents_screen.dart'
    as _i105;
import 'package:vaps_erp/features/sale_management/documents/sale_invoice/presentation/sale_invoice_form_screen.dart'
    as _i106;
import 'package:vaps_erp/features/sale_management/documents/sale_invoice/presentation/sale_invoice_main_screen.dart'
    as _i107;
import 'package:vaps_erp/features/sale_management/documents/sale_offer/domain/sale_offer_vm.dart'
    as _i187;
import 'package:vaps_erp/features/sale_management/documents/sale_offer/presentation/provider/sale_offer_form_controller.dart'
    as _i188;
import 'package:vaps_erp/features/sale_management/documents/sale_offer/presentation/sale_offer_catalog_screen.dart'
    as _i108;
import 'package:vaps_erp/features/sale_management/documents/sale_offer/presentation/sale_offer_document_details_screen.dart'
    as _i109;
import 'package:vaps_erp/features/sale_management/documents/sale_offer/presentation/sale_offer_documents_screen.dart'
    as _i110;
import 'package:vaps_erp/features/sale_management/documents/sale_offer/presentation/sale_offer_form_screen.dart'
    as _i111;
import 'package:vaps_erp/features/sale_management/documents/sale_offer/presentation/sale_offer_main_screen.dart'
    as _i112;
import 'package:vaps_erp/features/sale_management/documents/sale_return_waybill/presentation/provider/sale_return_waybill_form_controller.dart'
    as _i189;
import 'package:vaps_erp/features/sale_management/documents/sale_return_waybill/presentation/sale_return_waybill_catalog_screen.dart'
    as _i113;
import 'package:vaps_erp/features/sale_management/documents/sale_return_waybill/presentation/sale_return_waybill_document_details_screen.dart'
    as _i114;
import 'package:vaps_erp/features/sale_management/documents/sale_return_waybill/presentation/sale_return_waybill_documents_screen.dart'
    as _i115;
import 'package:vaps_erp/features/sale_management/documents/sale_return_waybill/presentation/sale_return_waybill_form_screen.dart'
    as _i116;
import 'package:vaps_erp/features/sale_management/documents/sale_return_waybill/presentation/sale_return_waybill_main_screen.dart'
    as _i117;
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/domain/sale_waybill_vm.dart'
    as _i179;
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/provider/sale_waybill_form_controller.dart'
    as _i190;
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_catalog_screen.dart'
    as _i118;
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_document_details_screen.dart'
    as _i119;
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_documents_screen.dart'
    as _i120;
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_form_screen.dart'
    as _i121;
import 'package:vaps_erp/features/sale_management/documents/sale_waybill/presentation/sale_waybill_main_screen.dart'
    as _i122;
import 'package:vaps_erp/features/stock_management/documents/consumable_exti_warehouse/presentation/consumable_exit_warehouse_catalog_screen.dart'
    as _i10;
import 'package:vaps_erp/features/stock_management/documents/consumable_exti_warehouse/presentation/consumable_exit_warehouse_document_details_screen.dart'
    as _i11;
import 'package:vaps_erp/features/stock_management/documents/consumable_exti_warehouse/presentation/consumable_exit_warehouse_documents_screen.dart'
    as _i12;
import 'package:vaps_erp/features/stock_management/documents/consumable_exti_warehouse/presentation/consumable_exit_warehouse_form_screen.dart'
    as _i13;
import 'package:vaps_erp/features/stock_management/documents/consumable_exti_warehouse/presentation/consumable_exit_warehouse_main_screen.dart'
    as _i14;
import 'package:vaps_erp/features/stock_management/documents/consumable_exti_warehouse/presentation/provider/consumable_exit_warehouse_form_controller.dart'
    as _i148;
import 'package:vaps_erp/features/stock_management/documents/count_entry_warehouse/domain/count_entry_warehouse_vm.dart'
    as _i149;
import 'package:vaps_erp/features/stock_management/documents/count_entry_warehouse/presentation/count_entry_warehouse_catalog_screen.dart'
    as _i15;
import 'package:vaps_erp/features/stock_management/documents/count_entry_warehouse/presentation/count_entry_warehouse_document_details_screen.dart'
    as _i16;
import 'package:vaps_erp/features/stock_management/documents/count_entry_warehouse/presentation/count_entry_warehouse_documents_screen.dart'
    as _i17;
import 'package:vaps_erp/features/stock_management/documents/count_entry_warehouse/presentation/count_entry_warehouse_form_screen.dart'
    as _i18;
import 'package:vaps_erp/features/stock_management/documents/count_entry_warehouse/presentation/count_entry_warehouse_main_screen.dart'
    as _i19;
import 'package:vaps_erp/features/stock_management/documents/count_entry_warehouse/presentation/provider/count_entry_warehouse_form_controller.dart'
    as _i150;
import 'package:vaps_erp/features/stock_management/documents/count_exit_warehouse/domain/count_exit_warehouse_vm.dart'
    as _i147;
import 'package:vaps_erp/features/stock_management/documents/count_exit_warehouse/presentation/count_exit_warehouse_catalog_screen.dart'
    as _i20;
import 'package:vaps_erp/features/stock_management/documents/count_exit_warehouse/presentation/count_exit_warehouse_document_details_screen.dart'
    as _i21;
import 'package:vaps_erp/features/stock_management/documents/count_exit_warehouse/presentation/count_exit_warehouse_documents_screen.dart'
    as _i22;
import 'package:vaps_erp/features/stock_management/documents/count_exit_warehouse/presentation/count_exit_warehouse_form_screen.dart'
    as _i23;
import 'package:vaps_erp/features/stock_management/documents/count_exit_warehouse/presentation/count_exit_warehouse_main_screen.dart'
    as _i24;
import 'package:vaps_erp/features/stock_management/documents/count_exit_warehouse/presentation/provider/count_exit_warehouse_form_controller.dart'
    as _i151;
import 'package:vaps_erp/features/stock_management/documents/counting_results_slip/presentation/counting_results_slip_catalog_screen.dart'
    as _i25;
import 'package:vaps_erp/features/stock_management/documents/counting_results_slip/presentation/counting_results_slip_document_details_screen.dart'
    as _i26;
import 'package:vaps_erp/features/stock_management/documents/counting_results_slip/presentation/counting_results_slip_documents_screen.dart'
    as _i27;
import 'package:vaps_erp/features/stock_management/documents/counting_results_slip/presentation/counting_results_slip_form_screen.dart'
    as _i28;
import 'package:vaps_erp/features/stock_management/documents/counting_results_slip/presentation/counting_results_slip_main_screen.dart'
    as _i29;
import 'package:vaps_erp/features/stock_management/documents/counting_results_slip/presentation/provider/counting_results_slip_form_controller.dart'
    as _i153;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_order/domain/inter_warehouse_order_vm.dart'
    as _i160;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_order/presentation/inter_warehouse_order_catalog_screen.dart'
    as _i41;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_order/presentation/inter_warehouse_order_document_details_screen.dart'
    as _i42;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_order/presentation/inter_warehouse_order_documents_screen.dart'
    as _i43;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_order/presentation/inter_warehouse_order_form_screen.dart'
    as _i44;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_order/presentation/inter_warehouse_order_main_screen.dart'
    as _i45;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_order/presentation/provider/inter_warehouse_order_form_controller.dart'
    as _i161;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_shipping/domain/inter_warehouse_shipping_vm.dart'
    as _i162;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_shipping/presentation/inter_warehouse_shipping_catalog_screen.dart'
    as _i46;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_shipping/presentation/inter_warehouse_shipping_document_details_screen.dart'
    as _i47;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_shipping/presentation/inter_warehouse_shipping_documents_screen.dart'
    as _i48;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_shipping/presentation/inter_warehouse_shipping_form_screen.dart'
    as _i49;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_shipping/presentation/inter_warehouse_shipping_main_screen.dart'
    as _i50;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_shipping/presentation/provider/inter_warehouse_shipping_form_controller.dart'
    as _i163;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_transfer/domain/inter_warehouse_transfer_vm.dart'
    as _i164;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_transfer/presentation/inter_warehouse_transfer_catalog_screen.dart'
    as _i51;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_transfer/presentation/inter_warehouse_transfer_document_details_screen.dart'
    as _i52;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_transfer/presentation/inter_warehouse_transfer_documents_screen.dart'
    as _i53;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_transfer/presentation/inter_warehouse_transfer_form_screen.dart'
    as _i54;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_transfer/presentation/inter_warehouse_transfer_main_screen.dart'
    as _i55;
import 'package:vaps_erp/features/stock_management/documents/inter_warehouse_transfer/presentation/provider/inter_warehouse_transfer_form_controller.dart'
    as _i165;
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/domain/product_transfer_slip_vm.dart'
    as _i172;
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/presentation/product_transfer_slip_catalog_screen.dart'
    as _i68;
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/presentation/product_transfer_slip_document_details_screen.dart'
    as _i69;
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/presentation/product_transfer_slip_documents_screen.dart'
    as _i70;
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/presentation/product_transfer_slip_form_screen.dart'
    as _i71;
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/presentation/product_transfer_slip_main_screen.dart'
    as _i72;
import 'package:vaps_erp/features/stock_management/documents/product_transfer_slip/presentation/provider/product_transfer_slip_form_controller.dart'
    as _i173;
import 'package:vaps_erp/features/stock_management/documents/transfer_exit_warehouse/domain/transfer_exit_warehouse_vm.dart'
    as _i194;
import 'package:vaps_erp/features/stock_management/documents/transfer_exit_warehouse/presentation/provider/transfer_exit_warehouse_form_controller.dart'
    as _i195;
import 'package:vaps_erp/features/stock_management/documents/transfer_exit_warehouse/presentation/transfer_exit_warehouse_catalog_screen.dart'
    as _i132;
import 'package:vaps_erp/features/stock_management/documents/transfer_exit_warehouse/presentation/transfer_exit_warehouse_document_details_screen.dart'
    as _i133;
import 'package:vaps_erp/features/stock_management/documents/transfer_exit_warehouse/presentation/transfer_exit_warehouse_documents_screen.dart'
    as _i134;
import 'package:vaps_erp/features/stock_management/documents/transfer_exit_warehouse/presentation/transfer_exit_warehouse_form_screen.dart'
    as _i135;
import 'package:vaps_erp/features/stock_management/documents/transfer_exit_warehouse/presentation/transfer_exit_warehouse_main_screen.dart'
    as _i136;
import 'package:vaps_erp/features/stock_management/documents/warehouse_entry/domain/warehouse_entry_vm.dart'
    as _i152;
import 'package:vaps_erp/features/stock_management/documents/warehouse_entry/presentation/provider/warehouse_entry_form_controller.dart'
    as _i196;
import 'package:vaps_erp/features/stock_management/documents/warehouse_entry/presentation/warehouse_enrty_catalog_screen.dart'
    as _i140;
import 'package:vaps_erp/features/stock_management/documents/warehouse_entry/presentation/warehouse_enrty_document_details_screen.dart'
    as _i141;
import 'package:vaps_erp/features/stock_management/documents/warehouse_entry/presentation/warehouse_enrty_documents_screen.dart'
    as _i142;
import 'package:vaps_erp/features/stock_management/documents/warehouse_entry/presentation/warehouse_enrty_form_screen.dart'
    as _i143;
import 'package:vaps_erp/features/stock_management/documents/warehouse_entry/presentation/warehouse_enrty_main_screen.dart'
    as _i144;
import 'package:vaps_erp/features/units/presentation/units_definition_screen.dart'
    as _i137;
import 'package:vaps_erp/features/warehouses/presentation/warehouse_definitions_screen.dart'
    as _i139;

/// generated route for
/// [_i1.AppearanceScreen]
class AppearanceRoute extends _i145.PageRouteInfo<void> {
  const AppearanceRoute({List<_i145.PageRouteInfo>? children})
    : super(AppearanceRoute.name, initialChildren: children);

  static const String name = 'AppearanceRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i1.AppearanceScreen();
    },
  );
}

/// generated route for
/// [_i2.BarcodeDefinitionScreen]
class BarcodeDefinitionRoute extends _i145.PageRouteInfo<void> {
  const BarcodeDefinitionRoute({List<_i145.PageRouteInfo>? children})
    : super(BarcodeDefinitionRoute.name, initialChildren: children);

  static const String name = 'BarcodeDefinitionRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i2.BarcodeDefinitionScreen();
    },
  );
}

/// generated route for
/// [_i3.BarcodeScannerScreen]
class BarcodeScannerRoute extends _i145.PageRouteInfo<void> {
  const BarcodeScannerRoute({List<_i145.PageRouteInfo>? children})
    : super(BarcodeScannerRoute.name, initialChildren: children);

  static const String name = 'BarcodeScannerRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i3.BarcodeScannerScreen();
    },
  );
}

/// generated route for
/// [_i4.BrandCardsScreen]
class BrandCardsRoute extends _i145.PageRouteInfo<BrandCardsRouteArgs> {
  BrandCardsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         BrandCardsRoute.name,
         args: BrandCardsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'BrandCardsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BrandCardsRouteArgs>();
      return _i4.BrandCardsScreen(args.title, key: args.key);
    },
  );
}

class BrandCardsRouteArgs {
  const BrandCardsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'BrandCardsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BrandCardsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i5.CategoriesDefinitionScreen]
class CategoriesDefinitionRoute extends _i145.PageRouteInfo<void> {
  const CategoriesDefinitionRoute({List<_i145.PageRouteInfo>? children})
    : super(CategoriesDefinitionRoute.name, initialChildren: children);

  static const String name = 'CategoriesDefinitionRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i5.CategoriesDefinitionScreen();
    },
  );
}

/// generated route for
/// [_i6.CategoryCardsScreen]
class CategoryCardsRoute extends _i145.PageRouteInfo<CategoryCardsRouteArgs> {
  CategoryCardsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         CategoryCardsRoute.name,
         args: CategoryCardsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'CategoryCardsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CategoryCardsRouteArgs>();
      return _i6.CategoryCardsScreen(args.title, key: args.key);
    },
  );
}

class CategoryCardsRouteArgs {
  const CategoryCardsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'CategoryCardsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CategoryCardsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i7.ColorDefinitionsScreen]
class ColorDefinitionsRoute extends _i145.PageRouteInfo<void> {
  const ColorDefinitionsRoute({List<_i145.PageRouteInfo>? children})
    : super(ColorDefinitionsRoute.name, initialChildren: children);

  static const String name = 'ColorDefinitionsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i7.ColorDefinitionsScreen();
    },
  );
}

/// generated route for
/// [_i8.ColorGroupsDefExplScreen]
class ColorGroupsDefExplRoute extends _i145.PageRouteInfo<void> {
  const ColorGroupsDefExplRoute({List<_i145.PageRouteInfo>? children})
    : super(ColorGroupsDefExplRoute.name, initialChildren: children);

  static const String name = 'ColorGroupsDefExplRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i8.ColorGroupsDefExplScreen();
    },
  );
}

/// generated route for
/// [_i9.ColorGroupsDefinitionScreen]
class ColorGroupsDefinitionRoute extends _i145.PageRouteInfo<void> {
  const ColorGroupsDefinitionRoute({List<_i145.PageRouteInfo>? children})
    : super(ColorGroupsDefinitionRoute.name, initialChildren: children);

  static const String name = 'ColorGroupsDefinitionRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i9.ColorGroupsDefinitionScreen();
    },
  );
}

/// generated route for
/// [_i10.ConsumableExitWarehouseCatalogScreen]
class ConsumableExitWarehouseCatalogRoute extends _i145.PageRouteInfo<void> {
  const ConsumableExitWarehouseCatalogRoute({
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ConsumableExitWarehouseCatalogRoute.name,
         initialChildren: children,
       );

  static const String name = 'ConsumableExitWarehouseCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i10.ConsumableExitWarehouseCatalogScreen();
    },
  );
}

/// generated route for
/// [_i11.ConsumableExitWarehouseDocumentDetailsScreen]
class ConsumableExitWarehouseDocumentDetailsRoute
    extends
        _i145.PageRouteInfo<ConsumableExitWarehouseDocumentDetailsRouteArgs> {
  ConsumableExitWarehouseDocumentDetailsRoute({
    required _i147.CountExitWarehouseHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ConsumableExitWarehouseDocumentDetailsRoute.name,
         args: ConsumableExitWarehouseDocumentDetailsRouteArgs(
           data: data,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'ConsumableExitWarehouseDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data
          .argsAs<ConsumableExitWarehouseDocumentDetailsRouteArgs>();
      return _i11.ConsumableExitWarehouseDocumentDetailsScreen(
        args.data,
        key: args.key,
      );
    },
  );
}

class ConsumableExitWarehouseDocumentDetailsRouteArgs {
  const ConsumableExitWarehouseDocumentDetailsRouteArgs({
    required this.data,
    this.key,
  });

  final _i147.CountExitWarehouseHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'ConsumableExitWarehouseDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ConsumableExitWarehouseDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i12.ConsumableExitWarehouseDocumentsScreen]
class ConsumableExitWarehouseDocumentsRoute
    extends _i145.PageRouteInfo<ConsumableExitWarehouseDocumentsRouteArgs> {
  ConsumableExitWarehouseDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ConsumableExitWarehouseDocumentsRoute.name,
         args: ConsumableExitWarehouseDocumentsRouteArgs(
           title: title,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'ConsumableExitWarehouseDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ConsumableExitWarehouseDocumentsRouteArgs>();
      return _i12.ConsumableExitWarehouseDocumentsScreen(
        args.title,
        key: args.key,
      );
    },
  );
}

class ConsumableExitWarehouseDocumentsRouteArgs {
  const ConsumableExitWarehouseDocumentsRouteArgs({
    required this.title,
    this.key,
  });

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'ConsumableExitWarehouseDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ConsumableExitWarehouseDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i13.ConsumableExitWarehouseFormScreen]
class ConsumableExitWarehouseFormRoute
    extends _i145.PageRouteInfo<ConsumableExitWarehouseFormRouteArgs> {
  ConsumableExitWarehouseFormRoute({
    _i146.Key? key,
    required _i148.ConsumableExitWarehouseFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ConsumableExitWarehouseFormRoute.name,
         args: ConsumableExitWarehouseFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'ConsumableExitWarehouseFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ConsumableExitWarehouseFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i13.ConsumableExitWarehouseFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class ConsumableExitWarehouseFormRouteArgs {
  const ConsumableExitWarehouseFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i148.ConsumableExitWarehouseFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'ConsumableExitWarehouseFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ConsumableExitWarehouseFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i14.ConsumableExitWarehouseMainScreen]
class ConsumableExitWarehouseMainRoute extends _i145.PageRouteInfo<void> {
  const ConsumableExitWarehouseMainRoute({List<_i145.PageRouteInfo>? children})
    : super(ConsumableExitWarehouseMainRoute.name, initialChildren: children);

  static const String name = 'ConsumableExitWarehouseMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i14.ConsumableExitWarehouseMainScreen();
    },
  );
}

/// generated route for
/// [_i15.CountEntryWarehouseCatalogScreen]
class CountEntryWarehouseCatalogRoute extends _i145.PageRouteInfo<void> {
  const CountEntryWarehouseCatalogRoute({List<_i145.PageRouteInfo>? children})
    : super(CountEntryWarehouseCatalogRoute.name, initialChildren: children);

  static const String name = 'CountEntryWarehouseCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i15.CountEntryWarehouseCatalogScreen();
    },
  );
}

/// generated route for
/// [_i16.CountEntryWarehouseDocumentDetailsScreen]
class CountEntryWarehouseDocumentDetailsRoute
    extends _i145.PageRouteInfo<CountEntryWarehouseDocumentDetailsRouteArgs> {
  CountEntryWarehouseDocumentDetailsRoute({
    required _i149.CountEntryWarehouseHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         CountEntryWarehouseDocumentDetailsRoute.name,
         args: CountEntryWarehouseDocumentDetailsRouteArgs(
           data: data,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'CountEntryWarehouseDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CountEntryWarehouseDocumentDetailsRouteArgs>();
      return _i16.CountEntryWarehouseDocumentDetailsScreen(
        args.data,
        key: args.key,
      );
    },
  );
}

class CountEntryWarehouseDocumentDetailsRouteArgs {
  const CountEntryWarehouseDocumentDetailsRouteArgs({
    required this.data,
    this.key,
  });

  final _i149.CountEntryWarehouseHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'CountEntryWarehouseDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CountEntryWarehouseDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i17.CountEntryWarehouseDocumentsScreen]
class CountEntryWarehouseDocumentsRoute
    extends _i145.PageRouteInfo<CountEntryWarehouseDocumentsRouteArgs> {
  CountEntryWarehouseDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         CountEntryWarehouseDocumentsRoute.name,
         args: CountEntryWarehouseDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'CountEntryWarehouseDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CountEntryWarehouseDocumentsRouteArgs>();
      return _i17.CountEntryWarehouseDocumentsScreen(args.title, key: args.key);
    },
  );
}

class CountEntryWarehouseDocumentsRouteArgs {
  const CountEntryWarehouseDocumentsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'CountEntryWarehouseDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CountEntryWarehouseDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i18.CountEntryWarehouseFormScreen]
class CountEntryWarehouseFormRoute
    extends _i145.PageRouteInfo<CountEntryWarehouseFormRouteArgs> {
  CountEntryWarehouseFormRoute({
    _i146.Key? key,
    required _i150.CountEntryWarehouseFormState state,
    bool qtyReadOnly = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         CountEntryWarehouseFormRoute.name,
         args: CountEntryWarehouseFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
         ),
         initialChildren: children,
       );

  static const String name = 'CountEntryWarehouseFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CountEntryWarehouseFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i18.CountEntryWarehouseFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
        ),
      );
    },
  );
}

class CountEntryWarehouseFormRouteArgs {
  const CountEntryWarehouseFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
  });

  final _i146.Key? key;

  final _i150.CountEntryWarehouseFormState state;

  final bool qtyReadOnly;

  @override
  String toString() {
    return 'CountEntryWarehouseFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CountEntryWarehouseFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly;
  }

  @override
  int get hashCode => key.hashCode ^ state.hashCode ^ qtyReadOnly.hashCode;
}

/// generated route for
/// [_i19.CountEntryWarehouseMainScreen]
class CountEntryWarehouseMainRoute extends _i145.PageRouteInfo<void> {
  const CountEntryWarehouseMainRoute({List<_i145.PageRouteInfo>? children})
    : super(CountEntryWarehouseMainRoute.name, initialChildren: children);

  static const String name = 'CountEntryWarehouseMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i19.CountEntryWarehouseMainScreen();
    },
  );
}

/// generated route for
/// [_i20.CountExitWarehouseCatalogScreen]
class CountExitWarehouseCatalogRoute extends _i145.PageRouteInfo<void> {
  const CountExitWarehouseCatalogRoute({List<_i145.PageRouteInfo>? children})
    : super(CountExitWarehouseCatalogRoute.name, initialChildren: children);

  static const String name = 'CountExitWarehouseCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i20.CountExitWarehouseCatalogScreen();
    },
  );
}

/// generated route for
/// [_i21.CountExitWarehouseDocumentDetailsScreen]
class CountExitWarehouseDocumentDetailsRoute
    extends _i145.PageRouteInfo<CountExitWarehouseDocumentDetailsRouteArgs> {
  CountExitWarehouseDocumentDetailsRoute({
    required _i147.CountExitWarehouseHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         CountExitWarehouseDocumentDetailsRoute.name,
         args: CountExitWarehouseDocumentDetailsRouteArgs(data: data, key: key),
         initialChildren: children,
       );

  static const String name = 'CountExitWarehouseDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CountExitWarehouseDocumentDetailsRouteArgs>();
      return _i21.CountExitWarehouseDocumentDetailsScreen(
        args.data,
        key: args.key,
      );
    },
  );
}

class CountExitWarehouseDocumentDetailsRouteArgs {
  const CountExitWarehouseDocumentDetailsRouteArgs({
    required this.data,
    this.key,
  });

  final _i147.CountExitWarehouseHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'CountExitWarehouseDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CountExitWarehouseDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i22.CountExitWarehouseDocumentsScreen]
class CountExitWarehouseDocumentsRoute
    extends _i145.PageRouteInfo<CountExitWarehouseDocumentsRouteArgs> {
  CountExitWarehouseDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         CountExitWarehouseDocumentsRoute.name,
         args: CountExitWarehouseDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'CountExitWarehouseDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CountExitWarehouseDocumentsRouteArgs>();
      return _i22.CountExitWarehouseDocumentsScreen(args.title, key: args.key);
    },
  );
}

class CountExitWarehouseDocumentsRouteArgs {
  const CountExitWarehouseDocumentsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'CountExitWarehouseDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CountExitWarehouseDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i23.CountExitWarehouseFormScreen]
class CountExitWarehouseFormRoute
    extends _i145.PageRouteInfo<CountExitWarehouseFormRouteArgs> {
  CountExitWarehouseFormRoute({
    _i146.Key? key,
    required _i151.CountExitWarehouseFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         CountExitWarehouseFormRoute.name,
         args: CountExitWarehouseFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'CountExitWarehouseFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CountExitWarehouseFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i23.CountExitWarehouseFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class CountExitWarehouseFormRouteArgs {
  const CountExitWarehouseFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i151.CountExitWarehouseFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'CountExitWarehouseFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CountExitWarehouseFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i24.CountExitWarehouseMainScreen]
class CountExitWarehouseMainRoute extends _i145.PageRouteInfo<void> {
  const CountExitWarehouseMainRoute({List<_i145.PageRouteInfo>? children})
    : super(CountExitWarehouseMainRoute.name, initialChildren: children);

  static const String name = 'CountExitWarehouseMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i24.CountExitWarehouseMainScreen();
    },
  );
}

/// generated route for
/// [_i25.CountingResultsSlipCatalogScreen]
class CountingResultsSlipCatalogRoute extends _i145.PageRouteInfo<void> {
  const CountingResultsSlipCatalogRoute({List<_i145.PageRouteInfo>? children})
    : super(CountingResultsSlipCatalogRoute.name, initialChildren: children);

  static const String name = 'CountingResultsSlipCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i25.CountingResultsSlipCatalogScreen();
    },
  );
}

/// generated route for
/// [_i26.CountingResultsSlipDocumentDetailsScreen]
class CountingResultsSlipDocumentDetailsRoute
    extends _i145.PageRouteInfo<CountingResultsSlipDocumentDetailsRouteArgs> {
  CountingResultsSlipDocumentDetailsRoute({
    required _i152.WarehouseEntryHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         CountingResultsSlipDocumentDetailsRoute.name,
         args: CountingResultsSlipDocumentDetailsRouteArgs(
           data: data,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'CountingResultsSlipDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CountingResultsSlipDocumentDetailsRouteArgs>();
      return _i26.CountingResultsSlipDocumentDetailsScreen(
        args.data,
        key: args.key,
      );
    },
  );
}

class CountingResultsSlipDocumentDetailsRouteArgs {
  const CountingResultsSlipDocumentDetailsRouteArgs({
    required this.data,
    this.key,
  });

  final _i152.WarehouseEntryHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'CountingResultsSlipDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CountingResultsSlipDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i27.CountingResultsSlipDocumentsScreen]
class CountingResultsSlipDocumentsRoute
    extends _i145.PageRouteInfo<CountingResultsSlipDocumentsRouteArgs> {
  CountingResultsSlipDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         CountingResultsSlipDocumentsRoute.name,
         args: CountingResultsSlipDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'CountingResultsSlipDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CountingResultsSlipDocumentsRouteArgs>();
      return _i27.CountingResultsSlipDocumentsScreen(args.title, key: args.key);
    },
  );
}

class CountingResultsSlipDocumentsRouteArgs {
  const CountingResultsSlipDocumentsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'CountingResultsSlipDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CountingResultsSlipDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i28.CountingResultsSlipFormScreen]
class CountingResultsSlipFormRoute
    extends _i145.PageRouteInfo<CountingResultsSlipFormRouteArgs> {
  CountingResultsSlipFormRoute({
    _i146.Key? key,
    required _i153.CountingResultsSlipFormState state,
    bool qtyReadOnly = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         CountingResultsSlipFormRoute.name,
         args: CountingResultsSlipFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
         ),
         initialChildren: children,
       );

  static const String name = 'CountingResultsSlipFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CountingResultsSlipFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i28.CountingResultsSlipFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
        ),
      );
    },
  );
}

class CountingResultsSlipFormRouteArgs {
  const CountingResultsSlipFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
  });

  final _i146.Key? key;

  final _i153.CountingResultsSlipFormState state;

  final bool qtyReadOnly;

  @override
  String toString() {
    return 'CountingResultsSlipFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CountingResultsSlipFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly;
  }

  @override
  int get hashCode => key.hashCode ^ state.hashCode ^ qtyReadOnly.hashCode;
}

/// generated route for
/// [_i29.CountingResultsSlipMainScreen]
class CountingResultsSlipMainRoute extends _i145.PageRouteInfo<void> {
  const CountingResultsSlipMainRoute({List<_i145.PageRouteInfo>? children})
    : super(CountingResultsSlipMainRoute.name, initialChildren: children);

  static const String name = 'CountingResultsSlipMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i29.CountingResultsSlipMainScreen();
    },
  );
}

/// generated route for
/// [_i30.DashboardScreen]
class DashboardRoute extends _i145.PageRouteInfo<void> {
  const DashboardRoute({List<_i145.PageRouteInfo>? children})
    : super(DashboardRoute.name, initialChildren: children);

  static const String name = 'DashboardRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i30.DashboardScreen();
    },
  );
}

/// generated route for
/// [_i31.EmailEntryScreen]
class EmailEntryRoute extends _i145.PageRouteInfo<void> {
  const EmailEntryRoute({List<_i145.PageRouteInfo>? children})
    : super(EmailEntryRoute.name, initialChildren: children);

  static const String name = 'EmailEntryRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i31.EmailEntryScreen();
    },
  );
}

/// generated route for
/// [_i32.ExpenseBaseFormScreen]
class ExpenseBaseFormRoute
    extends _i145.PageRouteInfo<ExpenseBaseFormRouteArgs> {
  ExpenseBaseFormRoute({
    _i146.Key? key,
    required _i154.ExpenseBaseFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ExpenseBaseFormRoute.name,
         args: ExpenseBaseFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'ExpenseBaseFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ExpenseBaseFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i32.ExpenseBaseFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class ExpenseBaseFormRouteArgs {
  const ExpenseBaseFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i154.ExpenseBaseFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'ExpenseBaseFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ExpenseBaseFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i33.ExpenseFormScreen]
class ExpenseFormRoute extends _i145.PageRouteInfo<ExpenseFormRouteArgs> {
  ExpenseFormRoute({
    _i146.Key? key,
    required _i155.ExpenseFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ExpenseFormRoute.name,
         args: ExpenseFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'ExpenseFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ExpenseFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i33.ExpenseFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class ExpenseFormRouteArgs {
  const ExpenseFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i155.ExpenseFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'ExpenseFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ExpenseFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i34.FixedAssetBaseFormScreen]
class FixedAssetBaseFormRoute
    extends _i145.PageRouteInfo<FixedAssetBaseFormRouteArgs> {
  FixedAssetBaseFormRoute({
    _i146.Key? key,
    required _i156.FixedAssetBaseFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         FixedAssetBaseFormRoute.name,
         args: FixedAssetBaseFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'FixedAssetBaseFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FixedAssetBaseFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i34.FixedAssetBaseFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class FixedAssetBaseFormRouteArgs {
  const FixedAssetBaseFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i156.FixedAssetBaseFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'FixedAssetBaseFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FixedAssetBaseFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i35.FixedAssetFormScreen]
class FixedAssetFormRoute extends _i145.PageRouteInfo<FixedAssetFormRouteArgs> {
  FixedAssetFormRoute({
    _i146.Key? key,
    required _i157.FixedAssetFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         FixedAssetFormRoute.name,
         args: FixedAssetFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'FixedAssetFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FixedAssetFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i35.FixedAssetFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class FixedAssetFormRouteArgs {
  const FixedAssetFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i157.FixedAssetFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'FixedAssetFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FixedAssetFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i36.GivenOrderCatalogScreen]
class GivenOrderCatalogRoute extends _i145.PageRouteInfo<void> {
  const GivenOrderCatalogRoute({List<_i145.PageRouteInfo>? children})
    : super(GivenOrderCatalogRoute.name, initialChildren: children);

  static const String name = 'GivenOrderCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i36.GivenOrderCatalogScreen();
    },
  );
}

/// generated route for
/// [_i37.GivenOrderDocumentDetailsScreen]
class GivenOrderDocumentDetailsRoute
    extends _i145.PageRouteInfo<GivenOrderDocumentDetailsRouteArgs> {
  GivenOrderDocumentDetailsRoute({
    required _i158.GivenOrderHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         GivenOrderDocumentDetailsRoute.name,
         args: GivenOrderDocumentDetailsRouteArgs(data: data, key: key),
         initialChildren: children,
       );

  static const String name = 'GivenOrderDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GivenOrderDocumentDetailsRouteArgs>();
      return _i37.GivenOrderDocumentDetailsScreen(args.data, key: args.key);
    },
  );
}

class GivenOrderDocumentDetailsRouteArgs {
  const GivenOrderDocumentDetailsRouteArgs({required this.data, this.key});

  final _i158.GivenOrderHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'GivenOrderDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GivenOrderDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i38.GivenOrderDocumentsScreen]
class GivenOrderDocumentsRoute
    extends _i145.PageRouteInfo<GivenOrderDocumentsRouteArgs> {
  GivenOrderDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         GivenOrderDocumentsRoute.name,
         args: GivenOrderDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'GivenOrderDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GivenOrderDocumentsRouteArgs>();
      return _i38.GivenOrderDocumentsScreen(args.title, key: args.key);
    },
  );
}

class GivenOrderDocumentsRouteArgs {
  const GivenOrderDocumentsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'GivenOrderDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GivenOrderDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i39.GivenOrderFormScreen]
class GivenOrderFormRoute extends _i145.PageRouteInfo<GivenOrderFormRouteArgs> {
  GivenOrderFormRoute({
    _i146.Key? key,
    required _i159.GivenOrderFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         GivenOrderFormRoute.name,
         args: GivenOrderFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'GivenOrderFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GivenOrderFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i39.GivenOrderFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class GivenOrderFormRouteArgs {
  const GivenOrderFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i159.GivenOrderFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'GivenOrderFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GivenOrderFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i40.GivenOrderMainScreen]
class GivenOrderMainRoute extends _i145.PageRouteInfo<void> {
  const GivenOrderMainRoute({List<_i145.PageRouteInfo>? children})
    : super(GivenOrderMainRoute.name, initialChildren: children);

  static const String name = 'GivenOrderMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i40.GivenOrderMainScreen();
    },
  );
}

/// generated route for
/// [_i41.InterWarehouseOrderCatalogScreen]
class InterWarehouseOrderCatalogRoute extends _i145.PageRouteInfo<void> {
  const InterWarehouseOrderCatalogRoute({List<_i145.PageRouteInfo>? children})
    : super(InterWarehouseOrderCatalogRoute.name, initialChildren: children);

  static const String name = 'InterWarehouseOrderCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i41.InterWarehouseOrderCatalogScreen();
    },
  );
}

/// generated route for
/// [_i42.InterWarehouseOrderDocumentDetailsScreen]
class InterWarehouseOrderDocumentDetailsRoute
    extends _i145.PageRouteInfo<InterWarehouseOrderDocumentDetailsRouteArgs> {
  InterWarehouseOrderDocumentDetailsRoute({
    required _i160.InterWarehouseOrderHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         InterWarehouseOrderDocumentDetailsRoute.name,
         args: InterWarehouseOrderDocumentDetailsRouteArgs(
           data: data,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'InterWarehouseOrderDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InterWarehouseOrderDocumentDetailsRouteArgs>();
      return _i42.InterWarehouseOrderDocumentDetailsScreen(
        args.data,
        key: args.key,
      );
    },
  );
}

class InterWarehouseOrderDocumentDetailsRouteArgs {
  const InterWarehouseOrderDocumentDetailsRouteArgs({
    required this.data,
    this.key,
  });

  final _i160.InterWarehouseOrderHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'InterWarehouseOrderDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InterWarehouseOrderDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i43.InterWarehouseOrderDocumentsScreen]
class InterWarehouseOrderDocumentsRoute
    extends _i145.PageRouteInfo<InterWarehouseOrderDocumentsRouteArgs> {
  InterWarehouseOrderDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         InterWarehouseOrderDocumentsRoute.name,
         args: InterWarehouseOrderDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'InterWarehouseOrderDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InterWarehouseOrderDocumentsRouteArgs>();
      return _i43.InterWarehouseOrderDocumentsScreen(args.title, key: args.key);
    },
  );
}

class InterWarehouseOrderDocumentsRouteArgs {
  const InterWarehouseOrderDocumentsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'InterWarehouseOrderDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InterWarehouseOrderDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i44.InterWarehouseOrderFormScreen]
class InterWarehouseOrderFormRoute
    extends _i145.PageRouteInfo<InterWarehouseOrderFormRouteArgs> {
  InterWarehouseOrderFormRoute({
    _i146.Key? key,
    required _i161.InterWarehouseOrderFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         InterWarehouseOrderFormRoute.name,
         args: InterWarehouseOrderFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'InterWarehouseOrderFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InterWarehouseOrderFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i44.InterWarehouseOrderFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class InterWarehouseOrderFormRouteArgs {
  const InterWarehouseOrderFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i161.InterWarehouseOrderFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'InterWarehouseOrderFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InterWarehouseOrderFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i45.InterWarehouseOrderMainScreen]
class InterWarehouseOrderMainRoute extends _i145.PageRouteInfo<void> {
  const InterWarehouseOrderMainRoute({List<_i145.PageRouteInfo>? children})
    : super(InterWarehouseOrderMainRoute.name, initialChildren: children);

  static const String name = 'InterWarehouseOrderMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i45.InterWarehouseOrderMainScreen();
    },
  );
}

/// generated route for
/// [_i46.InterWarehouseShippingCatalogScreen]
class InterWarehouseShippingCatalogRoute extends _i145.PageRouteInfo<void> {
  const InterWarehouseShippingCatalogRoute({
    List<_i145.PageRouteInfo>? children,
  }) : super(
         InterWarehouseShippingCatalogRoute.name,
         initialChildren: children,
       );

  static const String name = 'InterWarehouseShippingCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i46.InterWarehouseShippingCatalogScreen();
    },
  );
}

/// generated route for
/// [_i47.InterWarehouseShippingDocumentDetailsScreen]
class InterWarehouseShippingDocumentDetailsRoute
    extends
        _i145.PageRouteInfo<InterWarehouseShippingDocumentDetailsRouteArgs> {
  InterWarehouseShippingDocumentDetailsRoute({
    required _i162.InterWarehouseShippingHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         InterWarehouseShippingDocumentDetailsRoute.name,
         args: InterWarehouseShippingDocumentDetailsRouteArgs(
           data: data,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'InterWarehouseShippingDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data
          .argsAs<InterWarehouseShippingDocumentDetailsRouteArgs>();
      return _i47.InterWarehouseShippingDocumentDetailsScreen(
        args.data,
        key: args.key,
      );
    },
  );
}

class InterWarehouseShippingDocumentDetailsRouteArgs {
  const InterWarehouseShippingDocumentDetailsRouteArgs({
    required this.data,
    this.key,
  });

  final _i162.InterWarehouseShippingHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'InterWarehouseShippingDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InterWarehouseShippingDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i48.InterWarehouseShippingDocumentsScreen]
class InterWarehouseShippingDocumentsRoute
    extends _i145.PageRouteInfo<InterWarehouseShippingDocumentsRouteArgs> {
  InterWarehouseShippingDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         InterWarehouseShippingDocumentsRoute.name,
         args: InterWarehouseShippingDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'InterWarehouseShippingDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InterWarehouseShippingDocumentsRouteArgs>();
      return _i48.InterWarehouseShippingDocumentsScreen(
        args.title,
        key: args.key,
      );
    },
  );
}

class InterWarehouseShippingDocumentsRouteArgs {
  const InterWarehouseShippingDocumentsRouteArgs({
    required this.title,
    this.key,
  });

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'InterWarehouseShippingDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InterWarehouseShippingDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i49.InterWarehouseShippingFormScreen]
class InterWarehouseShippingFormRoute
    extends _i145.PageRouteInfo<InterWarehouseShippingFormRouteArgs> {
  InterWarehouseShippingFormRoute({
    _i146.Key? key,
    required _i163.InterWarehouseShippingFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         InterWarehouseShippingFormRoute.name,
         args: InterWarehouseShippingFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'InterWarehouseShippingFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InterWarehouseShippingFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i49.InterWarehouseShippingFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class InterWarehouseShippingFormRouteArgs {
  const InterWarehouseShippingFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i163.InterWarehouseShippingFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'InterWarehouseShippingFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InterWarehouseShippingFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i50.InterWarehouseShippingMainScreen]
class InterWarehouseShippingMainRoute extends _i145.PageRouteInfo<void> {
  const InterWarehouseShippingMainRoute({List<_i145.PageRouteInfo>? children})
    : super(InterWarehouseShippingMainRoute.name, initialChildren: children);

  static const String name = 'InterWarehouseShippingMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i50.InterWarehouseShippingMainScreen();
    },
  );
}

/// generated route for
/// [_i51.InterWarehouseTransferCatalogScreen]
class InterWarehouseTransferCatalogRoute extends _i145.PageRouteInfo<void> {
  const InterWarehouseTransferCatalogRoute({
    List<_i145.PageRouteInfo>? children,
  }) : super(
         InterWarehouseTransferCatalogRoute.name,
         initialChildren: children,
       );

  static const String name = 'InterWarehouseTransferCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i51.InterWarehouseTransferCatalogScreen();
    },
  );
}

/// generated route for
/// [_i52.InterWarehouseTransferDocumentDetailsScreen]
class InterWarehouseTransferDocumentDetailsRoute
    extends
        _i145.PageRouteInfo<InterWarehouseTransferDocumentDetailsRouteArgs> {
  InterWarehouseTransferDocumentDetailsRoute({
    required _i164.InterWarehouseTransferHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         InterWarehouseTransferDocumentDetailsRoute.name,
         args: InterWarehouseTransferDocumentDetailsRouteArgs(
           data: data,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'InterWarehouseTransferDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data
          .argsAs<InterWarehouseTransferDocumentDetailsRouteArgs>();
      return _i52.InterWarehouseTransferDocumentDetailsScreen(
        args.data,
        key: args.key,
      );
    },
  );
}

class InterWarehouseTransferDocumentDetailsRouteArgs {
  const InterWarehouseTransferDocumentDetailsRouteArgs({
    required this.data,
    this.key,
  });

  final _i164.InterWarehouseTransferHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'InterWarehouseTransferDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InterWarehouseTransferDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i53.InterWarehouseTransferDocumentsScreen]
class InterWarehouseTransferDocumentsRoute
    extends _i145.PageRouteInfo<InterWarehouseTransferDocumentsRouteArgs> {
  InterWarehouseTransferDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         InterWarehouseTransferDocumentsRoute.name,
         args: InterWarehouseTransferDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'InterWarehouseTransferDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InterWarehouseTransferDocumentsRouteArgs>();
      return _i53.InterWarehouseTransferDocumentsScreen(
        args.title,
        key: args.key,
      );
    },
  );
}

class InterWarehouseTransferDocumentsRouteArgs {
  const InterWarehouseTransferDocumentsRouteArgs({
    required this.title,
    this.key,
  });

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'InterWarehouseTransferDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InterWarehouseTransferDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i54.InterWarehouseTransferFormScreen]
class InterWarehouseTransferFormRoute
    extends _i145.PageRouteInfo<InterWarehouseTransferFormRouteArgs> {
  InterWarehouseTransferFormRoute({
    _i146.Key? key,
    required _i165.InterWarehouseTransferFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         InterWarehouseTransferFormRoute.name,
         args: InterWarehouseTransferFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'InterWarehouseTransferFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InterWarehouseTransferFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i54.InterWarehouseTransferFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class InterWarehouseTransferFormRouteArgs {
  const InterWarehouseTransferFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i165.InterWarehouseTransferFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'InterWarehouseTransferFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InterWarehouseTransferFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i55.InterWarehouseTransferMainScreen]
class InterWarehouseTransferMainRoute extends _i145.PageRouteInfo<void> {
  const InterWarehouseTransferMainRoute({List<_i145.PageRouteInfo>? children})
    : super(InterWarehouseTransferMainRoute.name, initialChildren: children);

  static const String name = 'InterWarehouseTransferMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i55.InterWarehouseTransferMainScreen();
    },
  );
}

/// generated route for
/// [_i56.MainGroupCardsScreen]
class MainGroupCardsRoute extends _i145.PageRouteInfo<MainGroupCardsRouteArgs> {
  MainGroupCardsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         MainGroupCardsRoute.name,
         args: MainGroupCardsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'MainGroupCardsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MainGroupCardsRouteArgs>();
      return _i56.MainGroupCardsScreen(args.title, key: args.key);
    },
  );
}

class MainGroupCardsRouteArgs {
  const MainGroupCardsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'MainGroupCardsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MainGroupCardsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i57.MainTabsScreen]
class MainTabsRoute extends _i145.PageRouteInfo<void> {
  const MainTabsRoute({List<_i145.PageRouteInfo>? children})
    : super(MainTabsRoute.name, initialChildren: children);

  static const String name = 'MainTabsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i57.MainTabsScreen();
    },
  );
}

/// generated route for
/// [_i58.ManufacturerCardsScreen]
class ManufacturerCardsRoute
    extends _i145.PageRouteInfo<ManufacturerCardsRouteArgs> {
  ManufacturerCardsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ManufacturerCardsRoute.name,
         args: ManufacturerCardsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'ManufacturerCardsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ManufacturerCardsRouteArgs>();
      return _i58.ManufacturerCardsScreen(args.title, key: args.key);
    },
  );
}

class ManufacturerCardsRouteArgs {
  const ManufacturerCardsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'ManufacturerCardsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ManufacturerCardsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i59.ManufacturersDefinitionScreen]
class ManufacturersDefinitionRoute extends _i145.PageRouteInfo<void> {
  const ManufacturersDefinitionRoute({List<_i145.PageRouteInfo>? children})
    : super(ManufacturersDefinitionRoute.name, initialChildren: children);

  static const String name = 'ManufacturersDefinitionRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i59.ManufacturersDefinitionScreen();
    },
  );
}

/// generated route for
/// [_i60.ModulesScreen]
class ModulesRoute extends _i145.PageRouteInfo<void> {
  const ModulesRoute({List<_i145.PageRouteInfo>? children})
    : super(ModulesRoute.name, initialChildren: children);

  static const String name = 'ModulesRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i60.ModulesScreen();
    },
  );
}

/// generated route for
/// [_i61.ParametersScreen]
class ParametersRoute extends _i145.PageRouteInfo<void> {
  const ParametersRoute({List<_i145.PageRouteInfo>? children})
    : super(ParametersRoute.name, initialChildren: children);

  static const String name = 'ParametersRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i61.ParametersScreen();
    },
  );
}

/// generated route for
/// [_i62.PriceDefinitionsScreen]
class PriceDefinitionsRoute extends _i145.PageRouteInfo<void> {
  const PriceDefinitionsRoute({List<_i145.PageRouteInfo>? children})
    : super(PriceDefinitionsRoute.name, initialChildren: children);

  static const String name = 'PriceDefinitionsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i62.PriceDefinitionsScreen();
    },
  );
}

/// generated route for
/// [_i63.ProductBarcodesDefScreen]
class ProductBarcodesDefRoute
    extends _i145.PageRouteInfo<ProductBarcodesDefRouteArgs> {
  ProductBarcodesDefRoute({
    _i146.Key? key,
    List<_i166.ProductBarcodeData>? barcodes,
    required List<_i167.ProductUnitData> units,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ProductBarcodesDefRoute.name,
         args: ProductBarcodesDefRouteArgs(
           key: key,
           barcodes: barcodes,
           units: units,
         ),
         initialChildren: children,
       );

  static const String name = 'ProductBarcodesDefRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductBarcodesDefRouteArgs>();
      return _i63.ProductBarcodesDefScreen(
        key: args.key,
        barcodes: args.barcodes,
        units: args.units,
      );
    },
  );
}

class ProductBarcodesDefRouteArgs {
  const ProductBarcodesDefRouteArgs({
    this.key,
    this.barcodes,
    required this.units,
  });

  final _i146.Key? key;

  final List<_i166.ProductBarcodeData>? barcodes;

  final List<_i167.ProductUnitData> units;

  @override
  String toString() {
    return 'ProductBarcodesDefRouteArgs{key: $key, barcodes: $barcodes, units: $units}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProductBarcodesDefRouteArgs) return false;
    return key == other.key &&
        const _i168.ListEquality<_i166.ProductBarcodeData>().equals(
          barcodes,
          other.barcodes,
        ) &&
        const _i168.ListEquality<_i167.ProductUnitData>().equals(
          units,
          other.units,
        );
  }

  @override
  int get hashCode =>
      key.hashCode ^
      const _i168.ListEquality<_i166.ProductBarcodeData>().hash(barcodes) ^
      const _i168.ListEquality<_i167.ProductUnitData>().hash(units);
}

/// generated route for
/// [_i64.ProductDefinitionScreen]
class ProductDefinitionRoute extends _i145.PageRouteInfo<void> {
  const ProductDefinitionRoute({List<_i145.PageRouteInfo>? children})
    : super(ProductDefinitionRoute.name, initialChildren: children);

  static const String name = 'ProductDefinitionRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i64.ProductDefinitionScreen();
    },
  );
}

/// generated route for
/// [_i65.ProductGroupsDefScreen]
class ProductGroupsDefRoute
    extends _i145.PageRouteInfo<ProductGroupsDefRouteArgs> {
  ProductGroupsDefRoute({
    _i146.Key? key,
    _i169.ProductGroupsData? data,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ProductGroupsDefRoute.name,
         args: ProductGroupsDefRouteArgs(key: key, data: data),
         initialChildren: children,
       );

  static const String name = 'ProductGroupsDefRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductGroupsDefRouteArgs>(
        orElse: () => const ProductGroupsDefRouteArgs(),
      );
      return _i65.ProductGroupsDefScreen(key: args.key, data: args.data);
    },
  );
}

class ProductGroupsDefRouteArgs {
  const ProductGroupsDefRouteArgs({this.key, this.data});

  final _i146.Key? key;

  final _i169.ProductGroupsData? data;

  @override
  String toString() {
    return 'ProductGroupsDefRouteArgs{key: $key, data: $data}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProductGroupsDefRouteArgs) return false;
    return key == other.key && data == other.data;
  }

  @override
  int get hashCode => key.hashCode ^ data.hashCode;
}

/// generated route for
/// [_i66.ProductParametersDefScreen]
class ProductParametersDefRoute
    extends _i145.PageRouteInfo<ProductParametersDefRouteArgs> {
  ProductParametersDefRoute({
    _i146.Key? key,
    _i170.ProductParametersData? data,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ProductParametersDefRoute.name,
         args: ProductParametersDefRouteArgs(key: key, data: data),
         initialChildren: children,
       );

  static const String name = 'ProductParametersDefRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductParametersDefRouteArgs>(
        orElse: () => const ProductParametersDefRouteArgs(),
      );
      return _i66.ProductParametersDefScreen(key: args.key, data: args.data);
    },
  );
}

class ProductParametersDefRouteArgs {
  const ProductParametersDefRouteArgs({this.key, this.data});

  final _i146.Key? key;

  final _i170.ProductParametersData? data;

  @override
  String toString() {
    return 'ProductParametersDefRouteArgs{key: $key, data: $data}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProductParametersDefRouteArgs) return false;
    return key == other.key && data == other.data;
  }

  @override
  int get hashCode => key.hashCode ^ data.hashCode;
}

/// generated route for
/// [_i67.ProductPricesDefScreen]
class ProductPricesDefRoute
    extends _i145.PageRouteInfo<ProductPricesDefRouteArgs> {
  ProductPricesDefRoute({
    _i146.Key? key,
    List<_i171.ProductPriceData>? prices,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ProductPricesDefRoute.name,
         args: ProductPricesDefRouteArgs(key: key, prices: prices),
         initialChildren: children,
       );

  static const String name = 'ProductPricesDefRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductPricesDefRouteArgs>(
        orElse: () => const ProductPricesDefRouteArgs(),
      );
      return _i67.ProductPricesDefScreen(key: args.key, prices: args.prices);
    },
  );
}

class ProductPricesDefRouteArgs {
  const ProductPricesDefRouteArgs({this.key, this.prices});

  final _i146.Key? key;

  final List<_i171.ProductPriceData>? prices;

  @override
  String toString() {
    return 'ProductPricesDefRouteArgs{key: $key, prices: $prices}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProductPricesDefRouteArgs) return false;
    return key == other.key &&
        const _i168.ListEquality<_i171.ProductPriceData>().equals(
          prices,
          other.prices,
        );
  }

  @override
  int get hashCode =>
      key.hashCode ^
      const _i168.ListEquality<_i171.ProductPriceData>().hash(prices);
}

/// generated route for
/// [_i68.ProductTransferSlipCatalogScreen]
class ProductTransferSlipCatalogRoute extends _i145.PageRouteInfo<void> {
  const ProductTransferSlipCatalogRoute({List<_i145.PageRouteInfo>? children})
    : super(ProductTransferSlipCatalogRoute.name, initialChildren: children);

  static const String name = 'ProductTransferSlipCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i68.ProductTransferSlipCatalogScreen();
    },
  );
}

/// generated route for
/// [_i69.ProductTransferSlipDocumentDetailsScreen]
class ProductTransferSlipDocumentDetailsRoute
    extends _i145.PageRouteInfo<ProductTransferSlipDocumentDetailsRouteArgs> {
  ProductTransferSlipDocumentDetailsRoute({
    required _i172.ProductTransferSlipHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ProductTransferSlipDocumentDetailsRoute.name,
         args: ProductTransferSlipDocumentDetailsRouteArgs(
           data: data,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'ProductTransferSlipDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductTransferSlipDocumentDetailsRouteArgs>();
      return _i69.ProductTransferSlipDocumentDetailsScreen(
        args.data,
        key: args.key,
      );
    },
  );
}

class ProductTransferSlipDocumentDetailsRouteArgs {
  const ProductTransferSlipDocumentDetailsRouteArgs({
    required this.data,
    this.key,
  });

  final _i172.ProductTransferSlipHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'ProductTransferSlipDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProductTransferSlipDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i70.ProductTransferSlipDocumentsScreen]
class ProductTransferSlipDocumentsRoute
    extends _i145.PageRouteInfo<ProductTransferSlipDocumentsRouteArgs> {
  ProductTransferSlipDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ProductTransferSlipDocumentsRoute.name,
         args: ProductTransferSlipDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'ProductTransferSlipDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductTransferSlipDocumentsRouteArgs>();
      return _i70.ProductTransferSlipDocumentsScreen(args.title, key: args.key);
    },
  );
}

class ProductTransferSlipDocumentsRouteArgs {
  const ProductTransferSlipDocumentsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'ProductTransferSlipDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProductTransferSlipDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i71.ProductTransferSlipFormScreen]
class ProductTransferSlipFormRoute
    extends _i145.PageRouteInfo<ProductTransferSlipFormRouteArgs> {
  ProductTransferSlipFormRoute({
    _i146.Key? key,
    required _i173.ProductTransferSlipFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    _i71.StockMovementType? disableMovement,
    bool hasInboundIn = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ProductTransferSlipFormRoute.name,
         args: ProductTransferSlipFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
           disableMovement: disableMovement,
           hasInboundIn: hasInboundIn,
         ),
         initialChildren: children,
       );

  static const String name = 'ProductTransferSlipFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductTransferSlipFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i71.ProductTransferSlipFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
          disableMovement: args.disableMovement,
          hasInboundIn: args.hasInboundIn,
        ),
      );
    },
  );
}

class ProductTransferSlipFormRouteArgs {
  const ProductTransferSlipFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
    this.disableMovement,
    this.hasInboundIn = false,
  });

  final _i146.Key? key;

  final _i173.ProductTransferSlipFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  final _i71.StockMovementType? disableMovement;

  final bool hasInboundIn;

  @override
  String toString() {
    return 'ProductTransferSlipFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted, disableMovement: $disableMovement, hasInboundIn: $hasInboundIn}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProductTransferSlipFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted &&
        disableMovement == other.disableMovement &&
        hasInboundIn == other.hasInboundIn;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode ^
      disableMovement.hashCode ^
      hasInboundIn.hashCode;
}

/// generated route for
/// [_i72.ProductTransferSlipMainScreen]
class ProductTransferSlipMainRoute extends _i145.PageRouteInfo<void> {
  const ProductTransferSlipMainRoute({List<_i145.PageRouteInfo>? children})
    : super(ProductTransferSlipMainRoute.name, initialChildren: children);

  static const String name = 'ProductTransferSlipMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i72.ProductTransferSlipMainScreen();
    },
  );
}

/// generated route for
/// [_i73.ProductUnitsDefScreen]
class ProductUnitsDefRoute
    extends _i145.PageRouteInfo<ProductUnitsDefRouteArgs> {
  ProductUnitsDefRoute({
    _i146.Key? key,
    List<_i167.ProductUnitData>? units,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ProductUnitsDefRoute.name,
         args: ProductUnitsDefRouteArgs(key: key, units: units),
         initialChildren: children,
       );

  static const String name = 'ProductUnitsDefRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductUnitsDefRouteArgs>(
        orElse: () => const ProductUnitsDefRouteArgs(),
      );
      return _i73.ProductUnitsDefScreen(key: args.key, units: args.units);
    },
  );
}

class ProductUnitsDefRouteArgs {
  const ProductUnitsDefRouteArgs({this.key, this.units});

  final _i146.Key? key;

  final List<_i167.ProductUnitData>? units;

  @override
  String toString() {
    return 'ProductUnitsDefRouteArgs{key: $key, units: $units}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProductUnitsDefRouteArgs) return false;
    return key == other.key &&
        const _i168.ListEquality<_i167.ProductUnitData>().equals(
          units,
          other.units,
        );
  }

  @override
  int get hashCode =>
      key.hashCode ^
      const _i168.ListEquality<_i167.ProductUnitData>().hash(units);
}

/// generated route for
/// [_i74.ProductWarehousesDefScreen]
class ProductWarehousesDefRoute
    extends _i145.PageRouteInfo<ProductWarehousesDefRouteArgs> {
  ProductWarehousesDefRoute({
    _i146.Key? key,
    List<_i174.ProductWarehouseData>? warehouses,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ProductWarehousesDefRoute.name,
         args: ProductWarehousesDefRouteArgs(key: key, warehouses: warehouses),
         initialChildren: children,
       );

  static const String name = 'ProductWarehousesDefRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductWarehousesDefRouteArgs>(
        orElse: () => const ProductWarehousesDefRouteArgs(),
      );
      return _i74.ProductWarehousesDefScreen(
        key: args.key,
        warehouses: args.warehouses,
      );
    },
  );
}

class ProductWarehousesDefRouteArgs {
  const ProductWarehousesDefRouteArgs({this.key, this.warehouses});

  final _i146.Key? key;

  final List<_i174.ProductWarehouseData>? warehouses;

  @override
  String toString() {
    return 'ProductWarehousesDefRouteArgs{key: $key, warehouses: $warehouses}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProductWarehousesDefRouteArgs) return false;
    return key == other.key &&
        const _i168.ListEquality<_i174.ProductWarehouseData>().equals(
          warehouses,
          other.warehouses,
        );
  }

  @override
  int get hashCode =>
      key.hashCode ^
      const _i168.ListEquality<_i174.ProductWarehouseData>().hash(warehouses);
}

/// generated route for
/// [_i75.ProductsScreen]
class ProductsRoute extends _i145.PageRouteInfo<void> {
  const ProductsRoute({List<_i145.PageRouteInfo>? children})
    : super(ProductsRoute.name, initialChildren: children);

  static const String name = 'ProductsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i75.ProductsScreen();
    },
  );
}

/// generated route for
/// [_i76.ProfileScreen]
class ProfileRoute extends _i145.PageRouteInfo<void> {
  const ProfileRoute({List<_i145.PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i76.ProfileScreen();
    },
  );
}

/// generated route for
/// [_i77.PurchaseOfferCatalogScreen]
class PurchaseOfferCatalogRoute extends _i145.PageRouteInfo<void> {
  const PurchaseOfferCatalogRoute({List<_i145.PageRouteInfo>? children})
    : super(PurchaseOfferCatalogRoute.name, initialChildren: children);

  static const String name = 'PurchaseOfferCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i77.PurchaseOfferCatalogScreen();
    },
  );
}

/// generated route for
/// [_i78.PurchaseOfferDocumentDetailsScreen]
class PurchaseOfferDocumentDetailsRoute
    extends _i145.PageRouteInfo<PurchaseOfferDocumentDetailsRouteArgs> {
  PurchaseOfferDocumentDetailsRoute({
    required _i175.PurchaseOfferHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         PurchaseOfferDocumentDetailsRoute.name,
         args: PurchaseOfferDocumentDetailsRouteArgs(data: data, key: key),
         initialChildren: children,
       );

  static const String name = 'PurchaseOfferDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PurchaseOfferDocumentDetailsRouteArgs>();
      return _i78.PurchaseOfferDocumentDetailsScreen(args.data, key: args.key);
    },
  );
}

class PurchaseOfferDocumentDetailsRouteArgs {
  const PurchaseOfferDocumentDetailsRouteArgs({required this.data, this.key});

  final _i175.PurchaseOfferHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'PurchaseOfferDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PurchaseOfferDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i79.PurchaseOfferDocumentsScreen]
class PurchaseOfferDocumentsRoute
    extends _i145.PageRouteInfo<PurchaseOfferDocumentsRouteArgs> {
  PurchaseOfferDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         PurchaseOfferDocumentsRoute.name,
         args: PurchaseOfferDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'PurchaseOfferDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PurchaseOfferDocumentsRouteArgs>();
      return _i79.PurchaseOfferDocumentsScreen(args.title, key: args.key);
    },
  );
}

class PurchaseOfferDocumentsRouteArgs {
  const PurchaseOfferDocumentsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'PurchaseOfferDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PurchaseOfferDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i80.PurchaseOfferFormScreen]
class PurchaseOfferFormRoute
    extends _i145.PageRouteInfo<PurchaseOfferFormRouteArgs> {
  PurchaseOfferFormRoute({
    _i146.Key? key,
    required _i176.PurchaseOfferFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         PurchaseOfferFormRoute.name,
         args: PurchaseOfferFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'PurchaseOfferFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PurchaseOfferFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i80.PurchaseOfferFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class PurchaseOfferFormRouteArgs {
  const PurchaseOfferFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i176.PurchaseOfferFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'PurchaseOfferFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PurchaseOfferFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i81.PurchaseOfferMainScreen]
class PurchaseOfferMainRoute extends _i145.PageRouteInfo<void> {
  const PurchaseOfferMainRoute({List<_i145.PageRouteInfo>? children})
    : super(PurchaseOfferMainRoute.name, initialChildren: children);

  static const String name = 'PurchaseOfferMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i81.PurchaseOfferMainScreen();
    },
  );
}

/// generated route for
/// [_i82.PurchaseRequestCatalogScreen]
class PurchaseRequestCatalogRoute extends _i145.PageRouteInfo<void> {
  const PurchaseRequestCatalogRoute({List<_i145.PageRouteInfo>? children})
    : super(PurchaseRequestCatalogRoute.name, initialChildren: children);

  static const String name = 'PurchaseRequestCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i82.PurchaseRequestCatalogScreen();
    },
  );
}

/// generated route for
/// [_i83.PurchaseRequestDocumentDetailsScreen]
class PurchaseRequestDocumentDetailsRoute
    extends _i145.PageRouteInfo<PurchaseRequestDocumentDetailsRouteArgs> {
  PurchaseRequestDocumentDetailsRoute({
    required _i177.PurchaseRequestHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         PurchaseRequestDocumentDetailsRoute.name,
         args: PurchaseRequestDocumentDetailsRouteArgs(data: data, key: key),
         initialChildren: children,
       );

  static const String name = 'PurchaseRequestDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PurchaseRequestDocumentDetailsRouteArgs>();
      return _i83.PurchaseRequestDocumentDetailsScreen(
        args.data,
        key: args.key,
      );
    },
  );
}

class PurchaseRequestDocumentDetailsRouteArgs {
  const PurchaseRequestDocumentDetailsRouteArgs({required this.data, this.key});

  final _i177.PurchaseRequestHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'PurchaseRequestDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PurchaseRequestDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i84.PurchaseRequestDocumentsScreen]
class PurchaseRequestDocumentsRoute
    extends _i145.PageRouteInfo<PurchaseRequestDocumentsRouteArgs> {
  PurchaseRequestDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         PurchaseRequestDocumentsRoute.name,
         args: PurchaseRequestDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'PurchaseRequestDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PurchaseRequestDocumentsRouteArgs>();
      return _i84.PurchaseRequestDocumentsScreen(args.title, key: args.key);
    },
  );
}

class PurchaseRequestDocumentsRouteArgs {
  const PurchaseRequestDocumentsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'PurchaseRequestDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PurchaseRequestDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i85.PurchaseRequestFormScreen]
class PurchaseRequestFormRoute
    extends _i145.PageRouteInfo<PurchaseRequestFormRouteArgs> {
  PurchaseRequestFormRoute({
    _i146.Key? key,
    required _i178.PurchaseRequestFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         PurchaseRequestFormRoute.name,
         args: PurchaseRequestFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'PurchaseRequestFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PurchaseRequestFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i85.PurchaseRequestFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class PurchaseRequestFormRouteArgs {
  const PurchaseRequestFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i178.PurchaseRequestFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'PurchaseRequestFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PurchaseRequestFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i86.PurchaseRequestMainScreen]
class PurchaseRequestMainRoute extends _i145.PageRouteInfo<void> {
  const PurchaseRequestMainRoute({List<_i145.PageRouteInfo>? children})
    : super(PurchaseRequestMainRoute.name, initialChildren: children);

  static const String name = 'PurchaseRequestMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i86.PurchaseRequestMainScreen();
    },
  );
}

/// generated route for
/// [_i87.PurchaseReturnWaybillCatalogScreen]
class PurchaseReturnWaybillCatalogRoute extends _i145.PageRouteInfo<void> {
  const PurchaseReturnWaybillCatalogRoute({List<_i145.PageRouteInfo>? children})
    : super(PurchaseReturnWaybillCatalogRoute.name, initialChildren: children);

  static const String name = 'PurchaseReturnWaybillCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i87.PurchaseReturnWaybillCatalogScreen();
    },
  );
}

/// generated route for
/// [_i88.PurchaseReturnWaybillDocumentDetailsScreen]
class PurchaseReturnWaybillDocumentDetailsRoute
    extends _i145.PageRouteInfo<PurchaseReturnWaybillDocumentDetailsRouteArgs> {
  PurchaseReturnWaybillDocumentDetailsRoute({
    required _i179.SaleWaybillHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         PurchaseReturnWaybillDocumentDetailsRoute.name,
         args: PurchaseReturnWaybillDocumentDetailsRouteArgs(
           data: data,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'PurchaseReturnWaybillDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PurchaseReturnWaybillDocumentDetailsRouteArgs>();
      return _i88.PurchaseReturnWaybillDocumentDetailsScreen(
        args.data,
        key: args.key,
      );
    },
  );
}

class PurchaseReturnWaybillDocumentDetailsRouteArgs {
  const PurchaseReturnWaybillDocumentDetailsRouteArgs({
    required this.data,
    this.key,
  });

  final _i179.SaleWaybillHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'PurchaseReturnWaybillDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PurchaseReturnWaybillDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i89.PurchaseReturnWaybillDocumentsScreen]
class PurchaseReturnWaybillDocumentsRoute
    extends _i145.PageRouteInfo<PurchaseReturnWaybillDocumentsRouteArgs> {
  PurchaseReturnWaybillDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         PurchaseReturnWaybillDocumentsRoute.name,
         args: PurchaseReturnWaybillDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'PurchaseReturnWaybillDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PurchaseReturnWaybillDocumentsRouteArgs>();
      return _i89.PurchaseReturnWaybillDocumentsScreen(
        args.title,
        key: args.key,
      );
    },
  );
}

class PurchaseReturnWaybillDocumentsRouteArgs {
  const PurchaseReturnWaybillDocumentsRouteArgs({
    required this.title,
    this.key,
  });

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'PurchaseReturnWaybillDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PurchaseReturnWaybillDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i90.PurchaseReturnWaybillFormScreen]
class PurchaseReturnWaybillFormRoute
    extends _i145.PageRouteInfo<PurchaseReturnWaybillFormRouteArgs> {
  PurchaseReturnWaybillFormRoute({
    _i146.Key? key,
    required _i180.PurchaseReturnWaybillFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         PurchaseReturnWaybillFormRoute.name,
         args: PurchaseReturnWaybillFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'PurchaseReturnWaybillFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PurchaseReturnWaybillFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i90.PurchaseReturnWaybillFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class PurchaseReturnWaybillFormRouteArgs {
  const PurchaseReturnWaybillFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i180.PurchaseReturnWaybillFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'PurchaseReturnWaybillFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PurchaseReturnWaybillFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i91.PurchaseReturnWaybillMainScreen]
class PurchaseReturnWaybillMainRoute extends _i145.PageRouteInfo<void> {
  const PurchaseReturnWaybillMainRoute({List<_i145.PageRouteInfo>? children})
    : super(PurchaseReturnWaybillMainRoute.name, initialChildren: children);

  static const String name = 'PurchaseReturnWaybillMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i91.PurchaseReturnWaybillMainScreen();
    },
  );
}

/// generated route for
/// [_i92.PurchaseWaybillCatalogScreen]
class PurchaseWaybillCatalogRoute extends _i145.PageRouteInfo<void> {
  const PurchaseWaybillCatalogRoute({List<_i145.PageRouteInfo>? children})
    : super(PurchaseWaybillCatalogRoute.name, initialChildren: children);

  static const String name = 'PurchaseWaybillCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i92.PurchaseWaybillCatalogScreen();
    },
  );
}

/// generated route for
/// [_i93.PurchaseWaybillDocumentDetailsScreen]
class PurchaseWaybillDocumentDetailsRoute
    extends _i145.PageRouteInfo<PurchaseWaybillDocumentDetailsRouteArgs> {
  PurchaseWaybillDocumentDetailsRoute({
    required _i181.PurchaseWaybillHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         PurchaseWaybillDocumentDetailsRoute.name,
         args: PurchaseWaybillDocumentDetailsRouteArgs(data: data, key: key),
         initialChildren: children,
       );

  static const String name = 'PurchaseWaybillDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PurchaseWaybillDocumentDetailsRouteArgs>();
      return _i93.PurchaseWaybillDocumentDetailsScreen(
        args.data,
        key: args.key,
      );
    },
  );
}

class PurchaseWaybillDocumentDetailsRouteArgs {
  const PurchaseWaybillDocumentDetailsRouteArgs({required this.data, this.key});

  final _i181.PurchaseWaybillHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'PurchaseWaybillDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PurchaseWaybillDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i94.PurchaseWaybillDocumentsScreen]
class PurchaseWaybillDocumentsRoute
    extends _i145.PageRouteInfo<PurchaseWaybillDocumentsRouteArgs> {
  PurchaseWaybillDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         PurchaseWaybillDocumentsRoute.name,
         args: PurchaseWaybillDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'PurchaseWaybillDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PurchaseWaybillDocumentsRouteArgs>();
      return _i94.PurchaseWaybillDocumentsScreen(args.title, key: args.key);
    },
  );
}

class PurchaseWaybillDocumentsRouteArgs {
  const PurchaseWaybillDocumentsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'PurchaseWaybillDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PurchaseWaybillDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i95.PurchaseWaybillFormScreen]
class PurchaseWaybillFormRoute
    extends _i145.PageRouteInfo<PurchaseWaybillFormRouteArgs> {
  PurchaseWaybillFormRoute({
    _i146.Key? key,
    required _i182.PurchaseWaybillFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         PurchaseWaybillFormRoute.name,
         args: PurchaseWaybillFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'PurchaseWaybillFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PurchaseWaybillFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i95.PurchaseWaybillFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class PurchaseWaybillFormRouteArgs {
  const PurchaseWaybillFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i182.PurchaseWaybillFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'PurchaseWaybillFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PurchaseWaybillFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i96.PurchaseWaybillMainScreen]
class PurchaseWaybillMainRoute extends _i145.PageRouteInfo<void> {
  const PurchaseWaybillMainRoute({List<_i145.PageRouteInfo>? children})
    : super(PurchaseWaybillMainRoute.name, initialChildren: children);

  static const String name = 'PurchaseWaybillMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i96.PurchaseWaybillMainScreen();
    },
  );
}

/// generated route for
/// [_i97.ReceivedOrderCatalogScreen]
class ReceivedOrderCatalogRoute extends _i145.PageRouteInfo<void> {
  const ReceivedOrderCatalogRoute({List<_i145.PageRouteInfo>? children})
    : super(ReceivedOrderCatalogRoute.name, initialChildren: children);

  static const String name = 'ReceivedOrderCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i97.ReceivedOrderCatalogScreen();
    },
  );
}

/// generated route for
/// [_i98.ReceivedOrderDocumentDetailsScreen]
class ReceivedOrderDocumentDetailsRoute
    extends _i145.PageRouteInfo<ReceivedOrderDocumentDetailsRouteArgs> {
  ReceivedOrderDocumentDetailsRoute({
    required _i183.ReceivedOrderHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ReceivedOrderDocumentDetailsRoute.name,
         args: ReceivedOrderDocumentDetailsRouteArgs(data: data, key: key),
         initialChildren: children,
       );

  static const String name = 'ReceivedOrderDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ReceivedOrderDocumentDetailsRouteArgs>();
      return _i98.ReceivedOrderDocumentDetailsScreen(args.data, key: args.key);
    },
  );
}

class ReceivedOrderDocumentDetailsRouteArgs {
  const ReceivedOrderDocumentDetailsRouteArgs({required this.data, this.key});

  final _i183.ReceivedOrderHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'ReceivedOrderDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ReceivedOrderDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i99.ReceivedOrderDocumentsScreen]
class ReceivedOrderDocumentsRoute
    extends _i145.PageRouteInfo<ReceivedOrderDocumentsRouteArgs> {
  ReceivedOrderDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ReceivedOrderDocumentsRoute.name,
         args: ReceivedOrderDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'ReceivedOrderDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ReceivedOrderDocumentsRouteArgs>();
      return _i99.ReceivedOrderDocumentsScreen(args.title, key: args.key);
    },
  );
}

class ReceivedOrderDocumentsRouteArgs {
  const ReceivedOrderDocumentsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'ReceivedOrderDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ReceivedOrderDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i100.ReceivedOrderFormScreen]
class ReceivedOrderFormRoute
    extends _i145.PageRouteInfo<ReceivedOrderFormRouteArgs> {
  ReceivedOrderFormRoute({
    _i146.Key? key,
    required _i184.ReceivedOrderFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ReceivedOrderFormRoute.name,
         args: ReceivedOrderFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'ReceivedOrderFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ReceivedOrderFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i100.ReceivedOrderFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class ReceivedOrderFormRouteArgs {
  const ReceivedOrderFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i184.ReceivedOrderFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'ReceivedOrderFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ReceivedOrderFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i101.ReceivedOrderMainScreen]
class ReceivedOrderMainRoute extends _i145.PageRouteInfo<void> {
  const ReceivedOrderMainRoute({List<_i145.PageRouteInfo>? children})
    : super(ReceivedOrderMainRoute.name, initialChildren: children);

  static const String name = 'ReceivedOrderMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i101.ReceivedOrderMainScreen();
    },
  );
}

/// generated route for
/// [_i102.RespCenterScreen]
class RespCenterRoute extends _i145.PageRouteInfo<void> {
  const RespCenterRoute({List<_i145.PageRouteInfo>? children})
    : super(RespCenterRoute.name, initialChildren: children);

  static const String name = 'RespCenterRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i102.RespCenterScreen();
    },
  );
}

/// generated route for
/// [_i103.SaleInvoiceCatalogScreen]
class SaleInvoiceCatalogRoute extends _i145.PageRouteInfo<void> {
  const SaleInvoiceCatalogRoute({List<_i145.PageRouteInfo>? children})
    : super(SaleInvoiceCatalogRoute.name, initialChildren: children);

  static const String name = 'SaleInvoiceCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i103.SaleInvoiceCatalogScreen();
    },
  );
}

/// generated route for
/// [_i104.SaleInvoiceDocumentDetailsScreen]
class SaleInvoiceDocumentDetailsRoute
    extends _i145.PageRouteInfo<SaleInvoiceDocumentDetailsRouteArgs> {
  SaleInvoiceDocumentDetailsRoute({
    required _i185.SaleInvoiceHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         SaleInvoiceDocumentDetailsRoute.name,
         args: SaleInvoiceDocumentDetailsRouteArgs(data: data, key: key),
         initialChildren: children,
       );

  static const String name = 'SaleInvoiceDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SaleInvoiceDocumentDetailsRouteArgs>();
      return _i104.SaleInvoiceDocumentDetailsScreen(args.data, key: args.key);
    },
  );
}

class SaleInvoiceDocumentDetailsRouteArgs {
  const SaleInvoiceDocumentDetailsRouteArgs({required this.data, this.key});

  final _i185.SaleInvoiceHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'SaleInvoiceDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SaleInvoiceDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i105.SaleInvoiceDocumentsScreen]
class SaleInvoiceDocumentsRoute
    extends _i145.PageRouteInfo<SaleInvoiceDocumentsRouteArgs> {
  SaleInvoiceDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         SaleInvoiceDocumentsRoute.name,
         args: SaleInvoiceDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'SaleInvoiceDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SaleInvoiceDocumentsRouteArgs>();
      return _i105.SaleInvoiceDocumentsScreen(args.title, key: args.key);
    },
  );
}

class SaleInvoiceDocumentsRouteArgs {
  const SaleInvoiceDocumentsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'SaleInvoiceDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SaleInvoiceDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i106.SaleInvoiceFormScreen]
class SaleInvoiceFormRoute
    extends _i145.PageRouteInfo<SaleInvoiceFormRouteArgs> {
  SaleInvoiceFormRoute({
    _i146.Key? key,
    required _i186.SaleInvoiceFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         SaleInvoiceFormRoute.name,
         args: SaleInvoiceFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'SaleInvoiceFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SaleInvoiceFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i106.SaleInvoiceFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class SaleInvoiceFormRouteArgs {
  const SaleInvoiceFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i186.SaleInvoiceFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'SaleInvoiceFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SaleInvoiceFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i107.SaleInvoiceMainScreen]
class SaleInvoiceMainRoute extends _i145.PageRouteInfo<void> {
  const SaleInvoiceMainRoute({List<_i145.PageRouteInfo>? children})
    : super(SaleInvoiceMainRoute.name, initialChildren: children);

  static const String name = 'SaleInvoiceMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i107.SaleInvoiceMainScreen();
    },
  );
}

/// generated route for
/// [_i108.SaleOfferCatalogScreen]
class SaleOfferCatalogRoute extends _i145.PageRouteInfo<void> {
  const SaleOfferCatalogRoute({List<_i145.PageRouteInfo>? children})
    : super(SaleOfferCatalogRoute.name, initialChildren: children);

  static const String name = 'SaleOfferCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i108.SaleOfferCatalogScreen();
    },
  );
}

/// generated route for
/// [_i109.SaleOfferDocumentDetailsScreen]
class SaleOfferDocumentDetailsRoute
    extends _i145.PageRouteInfo<SaleOfferDocumentDetailsRouteArgs> {
  SaleOfferDocumentDetailsRoute({
    required _i187.SaleOfferHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         SaleOfferDocumentDetailsRoute.name,
         args: SaleOfferDocumentDetailsRouteArgs(data: data, key: key),
         initialChildren: children,
       );

  static const String name = 'SaleOfferDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SaleOfferDocumentDetailsRouteArgs>();
      return _i109.SaleOfferDocumentDetailsScreen(args.data, key: args.key);
    },
  );
}

class SaleOfferDocumentDetailsRouteArgs {
  const SaleOfferDocumentDetailsRouteArgs({required this.data, this.key});

  final _i187.SaleOfferHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'SaleOfferDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SaleOfferDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i110.SaleOfferDocumentsScreen]
class SaleOfferDocumentsRoute
    extends _i145.PageRouteInfo<SaleOfferDocumentsRouteArgs> {
  SaleOfferDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         SaleOfferDocumentsRoute.name,
         args: SaleOfferDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'SaleOfferDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SaleOfferDocumentsRouteArgs>();
      return _i110.SaleOfferDocumentsScreen(args.title, key: args.key);
    },
  );
}

class SaleOfferDocumentsRouteArgs {
  const SaleOfferDocumentsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'SaleOfferDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SaleOfferDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i111.SaleOfferFormScreen]
class SaleOfferFormRoute extends _i145.PageRouteInfo<SaleOfferFormRouteArgs> {
  SaleOfferFormRoute({
    _i146.Key? key,
    required _i188.SaleOfferFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         SaleOfferFormRoute.name,
         args: SaleOfferFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'SaleOfferFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SaleOfferFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i111.SaleOfferFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class SaleOfferFormRouteArgs {
  const SaleOfferFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i188.SaleOfferFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'SaleOfferFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SaleOfferFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i112.SaleOfferMainScreen]
class SaleOfferMainRoute extends _i145.PageRouteInfo<void> {
  const SaleOfferMainRoute({List<_i145.PageRouteInfo>? children})
    : super(SaleOfferMainRoute.name, initialChildren: children);

  static const String name = 'SaleOfferMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i112.SaleOfferMainScreen();
    },
  );
}

/// generated route for
/// [_i113.SaleReturnWaybillCatalogScreen]
class SaleReturnWaybillCatalogRoute extends _i145.PageRouteInfo<void> {
  const SaleReturnWaybillCatalogRoute({List<_i145.PageRouteInfo>? children})
    : super(SaleReturnWaybillCatalogRoute.name, initialChildren: children);

  static const String name = 'SaleReturnWaybillCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i113.SaleReturnWaybillCatalogScreen();
    },
  );
}

/// generated route for
/// [_i114.SaleReturnWaybillDocumentDetailsScreen]
class SaleReturnWaybillDocumentDetailsRoute
    extends _i145.PageRouteInfo<SaleReturnWaybillDocumentDetailsRouteArgs> {
  SaleReturnWaybillDocumentDetailsRoute({
    required _i181.PurchaseWaybillHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         SaleReturnWaybillDocumentDetailsRoute.name,
         args: SaleReturnWaybillDocumentDetailsRouteArgs(data: data, key: key),
         initialChildren: children,
       );

  static const String name = 'SaleReturnWaybillDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SaleReturnWaybillDocumentDetailsRouteArgs>();
      return _i114.SaleReturnWaybillDocumentDetailsScreen(
        args.data,
        key: args.key,
      );
    },
  );
}

class SaleReturnWaybillDocumentDetailsRouteArgs {
  const SaleReturnWaybillDocumentDetailsRouteArgs({
    required this.data,
    this.key,
  });

  final _i181.PurchaseWaybillHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'SaleReturnWaybillDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SaleReturnWaybillDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i115.SaleReturnWaybillDocumentsScreen]
class SaleReturnWaybillDocumentsRoute
    extends _i145.PageRouteInfo<SaleReturnWaybillDocumentsRouteArgs> {
  SaleReturnWaybillDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         SaleReturnWaybillDocumentsRoute.name,
         args: SaleReturnWaybillDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'SaleReturnWaybillDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SaleReturnWaybillDocumentsRouteArgs>();
      return _i115.SaleReturnWaybillDocumentsScreen(args.title, key: args.key);
    },
  );
}

class SaleReturnWaybillDocumentsRouteArgs {
  const SaleReturnWaybillDocumentsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'SaleReturnWaybillDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SaleReturnWaybillDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i116.SaleReturnWaybillFormScreen]
class SaleReturnWaybillFormRoute
    extends _i145.PageRouteInfo<SaleReturnWaybillFormRouteArgs> {
  SaleReturnWaybillFormRoute({
    _i146.Key? key,
    required _i189.SaleReturnWaybillFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         SaleReturnWaybillFormRoute.name,
         args: SaleReturnWaybillFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'SaleReturnWaybillFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SaleReturnWaybillFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i116.SaleReturnWaybillFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class SaleReturnWaybillFormRouteArgs {
  const SaleReturnWaybillFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i189.SaleReturnWaybillFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'SaleReturnWaybillFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SaleReturnWaybillFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i117.SaleReturnWaybillMainScreen]
class SaleReturnWaybillMainRoute extends _i145.PageRouteInfo<void> {
  const SaleReturnWaybillMainRoute({List<_i145.PageRouteInfo>? children})
    : super(SaleReturnWaybillMainRoute.name, initialChildren: children);

  static const String name = 'SaleReturnWaybillMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i117.SaleReturnWaybillMainScreen();
    },
  );
}

/// generated route for
/// [_i118.SaleWaybillCatalogScreen]
class SaleWaybillCatalogRoute extends _i145.PageRouteInfo<void> {
  const SaleWaybillCatalogRoute({List<_i145.PageRouteInfo>? children})
    : super(SaleWaybillCatalogRoute.name, initialChildren: children);

  static const String name = 'SaleWaybillCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i118.SaleWaybillCatalogScreen();
    },
  );
}

/// generated route for
/// [_i119.SaleWaybillDocumentDetailsScreen]
class SaleWaybillDocumentDetailsRoute
    extends _i145.PageRouteInfo<SaleWaybillDocumentDetailsRouteArgs> {
  SaleWaybillDocumentDetailsRoute({
    required _i179.SaleWaybillHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         SaleWaybillDocumentDetailsRoute.name,
         args: SaleWaybillDocumentDetailsRouteArgs(data: data, key: key),
         initialChildren: children,
       );

  static const String name = 'SaleWaybillDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SaleWaybillDocumentDetailsRouteArgs>();
      return _i119.SaleWaybillDocumentDetailsScreen(args.data, key: args.key);
    },
  );
}

class SaleWaybillDocumentDetailsRouteArgs {
  const SaleWaybillDocumentDetailsRouteArgs({required this.data, this.key});

  final _i179.SaleWaybillHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'SaleWaybillDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SaleWaybillDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i120.SaleWaybillDocumentsScreen]
class SaleWaybillDocumentsRoute
    extends _i145.PageRouteInfo<SaleWaybillDocumentsRouteArgs> {
  SaleWaybillDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         SaleWaybillDocumentsRoute.name,
         args: SaleWaybillDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'SaleWaybillDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SaleWaybillDocumentsRouteArgs>();
      return _i120.SaleWaybillDocumentsScreen(args.title, key: args.key);
    },
  );
}

class SaleWaybillDocumentsRouteArgs {
  const SaleWaybillDocumentsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'SaleWaybillDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SaleWaybillDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i121.SaleWaybillFormScreen]
class SaleWaybillFormRoute
    extends _i145.PageRouteInfo<SaleWaybillFormRouteArgs> {
  SaleWaybillFormRoute({
    _i146.Key? key,
    required _i190.SaleWaybillFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         SaleWaybillFormRoute.name,
         args: SaleWaybillFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'SaleWaybillFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SaleWaybillFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i121.SaleWaybillFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class SaleWaybillFormRouteArgs {
  const SaleWaybillFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i190.SaleWaybillFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'SaleWaybillFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SaleWaybillFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i122.SaleWaybillMainScreen]
class SaleWaybillMainRoute extends _i145.PageRouteInfo<void> {
  const SaleWaybillMainRoute({List<_i145.PageRouteInfo>? children})
    : super(SaleWaybillMainRoute.name, initialChildren: children);

  static const String name = 'SaleWaybillMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i122.SaleWaybillMainScreen();
    },
  );
}

/// generated route for
/// [_i123.ServiceBaseFormScreen]
class ServiceBaseFormRoute
    extends _i145.PageRouteInfo<ServiceBaseFormRouteArgs> {
  ServiceBaseFormRoute({
    _i146.Key? key,
    required _i191.ServiceBaseFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ServiceBaseFormRoute.name,
         args: ServiceBaseFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'ServiceBaseFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ServiceBaseFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i123.ServiceBaseFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class ServiceBaseFormRouteArgs {
  const ServiceBaseFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i191.ServiceBaseFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'ServiceBaseFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServiceBaseFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i124.ServiceFormScreen]
class ServiceFormRoute extends _i145.PageRouteInfo<ServiceFormRouteArgs> {
  ServiceFormRoute({
    _i146.Key? key,
    required _i192.ServiceFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ServiceFormRoute.name,
         args: ServiceFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'ServiceFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ServiceFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i124.ServiceFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class ServiceFormRouteArgs {
  const ServiceFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i192.ServiceFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'ServiceFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServiceFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i125.SetNewPasswordScreen]
class SetNewPasswordRoute extends _i145.PageRouteInfo<void> {
  const SetNewPasswordRoute({List<_i145.PageRouteInfo>? children})
    : super(SetNewPasswordRoute.name, initialChildren: children);

  static const String name = 'SetNewPasswordRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i125.SetNewPasswordScreen();
    },
  );
}

/// generated route for
/// [_i126.ShelfCardsScreen]
class ShelfCardsRoute extends _i145.PageRouteInfo<ShelfCardsRouteArgs> {
  ShelfCardsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         ShelfCardsRoute.name,
         args: ShelfCardsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'ShelfCardsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ShelfCardsRouteArgs>();
      return _i126.ShelfCardsScreen(args.title, key: args.key);
    },
  );
}

class ShelfCardsRouteArgs {
  const ShelfCardsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'ShelfCardsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ShelfCardsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i127.SignInScreen]
class SignInRoute extends _i145.PageRouteInfo<void> {
  const SignInRoute({List<_i145.PageRouteInfo>? children})
    : super(SignInRoute.name, initialChildren: children);

  static const String name = 'SignInRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i127.SignInScreen();
    },
  );
}

/// generated route for
/// [_i128.SignUpScreen]
class SignUpRoute extends _i145.PageRouteInfo<void> {
  const SignUpRoute({List<_i145.PageRouteInfo>? children})
    : super(SignUpRoute.name, initialChildren: children);

  static const String name = 'SignUpRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i128.SignUpScreen();
    },
  );
}

/// generated route for
/// [_i129.SizeGroupsDefinitionScreen]
class SizeGroupsDefinitionRoute extends _i145.PageRouteInfo<void> {
  const SizeGroupsDefinitionRoute({List<_i145.PageRouteInfo>? children})
    : super(SizeGroupsDefinitionRoute.name, initialChildren: children);

  static const String name = 'SizeGroupsDefinitionRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i129.SizeGroupsDefinitionScreen();
    },
  );
}

/// generated route for
/// [_i130.SubgroupCardsScreen]
class SubgroupCardsRoute extends _i145.PageRouteInfo<SubgroupCardsRouteArgs> {
  SubgroupCardsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         SubgroupCardsRoute.name,
         args: SubgroupCardsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'SubgroupCardsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SubgroupCardsRouteArgs>();
      return _i130.SubgroupCardsScreen(args.title, key: args.key);
    },
  );
}

class SubgroupCardsRouteArgs {
  const SubgroupCardsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'SubgroupCardsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SubgroupCardsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i131.SubmodulesScreen]
class SubmodulesRoute extends _i145.PageRouteInfo<SubmodulesRouteArgs> {
  SubmodulesRoute({
    _i146.Key? key,
    required _i193.Module module,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         SubmodulesRoute.name,
         args: SubmodulesRouteArgs(key: key, module: module),
         initialChildren: children,
       );

  static const String name = 'SubmodulesRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SubmodulesRouteArgs>();
      return _i131.SubmodulesScreen(key: args.key, module: args.module);
    },
  );
}

class SubmodulesRouteArgs {
  const SubmodulesRouteArgs({this.key, required this.module});

  final _i146.Key? key;

  final _i193.Module module;

  @override
  String toString() {
    return 'SubmodulesRouteArgs{key: $key, module: $module}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SubmodulesRouteArgs) return false;
    return key == other.key && module == other.module;
  }

  @override
  int get hashCode => key.hashCode ^ module.hashCode;
}

/// generated route for
/// [_i132.TransferExitWarehouseCatalogScreen]
class TransferExitWarehouseCatalogRoute extends _i145.PageRouteInfo<void> {
  const TransferExitWarehouseCatalogRoute({List<_i145.PageRouteInfo>? children})
    : super(TransferExitWarehouseCatalogRoute.name, initialChildren: children);

  static const String name = 'TransferExitWarehouseCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i132.TransferExitWarehouseCatalogScreen();
    },
  );
}

/// generated route for
/// [_i133.TransferExitWarehouseDocumentDetailsScreen]
class TransferExitWarehouseDocumentDetailsRoute
    extends _i145.PageRouteInfo<TransferExitWarehouseDocumentDetailsRouteArgs> {
  TransferExitWarehouseDocumentDetailsRoute({
    required _i194.TransferExitWarehouseHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         TransferExitWarehouseDocumentDetailsRoute.name,
         args: TransferExitWarehouseDocumentDetailsRouteArgs(
           data: data,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'TransferExitWarehouseDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TransferExitWarehouseDocumentDetailsRouteArgs>();
      return _i133.TransferExitWarehouseDocumentDetailsScreen(
        args.data,
        key: args.key,
      );
    },
  );
}

class TransferExitWarehouseDocumentDetailsRouteArgs {
  const TransferExitWarehouseDocumentDetailsRouteArgs({
    required this.data,
    this.key,
  });

  final _i194.TransferExitWarehouseHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'TransferExitWarehouseDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TransferExitWarehouseDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i134.TransferExitWarehouseDocumentsScreen]
class TransferExitWarehouseDocumentsRoute
    extends _i145.PageRouteInfo<TransferExitWarehouseDocumentsRouteArgs> {
  TransferExitWarehouseDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         TransferExitWarehouseDocumentsRoute.name,
         args: TransferExitWarehouseDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'TransferExitWarehouseDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TransferExitWarehouseDocumentsRouteArgs>();
      return _i134.TransferExitWarehouseDocumentsScreen(
        args.title,
        key: args.key,
      );
    },
  );
}

class TransferExitWarehouseDocumentsRouteArgs {
  const TransferExitWarehouseDocumentsRouteArgs({
    required this.title,
    this.key,
  });

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'TransferExitWarehouseDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TransferExitWarehouseDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i135.TransferExitWarehouseFormScreen]
class TransferExitWarehouseFormRoute
    extends _i145.PageRouteInfo<TransferExitWarehouseFormRouteArgs> {
  TransferExitWarehouseFormRoute({
    _i146.Key? key,
    required _i195.TransferExitWarehouseFormState state,
    bool qtyReadOnly = false,
    bool warnAccepted = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         TransferExitWarehouseFormRoute.name,
         args: TransferExitWarehouseFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
           warnAccepted: warnAccepted,
         ),
         initialChildren: children,
       );

  static const String name = 'TransferExitWarehouseFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TransferExitWarehouseFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i135.TransferExitWarehouseFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
          warnAccepted: args.warnAccepted,
        ),
      );
    },
  );
}

class TransferExitWarehouseFormRouteArgs {
  const TransferExitWarehouseFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
    this.warnAccepted = false,
  });

  final _i146.Key? key;

  final _i195.TransferExitWarehouseFormState state;

  final bool qtyReadOnly;

  final bool warnAccepted;

  @override
  String toString() {
    return 'TransferExitWarehouseFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly, warnAccepted: $warnAccepted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TransferExitWarehouseFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly &&
        warnAccepted == other.warnAccepted;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      state.hashCode ^
      qtyReadOnly.hashCode ^
      warnAccepted.hashCode;
}

/// generated route for
/// [_i136.TransferExitWarehouseMainScreen]
class TransferExitWarehouseMainRoute extends _i145.PageRouteInfo<void> {
  const TransferExitWarehouseMainRoute({List<_i145.PageRouteInfo>? children})
    : super(TransferExitWarehouseMainRoute.name, initialChildren: children);

  static const String name = 'TransferExitWarehouseMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i136.TransferExitWarehouseMainScreen();
    },
  );
}

/// generated route for
/// [_i137.UnitsDefinitionScreen]
class UnitsDefinitionRoute extends _i145.PageRouteInfo<void> {
  const UnitsDefinitionRoute({List<_i145.PageRouteInfo>? children})
    : super(UnitsDefinitionRoute.name, initialChildren: children);

  static const String name = 'UnitsDefinitionRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i137.UnitsDefinitionScreen();
    },
  );
}

/// generated route for
/// [_i138.VerifyEmailCodeScreen]
class VerifyEmailCodeRoute
    extends _i145.PageRouteInfo<VerifyEmailCodeRouteArgs> {
  VerifyEmailCodeRoute({
    _i146.Key? key,
    required String email,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         VerifyEmailCodeRoute.name,
         args: VerifyEmailCodeRouteArgs(key: key, email: email),
         initialChildren: children,
       );

  static const String name = 'VerifyEmailCodeRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<VerifyEmailCodeRouteArgs>();
      return _i138.VerifyEmailCodeScreen(key: args.key, email: args.email);
    },
  );
}

class VerifyEmailCodeRouteArgs {
  const VerifyEmailCodeRouteArgs({this.key, required this.email});

  final _i146.Key? key;

  final String email;

  @override
  String toString() {
    return 'VerifyEmailCodeRouteArgs{key: $key, email: $email}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! VerifyEmailCodeRouteArgs) return false;
    return key == other.key && email == other.email;
  }

  @override
  int get hashCode => key.hashCode ^ email.hashCode;
}

/// generated route for
/// [_i139.WarehouseDefinitionsScreen]
class WarehouseDefinitionsRoute extends _i145.PageRouteInfo<void> {
  const WarehouseDefinitionsRoute({List<_i145.PageRouteInfo>? children})
    : super(WarehouseDefinitionsRoute.name, initialChildren: children);

  static const String name = 'WarehouseDefinitionsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i139.WarehouseDefinitionsScreen();
    },
  );
}

/// generated route for
/// [_i140.WarehouseEntryCatalogScreen]
class WarehouseEntryCatalogRoute extends _i145.PageRouteInfo<void> {
  const WarehouseEntryCatalogRoute({List<_i145.PageRouteInfo>? children})
    : super(WarehouseEntryCatalogRoute.name, initialChildren: children);

  static const String name = 'WarehouseEntryCatalogRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i140.WarehouseEntryCatalogScreen();
    },
  );
}

/// generated route for
/// [_i141.WarehouseEntryDocumentDetailsScreen]
class WarehouseEntryDocumentDetailsRoute
    extends _i145.PageRouteInfo<WarehouseEntryDocumentDetailsRouteArgs> {
  WarehouseEntryDocumentDetailsRoute({
    required _i152.WarehouseEntryHeaderDetailsVm data,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         WarehouseEntryDocumentDetailsRoute.name,
         args: WarehouseEntryDocumentDetailsRouteArgs(data: data, key: key),
         initialChildren: children,
       );

  static const String name = 'WarehouseEntryDocumentDetailsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WarehouseEntryDocumentDetailsRouteArgs>();
      return _i141.WarehouseEntryDocumentDetailsScreen(
        args.data,
        key: args.key,
      );
    },
  );
}

class WarehouseEntryDocumentDetailsRouteArgs {
  const WarehouseEntryDocumentDetailsRouteArgs({required this.data, this.key});

  final _i152.WarehouseEntryHeaderDetailsVm data;

  final _i146.Key? key;

  @override
  String toString() {
    return 'WarehouseEntryDocumentDetailsRouteArgs{data: $data, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WarehouseEntryDocumentDetailsRouteArgs) return false;
    return data == other.data && key == other.key;
  }

  @override
  int get hashCode => data.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i142.WarehouseEntryDocumentsScreen]
class WarehouseEntryDocumentsRoute
    extends _i145.PageRouteInfo<WarehouseEntryDocumentsRouteArgs> {
  WarehouseEntryDocumentsRoute({
    required String title,
    _i146.Key? key,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         WarehouseEntryDocumentsRoute.name,
         args: WarehouseEntryDocumentsRouteArgs(title: title, key: key),
         initialChildren: children,
       );

  static const String name = 'WarehouseEntryDocumentsRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WarehouseEntryDocumentsRouteArgs>();
      return _i142.WarehouseEntryDocumentsScreen(args.title, key: args.key);
    },
  );
}

class WarehouseEntryDocumentsRouteArgs {
  const WarehouseEntryDocumentsRouteArgs({required this.title, this.key});

  final String title;

  final _i146.Key? key;

  @override
  String toString() {
    return 'WarehouseEntryDocumentsRouteArgs{title: $title, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WarehouseEntryDocumentsRouteArgs) return false;
    return title == other.title && key == other.key;
  }

  @override
  int get hashCode => title.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i143.WarehouseEntryFormScreen]
class WarehouseEntryFormRoute
    extends _i145.PageRouteInfo<WarehouseEntryFormRouteArgs> {
  WarehouseEntryFormRoute({
    _i146.Key? key,
    required _i196.WarehouseEntryFormState state,
    bool qtyReadOnly = false,
    List<_i145.PageRouteInfo>? children,
  }) : super(
         WarehouseEntryFormRoute.name,
         args: WarehouseEntryFormRouteArgs(
           key: key,
           state: state,
           qtyReadOnly: qtyReadOnly,
         ),
         initialChildren: children,
       );

  static const String name = 'WarehouseEntryFormRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WarehouseEntryFormRouteArgs>();
      return _i145.WrappedRoute(
        child: _i143.WarehouseEntryFormScreen(
          key: args.key,
          state: args.state,
          qtyReadOnly: args.qtyReadOnly,
        ),
      );
    },
  );
}

class WarehouseEntryFormRouteArgs {
  const WarehouseEntryFormRouteArgs({
    this.key,
    required this.state,
    this.qtyReadOnly = false,
  });

  final _i146.Key? key;

  final _i196.WarehouseEntryFormState state;

  final bool qtyReadOnly;

  @override
  String toString() {
    return 'WarehouseEntryFormRouteArgs{key: $key, state: $state, qtyReadOnly: $qtyReadOnly}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WarehouseEntryFormRouteArgs) return false;
    return key == other.key &&
        state == other.state &&
        qtyReadOnly == other.qtyReadOnly;
  }

  @override
  int get hashCode => key.hashCode ^ state.hashCode ^ qtyReadOnly.hashCode;
}

/// generated route for
/// [_i144.WarehouseEntryMainScreen]
class WarehouseEntryMainRoute extends _i145.PageRouteInfo<void> {
  const WarehouseEntryMainRoute({List<_i145.PageRouteInfo>? children})
    : super(WarehouseEntryMainRoute.name, initialChildren: children);

  static const String name = 'WarehouseEntryMainRoute';

  static _i145.PageInfo page = _i145.PageInfo(
    name,
    builder: (data) {
      return const _i144.WarehouseEntryMainScreen();
    },
  );
}
