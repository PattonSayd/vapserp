import { useEffect } from "react";
import { useFormikContext } from "formik";
import { IProductCreateValues } from "@/types/api/stock-management/product-definition-card";


interface IProps {
    setSubGroupFilters: (filters: { column: string; value: string; operator: string }[]) => void;
}

const MainGroupWatcher: React.FC<IProps> = ({ setSubGroupFilters }) => {
  const { values } = useFormikContext<IProductCreateValues>();

  useEffect(() => {
    if (values.mainGroupId) {
      setSubGroupFilters([{ column: "mainGroup.id", value: values.mainGroupId, operator: "EQUAL" }]);
    } else {
      setSubGroupFilters([]);
    }
  }, [values.mainGroupId, setSubGroupFilters]);

  return null; 
};

export default MainGroupWatcher;