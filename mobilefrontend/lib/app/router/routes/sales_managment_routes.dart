import 'package:auto_route/auto_route.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/app/router/custom_routers/bottom_router.dart';

List<AutoRoute> salesDocumentRoutes() => [
  // Sale Waybill
  AutoRoute(
    page: SaleWaybillDocumentsRoute.page,
    path: '/sale-waybill-documents',
  ),
  AutoRoute(
    page: SaleWaybillDocumentDetailsRoute.page,
    path: '/sale-waybill-document-details',
  ),
  AutoRoute(
    page: SaleWaybillMainRoute.page,
    path: '/sale-waybill-main',
  ),
  BottomRoute(
    page: SaleWaybillFormRoute.page,
    path: '/sale-waybill-form',
  ),
  AutoRoute(
    page: SaleWaybillCatalogRoute.page,
    path: '/sale-waybill-catalog',
  ),

  // Sale Return Waybill
  AutoRoute(
    page: SaleReturnWaybillDocumentsRoute.page,
    path: '/sale-return-waybill-documents',
  ),
  AutoRoute(
    page: SaleReturnWaybillDocumentDetailsRoute.page,
    path: '/sale-return-waybill-document-details',
  ),
  AutoRoute(
    page: SaleReturnWaybillMainRoute.page,
    path: '/sale-return-waybill-main',
  ),
  BottomRoute(
    page: SaleReturnWaybillFormRoute.page,
    path: '/sale-return-waybill-form',
  ),
  AutoRoute(
    page: SaleReturnWaybillCatalogRoute.page,
    path: '/sale-return-waybill-catalog',
  ),

  // Received Order
  AutoRoute(
    page: ReceivedOrderDocumentsRoute.page,
    path: '/received-order-documents',
  ),
  AutoRoute(
    page: ReceivedOrderDocumentDetailsRoute.page,
    path: '/received-order-document-details',
  ),
  AutoRoute(
    page: ReceivedOrderMainRoute.page,
    path: '/received-order-main',
  ),
  BottomRoute(
    page: ReceivedOrderFormRoute.page,
    path: '/received-order-form',
  ),
  AutoRoute(
    page: ReceivedOrderCatalogRoute.page,
    path: '/received-order-catalog',
  ),

  // Helper documents
  BottomRoute(
    page: ServiceFormRoute.page,
    path: '/service-form',
  ),
  BottomRoute(
    page: ExpenseFormRoute.page,
    path: '/Expense-form',
  ),
  BottomRoute(
    page: FixedAssetFormRoute.page,
    path: '/fixed-asset-form',
  ),

  // Sale Offer
  AutoRoute(
    page: SaleOfferDocumentsRoute.page,
    path: '/sale-offer-documents',
  ),
  AutoRoute(
    page: SaleOfferDocumentDetailsRoute.page,
    path: '/sale-offer-document-details',
  ),
  AutoRoute(
    page: SaleOfferMainRoute.page,
    path: '/sale-offer-main',
  ),
  BottomRoute(
    page: SaleOfferFormRoute.page,
    path: '/sale-offer-form',
  ),
  AutoRoute(
    page: SaleOfferCatalogRoute.page,
    path: '/sale-offer-catalog',
  ),

  // Sale invoice
  AutoRoute(
    page: SaleInvoiceDocumentsRoute.page,
    path: '/sale-invoice-documents',
  ),
  AutoRoute(
    page: SaleInvoiceDocumentDetailsRoute.page,
    path: '/sale-invoice-document-details',
  ),
  AutoRoute(
    page: SaleInvoiceMainRoute.page,
    path: '/sale-invoice-main',
  ),
  BottomRoute(
    page: SaleInvoiceFormRoute.page,
    path: '/sale-invoice-form',
  ),
  AutoRoute(
    page: SaleInvoiceCatalogRoute.page,
    path: '/sale-invoice-catalog',
  ),
];
