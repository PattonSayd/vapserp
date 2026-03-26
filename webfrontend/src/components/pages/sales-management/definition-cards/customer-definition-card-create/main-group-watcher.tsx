import { useEffect } from "react";
import { useFormikContext } from "formik";
import { IProductCreateValues } from "@/types/api/stock-management/product-definition-card";
import { IProps } from "@/types/api/sales-management/definition-cards/customer-definition-card";

const MainGroupWatcher: React.FC<IProps> = ({ setSubGroupFilters }) => {
  const { values } = useFormikContext<IProductCreateValues>();

  useEffect(() => {
    if (values.mainGroupId) {
      setSubGroupFilters([{ column: "mainGroup.id", value: values.mainGroupId, operator: "EQUAL" }]);
    }
  }, [values.mainGroupId, setSubGroupFilters]);
  return null; 
};

export default MainGroupWatcher;