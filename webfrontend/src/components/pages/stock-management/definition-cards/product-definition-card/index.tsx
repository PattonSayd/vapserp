"use client";
import React from "react";
import { useModuleTabs } from "@/store/module-tabs";
import StockTable from "@/components/common/tables/stock-table";

const ProductDefinitionCard: React.FC = () => {
  const { addTab, setActiveTab } = useModuleTabs((state) => state);

  const create_tab = {
    id: "PRODUCT_DEFINITION_CARD",
    icon: "DEFINITION_CARDS",
    displayName: "Create Product",
    name: "PRODUCT_DEFINITION_CARD_CREATE",
  };

  return (
    <StockTable
      onAddClick={() => {
        addTab(create_tab);
        setActiveTab(create_tab);
      }}
    />
  );
};

export default ProductDefinitionCard;
