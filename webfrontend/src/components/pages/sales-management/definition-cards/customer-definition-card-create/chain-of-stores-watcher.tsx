import { useEffect } from "react";
import { useFormikContext } from "formik";
import { ChainOfStoresWatcherProps, ICustomerCreateValues } from "@/types/api/sales-management/definition-cards/customer-definition-card";

const ChainOfStoresWatcher = ({ activeTab, setActiveTab }: ChainOfStoresWatcherProps) => {
  const { values } = useFormikContext<ICustomerCreateValues>();

  useEffect(() => {
    if (!values.chainOfStores && activeTab === 2) {
      setActiveTab(0);
    }
  }, [values.chainOfStores, activeTab, setActiveTab]);
  
  return null;
}

export default ChainOfStoresWatcher;