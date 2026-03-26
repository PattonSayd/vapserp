"use client";

import { useModuleTabs } from "@/store/module-tabs";
import StockTable from "@/components/common/tables/stock-table";

const TenantsList = () => {
  const { addTab, setActiveTab } = useModuleTabs((state) => state);

  const create_tab = {
    id: "CREATE_ORGANIZATION",
    icon: "DEFINITION_CARDS",
    displayName: "Create Organization",
    name: "CREATE_ORGANIZATION",
  };

  return (
    <div>
      <StockTable
        onAddClick={() => {
          addTab(create_tab);
          setActiveTab(create_tab);
        }}
      />
    </div>
  );
};

export default TenantsList;
