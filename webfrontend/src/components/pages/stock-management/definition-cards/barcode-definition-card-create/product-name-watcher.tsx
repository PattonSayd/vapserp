"use client";

import { useFormikContext } from "formik";
import { useEffect, useRef } from "react";
import { getProductById } from "@/services/stock-management/product-definition-card";
import IBarcodereateValues from "@/types/api/stock-management/barcode-definition-card-create";

interface IProps {
  setProductName: (name: string) => void;
}

const ProductNameWatcher: React.FC<IProps> = ({ setProductName }) => {
  const { values } = useFormikContext<IBarcodereateValues>();
  const lastLoadedId = useRef<string | null>(null);

  useEffect(() => {
    let isMounted = true;
    const fetchName = async () => {
      const stockId = values.stockId;

      if (!stockId) {
        lastLoadedId.current = null;
        setProductName("");
        return;
      }
      if (lastLoadedId.current === stockId) {
        return;
      }
      try {
        const product = await getProductById(stockId);
        if (!isMounted) return;
        lastLoadedId.current = stockId;
        setProductName(product?.name || "");
      } catch {
        if (!isMounted) return;
        setProductName("");
      }
    };
    fetchName();
    return () => {
      isMounted = false;
    };
  }, [values.stockId, setProductName]);
  return null;
};

export default ProductNameWatcher;