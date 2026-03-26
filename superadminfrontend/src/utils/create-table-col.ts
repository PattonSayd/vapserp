import { DataType } from "ka-table";
import { CreateColOptions } from "@/types/utils/create-table-col";

export const createCol = <T>(
  key: keyof T,
  title: string,
  options: CreateColOptions = {}
) => {
  const {
    dataType = DataType.String,
    width = 150,
    colGroupStyle,
    style,
  } = options;

  return {
    key: key as string,
    title,
    dataType,
    colGroup: {
      style: {
        minWidth: width,
        ...(colGroupStyle || {}),
      },
    },
    style,
  };
};

export const createCols = <T>(
  defs: Array<[key: keyof T, title: string, options?: CreateColOptions]>
) => {
  return defs.map(([k, t, o]) => createCol<T>(k, t, o));
};
