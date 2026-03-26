import { useEffect } from "react";
import { useFormikContext } from "formik";
import { IAreaCreateValues, IAreaTypeWatcherProps } from "@/types/api/sales-management/definition-cards/area-definition-card";


const AreaTypeWatcher: React.FC<IAreaTypeWatcherProps> = ({ 
  currentAreaType, 
  setCurrentAreaType,
  currentParentId,
  setCurrentParentId
}) => {
  const { values, setFieldValue } = useFormikContext<IAreaCreateValues>();

  useEffect(() => {
    const areaType = String(values.areaType || "");
    if (areaType !== currentAreaType) {
      setCurrentAreaType(areaType);
      if (values.areaType && areaType !== currentAreaType) {
        setFieldValue("parentId", "");
        setCurrentParentId("");
      }
    }
  }, [values.areaType, currentAreaType, setFieldValue, setCurrentAreaType, setCurrentParentId]);

  useEffect(() => {
    const parentId = values.parentId || "";
    if (parentId !== currentParentId) {
      setCurrentParentId(parentId);
    }
  }, [values.parentId, currentParentId, setCurrentParentId]);
  return null;
  
};
export default AreaTypeWatcher;