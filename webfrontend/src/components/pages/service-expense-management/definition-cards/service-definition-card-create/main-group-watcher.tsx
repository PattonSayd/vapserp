import { useEffect } from "react";
import { useFormikContext } from "formik";
import { IServiceCreateValues } from "@/types/api/service-expence-management/definition-cards/service-definition-card";
import { IProps } from "@/types/api/sales-management/definition-cards/customer-definition-card";
const MainGroupWatcher: React.FC<IProps> = ({ setSubGroupFilters }) => {
  const { values } = useFormikContext<IServiceCreateValues>();
  useEffect(() => {
    if (values.mainGroupId) {
      setSubGroupFilters([{ column: "mainGroupId", value: values.mainGroupId, operator: "EQUAL" }]);
    }
  }, [values.mainGroupId, setSubGroupFilters]);
  return null; 
};
export default MainGroupWatcher;