import { useEffect } from "react";
import { useFormikContext } from "formik";
import { IProps } from "@/types/api/sales-management/definition-cards/customer-definition-card";
import { IExpenseCreateValues } from "@/types/api/service-expence-management/definition-cards/expense-definition-card";

const MainGroupWatcher: React.FC<IProps> = ({ setSubGroupFilters }) => {
  const { values } = useFormikContext<IExpenseCreateValues>();
  useEffect(() => {
    if (values.mainGroupId) {
      setSubGroupFilters([{ column: "mainGroupId", value: values.mainGroupId, operator: "EQUAL" }]);
    }
  }, [values.mainGroupId, setSubGroupFilters]);
  
  return null; 
};
export default MainGroupWatcher;