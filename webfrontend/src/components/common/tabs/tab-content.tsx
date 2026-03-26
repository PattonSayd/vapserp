import dynamic from "next/dynamic";
import React, { useRef } from "react";
import { ITabContentProps } from "@/types/common/tabs";

const tabComponentMap: Record<string, React.ComponentType | null> = {
  PRODUCT_DEFINITION_CARD: dynamic(() => import("@/components/pages/stock-management/definition-cards/product-definition-card")),
  PRODUCT_DEFINITION_CARD_CREATE: dynamic( () => import( "@/components/pages/stock-management/definition-cards/product-definition-card-create" )),

  MAIN_GROUP_DEFINITION_CARD: dynamic( () => import("@/components/pages/stock-management/definition-cards/main-group-definition-card") ),
  MANUFACTURER_DEFINITION_CARD: dynamic( () => import("@/components/pages/stock-management/definition-cards/manufacturer-definition-card") ),
  
  COLOR_DEFINITION_CARD: dynamic(() => import("@/components/pages/stock-management/definition-cards/color-definition-card")),
  COLOR_GROUP_DEFINITION_CARD: dynamic( () => import("@/components/pages/stock-management/definition-cards/color-group-definition-card") ),
  COLOR_GROUP_DETAILS_CARD: dynamic(() => import("@/components/pages/stock-management/definition-cards/color-group-detail-card")),
  
  SIZE_DEFINITION_CARD: dynamic(() => import("@/components/pages/stock-management/definition-cards/size-definition-card")),
  SIZE_GROUP_CARD: dynamic( () => import("@/components/pages/stock-management/definition-cards/size-group-definition-card") ),
  SIZE_GROUP_DETAIL_CARD: dynamic(() => import("@/components/pages/stock-management/definition-cards/size-group-detail-card")),
  
  CATEGORY_DEFINITION_CARD: dynamic(() => import("@/components/pages/stock-management/definition-cards/category-definition-card")),
  
  BRAND_MODEL_DEFINITION_CARD: dynamic( () => import("@/components/pages/stock-management/definition-cards/brand-model-definition-card") ),
  
  SUB_GROUP_DEFINITION_CARD: dynamic( () => import("@/components/pages/stock-management/definition-cards/sub-group-definition-card") ),
  
  UNIT_DEFINITION_CARD: dynamic(() => import("@/components/pages/stock-management/definition-cards/unit-definition-card")),
  
  BARCODE_DEFINITION_CARD: dynamic(() => import("@/components/pages/stock-management/definition-cards/barcode-definition-card")),
  
  SHELF_DEFINITION_CARD: dynamic(() => import("@/components/pages/stock-management/definition-cards/shelf-definition-card")),
  
  WAREHOUSE_DEFINITION_CARD: dynamic(() => import("@/components/pages/stock-management/definition-cards/warehouse-definition-card")), 
  
  PRICE_LIST_DEFINITION_CARD: dynamic(() => import("@/components/pages/stock-management/definition-cards/price-list-definition-card")),

  ROLE_DEFINITION_CARD: dynamic(() => import("@/components/pages/admin-panel/roles/roles-lists")),
  CREATE_ROLE_CARD: dynamic(() => import("@/components/pages/admin-panel/roles/create-role")),
  USER_DEFINITION_CARD: dynamic(() => import("@/components/pages/admin-panel/users/users-lists")),
  USER_CREATE_CARD: dynamic(() => import("@/components/pages/admin-panel/users/create-user")),

  // SALES MANAGEMENT ROUTES STARTS HERE
  CUSTOMER_DEFINITION_CARD: dynamic(() => import("@/components/pages/sales-management/definition-cards/customer-definition-card")),
  CUSTOMER_DEFINITION_CARD_CREATE: dynamic( () => import( "@/components/pages/sales-management/definition-cards/customer-definition-card-create" )),
  CUSTOMER_MAIN_GROUP_DEFINITION_CARD: dynamic( () => import("@/components/pages/sales-management/definition-cards/customer-main-group-definition-card") ),
  CUSTOMER_SUB_GROUP_DEFINITION_CARD: dynamic( () => import("@/components/pages/sales-management/definition-cards/customer-sub-group-definition-card") ),
  STORE_BRANCH_DEFINITION_CARD:dynamic( () => import("@/components/pages/sales-management/definition-cards/store-branch-definition-card") ),
  RESPONSIBILITY_CENTER_DEFINITION_CARD: dynamic( () => import("@/components/pages/sales-management/definition-cards/responsibility-center-definition-card") ),
  AREA_DEFINITION_CARD: dynamic( () => import("@/components/pages/sales-management/definition-cards/area-definition-card") ),
  ADDRESS_DEFINITION_CARD: dynamic( () => import("@/components/pages/sales-management/definition-cards/address-definition-card") ),
  // SALES MANAGEMENT ROUTES FINISH HERE 
  
  //SERVICE & EXPENSE MANAGEMENT ROUTES STARTS HERE
  SERVICE_DEFINITION_CARD: dynamic(() => import("@/components/pages/service-expense-management/definition-cards/service-definition-card")),
  EXPENSE_DEFINITION_CARD: dynamic(() => import("@/components/pages/service-expense-management/definition-cards/expense-definition-card")),
  SERVICE_MAIN_GROUP_CARD: dynamic(() => import("@/components/pages/service-expense-management/definition-cards/service-main-group-definition-card")),
  SERVICE_SUB_GROUP_CARD: dynamic(() => import("@/components/pages/service-expense-management/definition-cards/service-sub-group-definition-card")),
  EXPENSE_MAIN_GROUP_CARD: dynamic(() => import("@/components/pages/service-expense-management/definition-cards/expense-main-group-definition-card")),
  EXPENSE_SUB_GROUP_CARD: dynamic(() => import("@/components/pages/service-expense-management/definition-cards/expense-sub-group-definition-card")),
  
  //SERVICE & EXPENSE MANAGEMENT ROUTES FINISH HERE
  ORGANIZATION_PARAMETERS: dynamic(() => import("@/components/pages/settings/definition-cards/organization-parameters")),

  // DOCUMENTS ROUTES STARTS HERE
  TRANSFER_ENTRY_WAREHOUSE_DOCUMENT: dynamic(() => import("@/components/pages/stock-management/documents/transfer-entry-warehouse-document")),
  TRANSFER_ENTRY_WAREHOUSE_DOCUMENT_CREATE: dynamic(() => import("@/components/pages/stock-management/documents/transfer-entry-warehouse-document-create")),
  COUNT_ENTRY_WAREHOUSE_DOCUMENT:dynamic(() => import("@/components/pages/stock-management/documents/count-entry-warehouse")),
  TRANSFER_EXIT_WAREHOUSE_DOCUMENT: dynamic(() => import("@/components/pages/stock-management/documents/transfer-exit-warehouse")),
  COUNT_EXIT_WAREHOUSE_DOCUMENT: dynamic(() => import("@/components/pages/stock-management/documents/count-exit-warehouse")),
  CONSUMABLE_EXIT_WAREHOUSE_DOCUMENT: dynamic(() => import("@/components/pages/stock-management/documents/consumable-exit-warehouse")),
  INTER_WAREHOUSE_TRANSFER_DOCUMENT: dynamic(() => import("@/components/pages/stock-management/documents/inter-warehouse-transfer")),
  INTER_WAREHOUSE_SHIPPING_DOCUMENT: dynamic(() => import("@/components/pages/stock-management/documents/inter-warehouse-shipping")),
  INTER_WAREHOUSE_ORDER_DOCUMENT: dynamic(() => import("@/components/pages/stock-management/documents/inter-warehouse-order")),
  PRODUCT_TRANSFER_SLIP_DOCUMENT: dynamic(() => import("@/components/pages/stock-management/documents/product-transfer-slip")),
  // DOCUMENTS ROUTES FINISH HERE

  };

const TabContent: React.FC<ITabContentProps> = ({ tabKey }) => {
  const cache = useRef<Record<string, React.ReactNode>>({});

  if (!cache.current[tabKey]) {
    const Component = tabComponentMap[tabKey];
    cache.current[tabKey] = Component ? (
      <Component />
    ) : (
      <div>Seçilmiş tab üçün komponent tapılmadı.</div>
    );
  }

  return (
    <>
      {Object.entries(cache.current).map(([key, node]) => (
        <div key={key} hidden={key !== tabKey}>
          {node}
        </div>
      ))}
    </>
  );
};

export default TabContent;
