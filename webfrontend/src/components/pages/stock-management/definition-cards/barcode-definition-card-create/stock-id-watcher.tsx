import { useEffect } from "react";
import { useFormikContext } from "formik";
import { IFilter } from "@/types/api/stock-management";
import IBarcodereateValues from "@/types/api/stock-management/barcode-definition-card-create";

interface IProps {
  setUnitBaseFilter: (filter: IFilter | null) => void;
}
const StockIdWatcher: React.FC<IProps> = ({ setUnitBaseFilter }) => {
  const { values } = useFormikContext<IBarcodereateValues>();
  useEffect(() => {
    if (values.stockId) {
      setUnitBaseFilter({ column: "stock.id", value: values.stockId, operator: "EQUAL" });
      return;
    }
    setUnitBaseFilter(null);
  }, [values.stockId, setUnitBaseFilter]);

  return null; 
};

export default StockIdWatcher;