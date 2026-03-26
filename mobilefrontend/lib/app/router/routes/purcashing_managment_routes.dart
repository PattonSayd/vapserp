import 'package:auto_route/auto_route.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/app/router/custom_routers/bottom_router.dart';

List<AutoRoute> purchaseReturnDocumentRoutes() => [
  // Purchase Return Waybill
  AutoRoute(
    page: PurchaseReturnWaybillDocumentsRoute.page,
    path: '/purchase-return-waybill-documents',
  ),
  AutoRoute(
    page: PurchaseReturnWaybillDocumentDetailsRoute.page,
    path: '/purchase-return-waybill-document-details',
  ),
  AutoRoute(
    page: PurchaseReturnWaybillMainRoute.page,
    path: '/purchase-return-waybill-main',
  ),
  BottomRoute(
    page: PurchaseReturnWaybillFormRoute.page,
    path: '/purchase-return-waybill-form',
  ),
  AutoRoute(
    page: PurchaseReturnWaybillCatalogRoute.page,
    path: '/purchase-return-waybill-catalog',
  ),

  // Purchase Waybill
  AutoRoute(
    page: PurchaseWaybillDocumentsRoute.page,
    path: '/purchase-waybill-documents',
  ),
  AutoRoute(
    page: PurchaseWaybillDocumentDetailsRoute.page,
    path: '/purchase-waybill-document-details',
  ),
  AutoRoute(
    page: PurchaseWaybillMainRoute.page,
    path: '/purchase-waybill-main',
  ),
  BottomRoute(
    page: PurchaseWaybillFormRoute.page,
    path: '/purchase-waybill-form',
  ),
  AutoRoute(
    page: PurchaseWaybillCatalogRoute.page,
    path: '/purchase-waybill-catalog',
  ),

  // Given Order
  AutoRoute(
    page: GivenOrderDocumentsRoute.page,
    path: '/given-order-documents',
  ),
  AutoRoute(
    page: GivenOrderDocumentDetailsRoute.page,
    path: '/given-order-document-details',
  ),
  AutoRoute(
    page: GivenOrderMainRoute.page,
    path: '/given-order-main',
  ),
  BottomRoute(
    page: GivenOrderFormRoute.page,
    path: '/given-order-form',
  ),
  AutoRoute(
    page: GivenOrderCatalogRoute.page,
    path: '/given-order-catalog',
  ),

  // Purchase Offer
  AutoRoute(
    page: PurchaseOfferDocumentsRoute.page,
    path: '/purchase-offer-documents',
  ),
  AutoRoute(
    page: PurchaseOfferDocumentDetailsRoute.page,
    path: '/purchase-offer-document-details',
  ),
  AutoRoute(
    page: PurchaseOfferMainRoute.page,
    path: '/purchase-offer-main',
  ),
  BottomRoute(
    page: PurchaseOfferFormRoute.page,
    path: '/purchase-offer-form',
  ),
  AutoRoute(
    page: PurchaseOfferCatalogRoute.page,
    path: '/purchase-offer-catalog',
  ),

  // Purchase Request
  AutoRoute(
    page: PurchaseRequestDocumentsRoute.page,
    path: '/purchase-request-documents',
  ),
  AutoRoute(
    page: PurchaseRequestDocumentDetailsRoute.page,
    path: '/purchase-request-document-details',
  ),
  AutoRoute(
    page: PurchaseRequestMainRoute.page,
    path: '/purchase-request-main',
  ),
  BottomRoute(
    page: PurchaseRequestFormRoute.page,
    path: '/purchase-request-form',
  ),
  AutoRoute(
    page: PurchaseRequestCatalogRoute.page,
    path: '/purchase-request-catalog',
  ),

  // Helper documents
  BottomRoute(
    page: ServiceBaseFormRoute.page,
    path: '/service-base-form',
  ),
  BottomRoute(
    page: ExpenseBaseFormRoute.page,
    path: '/Expense-base-form',
  ),
  BottomRoute(
    page: FixedAssetBaseFormRoute.page,
    path: '/fixed-asset-base-form',
  ),
];
