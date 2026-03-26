import { DataType } from "ka-table";

export interface CreateColOptions {
  width?: number;
  dataType?: DataType;
  colGroupStyle?: React.CSSProperties;
  style?: React.CSSProperties;
}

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
