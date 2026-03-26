import 'package:animations/animations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/app/router/custom_routers/bottom_router.dart';

List<AutoRoute> stockDefinitionRoutes() => [
  // Product and related definitions
  //
  AutoRoute(
    page: ProductsRoute.page,
    path: '/products',
  ),
  AutoRoute(
    page: ProductDefinitionRoute.page,
    path: '/product-definition',
  ),
  AutoRoute(
    page: ProductGroupsDefRoute.page,
    path: '/product-groups-def',
  ),
  AutoRoute(
    page: ProductParametersDefRoute.page,
    path: '/product-parameters-def',
  ),
  AutoRoute(
    page: ProductUnitsDefRoute.page,
    path: '/product-units-def',
  ),
  AutoRoute(
    page: ProductBarcodesDefRoute.page,
    path: '/product-barcodes-def',
  ),
  AutoRoute(
    page: ProductWarehousesDefRoute.page,
    path: '/product-warehouses-def',
  ),
  AutoRoute(
    page: ProductPricesDefRoute.page,
    path: '/product-prices-def',
  ),

  // Stock definitions
  //
  AutoRoute(
    page: MainGroupCardsRoute.page,
    path: '/main-group-cards',
    // initial: true,
  ),
  AutoRoute(
    page: SubgroupCardsRoute.page,
    path: '/subgroups-cards',
  ),
  AutoRoute(
    page: ManufacturerCardsRoute.page,
    path: '/manufacturers-cards',
  ),
  AutoRoute(
    page: CategoryCardsRoute.page,
    path: '/category-cards',
  ),
  AutoRoute(
    page: BrandCardsRoute.page,
    path: '/brands-definition',
  ),
  AutoRoute(
    page: ColorDefinitionsRoute.page,
    path: '/color-definitions',
  ),
  AutoRoute(
    page: ColorGroupsDefinitionRoute.page,
    path: '/color-groups-definition',
  ),

  AutoRoute(
    page: ColorGroupsDefExplRoute.page,
    path: '/color-groups-def_expl',
  ),
  AutoRoute(
    page: SizeGroupsDefinitionRoute.page,
    path: '/size-groups-definition',
  ),
  AutoRoute(
    page: UnitsDefinitionRoute.page,
    path: '/unis-definition',
  ),
  AutoRoute(
    page: BarcodeDefinitionRoute.page,
    path: '/barcode-definition',
  ),
  CustomRoute(
    page: BarcodeScannerRoute.page,
    path: '/barcode-scanner',
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return SharedAxisTransition(
        transitionType: SharedAxisTransitionType.vertical,
        animation: animation,
        secondaryAnimation: secondaryAnimation,
        child: child,
      );
    },
  ),
  AutoRoute(
    page: ShelfCardsRoute.page,
    path: '/shelf-cards',
  ),
  AutoRoute(
    page: WarehouseDefinitionsRoute.page,
    path: '/warehouse-definitions',
  ),
  AutoRoute(
    page: PriceDefinitionsRoute.page,
    path: '/price-definitions',
  ),
];

