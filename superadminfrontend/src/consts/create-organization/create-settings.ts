export const initialValues = {
  defaultCurrency: "",
  decimalPrecision: "",
  costingMethod: "",
  dateFormat: "",
  industry: "",
  brandColor: "#0052CC",
};

export const inputOnlyRowsConfig = [
    {
      type: 'pair' as const,
      fields: [
        { name: "costingMethod", label: "Costing Method", placeholder: "FIFO" },
        { name: "dateFormat", label: "Date Format", placeholder: "DD/MM/YYYY" },
      ],
    },
    {
      type: 'single' as const,
      fields: [
        { name: "industry", label: "Industry", placeholder: "AUTOMOTIVE" },
      ],
    },
  ]