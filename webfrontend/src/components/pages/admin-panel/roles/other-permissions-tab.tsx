"use client";

import { useState, useCallback, memo } from "react";
import Checkbox from "../../../ui/check-box/check-box";
import { PermissionState } from "@/types/api/admin-panel/roles";

const permissionsList = [
  { key: "approveCloseOrdersReceived", label: "Approve or close orders received" },
  { key: "approveCloseOrdersPlaced", label: "Approve or close orders placed" },
  { key: "approveClosePurchaseRequisitions", label: "Approve or close purchase requisitions" },
  { key: "approveCloseSalesOffers", label: "Approve or close sales offers" },
  { key: "approveCloseWorkOrders", label: "Approve or close work orders" },
  { key: "approveCloseProductionRequests", label: "Approve or close production requests" },
  { key: "convertSalesWaybillsToInvoices", label: "Can convert sales waybills into invoices" },
  { key: "convertPurchaseWaybillsToInvoices", label: "Can convert purchase waybills into invoices" },
];

const OtherPermissionsTab = () => {
  const [permissions, setPermissions] = useState<PermissionState>({
    approveCloseOrdersReceived: true,
    approveCloseOrdersPlaced: true,
    approveClosePurchaseRequisitions: true,
    approveCloseSalesOffers: true,
    approveCloseWorkOrders: true,
    approveCloseProductionRequests: true,
    convertSalesWaybillsToInvoices: true,
    convertPurchaseWaybillsToInvoices: true,
  });

  const handlePermissionChange = useCallback((key: string, checked: boolean) => {setPermissions((prev) => ({ ...prev, [key]: checked }))}, []);

  return (
    <div className="border border-gray-200 rounded-lg overflow-hidden py-4 px-4">
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-4">
        {/* left col*/}
        <div className="space-y-2">
          {permissionsList.slice(0, 4).map((permission) => (
            <section
              key={permission.key}
              className="border-b border-gray-200 pb-3 last:border-b-0" >
              <Checkbox
                id={permission.key}
                checked={permissions[permission.key]}
                onChange={(checked) => handlePermissionChange(permission.key, checked)}
                label={permission.label}
                labelSize={{base: "sm", md: "md", lg: "lg"}}
                IconSize={{base: "sm", md: "md", lg: "lg"}}
                inputAndLabelFlex={{base: "flex-row gap-3", md: "flex-row gap-4", lg: "flex-row gap-6"}}
                classes="w-full"
                boxClassName="border-2" />
            </section>
          ))}
        </div>
        {/* right col*/}
        <div className="space-y-2">
          {permissionsList.slice(4).map((permission) => (
            <section
              key={permission.key}
              className="border-b border-gray-200 pb-3 last:border-b-0" >
              <Checkbox
                id={permission.key}
                checked={permissions[permission.key]}
                onChange={(checked) => handlePermissionChange(permission.key, checked)}
                label={permission.label}
                labelSize={{base: "sm", md: "md", lg: "lg"}}
                IconSize={{base: "sm", md: "md", lg: "lg",}}
                inputAndLabelFlex={{base: "flex-row gap-3", md: "flex-row gap-4", lg: "flex-row gap-6"}}
                classes="w-full"
                boxClassName="border-2" />
            </section>
          ))}
        </div>
      </div>
    </div>
  );
}

export default memo(OtherPermissionsTab);