List<AutoRoute> stockDocumentRoutes() => [
  // Warehouse Entry Documents
  //
  AutoRoute(
    page: WarehouseEntryDocumentsRoute.page,
    path: '/warehouse-entry-documents',
  ),
  AutoRoute(
    page: WarehouseEntryDocumentDetailsRoute.page,
    path: '/warehouse-entry-document-details',
  ),
  AutoRoute(
    page: WarehouseEntryMainRoute.page,
    path: '/warehouse-entry-main',
  ),
  AutoRoute(
    page: WarehouseEntryCatalogRoute.page,
    path: '/warehouse-entry-catalog',
  ),
  BottomRoute(
    page: WarehouseEntryFormRoute.page,
    path: '/warehouse-entry-form',
  ),

  // Count Entry Warehouse Documents
  //
  AutoRoute(
    page: CountEntryWarehouseDocumentsRoute.page,
    path: '/count-entry-warehouse-documents',
  ),
  AutoRoute(
    page: CountEntryWarehouseDocumentDetailsRoute.page,
    path: '/count-entry-warehouse-document-details',
  ),
  AutoRoute(
    page: CountEntryWarehouseMainRoute.page,
    path: '/count-entry-warehouse-main',
  ),
  AutoRoute(
    page: CountEntryWarehouseCatalogRoute.page,
    path: '/count-entry-warehouse-catalog',
  ),
  BottomRoute(
    page: CountEntryWarehouseFormRoute.page,
    path: '/count-entry-warehouse-form',
  ),

  // Transfer Exit Warehouse Documents
  //
  AutoRoute(
    page: TransferExitWarehouseDocumentsRoute.page,
    path: '/transfer-exit-warehouse-documents',
  ),
  AutoRoute(
    page: TransferExitWarehouseDocumentDetailsRoute.page,
    path: '/transfer-exit-warehouse-document-details',
  ),
  AutoRoute(
    page: TransferExitWarehouseMainRoute.page,
    path: '/transfer-exit-warehouse-main',
  ),
  AutoRoute(
    page: TransferExitWarehouseCatalogRoute.page,
    path: '/transfer-exit-warehouse-catalog',
  ),
  BottomRoute(
    page: TransferExitWarehouseFormRoute.page,
    path: '/transfer-exit-warehouse-form',
  ),

  // Count Exit Warehouse Documents
  //
  AutoRoute(
    page: CountExitWarehouseDocumentsRoute.page,
    path: '/count-exit-warehouse-documents',
  ),
  AutoRoute(
    page: CountExitWarehouseDocumentDetailsRoute.page,
    path: '/count-exit-warehouse-document-details',
  ),
  AutoRoute(
    page: CountExitWarehouseMainRoute.page,
    path: '/count-exit-warehouse-main',
  ),
  AutoRoute(
    page: CountExitWarehouseCatalogRoute.page,
    path: '/count-exit-warehouse-catalog',
  ),
  BottomRoute(
    page: CountExitWarehouseFormRoute.page,
    path: '/count-exit-warehouse-form',
  ),

  // Consumable Exit Warehouse Documents
  //
  AutoRoute(
    page: ConsumableExitWarehouseDocumentsRoute.page,
    path: '/consumable-exit-warehouse-documents',
  ),
  AutoRoute(
    page: ConsumableExitWarehouseDocumentDetailsRoute.page,
    path: '/consumable-exit-warehouse-document-details',
  ),
  AutoRoute(
    page: ConsumableExitWarehouseMainRoute.page,
    path: '/consumable-exit-warehouse-main',
  ),
  AutoRoute(
    page: ConsumableExitWarehouseCatalogRoute.page,
    path: '/consumable-exit-warehouse-catalog',
  ),
  BottomRoute(
    page: ConsumableExitWarehouseFormRoute.page,
    path: '/consumable-exit-warehouse-form',
  ),

  // Inter Warehouse Transfer Documents
  //
  AutoRoute(
    page: InterWarehouseTransferDocumentsRoute.page,
    path: '/inter-warehouse-transfer-documents',
  ),
  AutoRoute(
    page: InterWarehouseTransferDocumentDetailsRoute.page,
    path: '/inter-warehouse-transfer-document-details',
  ),
  AutoRoute(
    page: InterWarehouseTransferMainRoute.page,
    path: '/inter-warehouse-transfer-main',
  ),
  AutoRoute(
    page: InterWarehouseTransferCatalogRoute.page,
    path: '/inter-warehouse-transfer-catalog',
  ),
  BottomRoute(
    page: InterWarehouseTransferFormRoute.page,
    path: '/inter-warehouse-transfer-form',
  ),

  // Inter Warehouse Shipping Documents
  //
  AutoRoute(
    page: InterWarehouseShippingDocumentsRoute.page,
    path: '/inter-warehouse-shipping-documents',
  ),
  AutoRoute(
    page: InterWarehouseShippingDocumentDetailsRoute.page,
    path: '/inter-warehouse-shipping-document-details',
  ),
  AutoRoute(
    page: InterWarehouseShippingMainRoute.page,
    path: '/inter-warehouse-shipping-main',
  ),
  AutoRoute(
    page: InterWarehouseShippingCatalogRoute.page,
    path: '/inter-warehouse-shipping-catalog',
  ),
  BottomRoute(
    page: InterWarehouseShippingFormRoute.page,
    path: '/inter-warehouse-shipping-form',
  ),

  // Inter Warehouse Order Documents
  //
  AutoRoute(
    page: InterWarehouseOrderDocumentsRoute.page,
    path: '/inter-warehouse-order-documents',
  ),
  AutoRoute(
    page: InterWarehouseOrderDocumentDetailsRoute.page,
    path: '/inter-warehouse-order-document-details',
  ),
  AutoRoute(
    page: InterWarehouseOrderMainRoute.page,
    path: '/inter-warehouse-order-main',
  ),
  AutoRoute(
    page: InterWarehouseOrderCatalogRoute.page,
    path: '/inter-warehouse-order-catalog',
  ),
  BottomRoute(
    page: InterWarehouseOrderFormRoute.page,
    path: '/inter-warehouse-order-form',
  ),

  // Counting Results Slip Documents
  //
  AutoRoute(
    page: CountingResultsSlipDocumentsRoute.page,
    path: '/counting-results-slip-documents',
  ),
  AutoRoute(
    page: CountingResultsSlipDocumentDetailsRoute.page,
    path: '/counting-results-slip-document-details',
  ),
  AutoRoute(
    page: CountingResultsSlipMainRoute.page,
    path: '/counting-results-slip-main',
  ),
  AutoRoute(
    page: CountingResultsSlipCatalogRoute.page,
    path: '/counting-results-slip-catalog',
  ),
  BottomRoute(
    page: CountingResultsSlipFormRoute.page,
    path: '/counting-results-slip-form',
  ),

  // Product Transfer Slip Documents
  //
  AutoRoute(
    page: ProductTransferSlipDocumentsRoute.page,
    path: '/product-transfer-slip-documents',
  ),
  AutoRoute(
    page: ProductTransferSlipDocumentDetailsRoute.page,
    path: '/product-transfer-slip-document-details',
  ),
  AutoRoute(
    page: ProductTransferSlipMainRoute.page,
    path: '/product-transfer-slip-main',
  ),
  AutoRoute(
    page: ProductTransferSlipCatalogRoute.page,
    path: '/product-transfer-slip-catalog',
  ),
  BottomRoute(
    page: ProductTransferSlipFormRoute.page,
    path: '/product-transfer-slip-form',
  ),
];
