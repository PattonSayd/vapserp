import { createNewData } from "@/utils/create-new-data";
export const PAGE_SIZE = 30;

export const createNewExpenseMainGroup = async (values: { name: string }) => {
  return createNewData<{ name: string }>({
    data: values,
    endpoint: "/api/expense/main-group",
    successMessage: "Expense Main group created successfully!",
  });
};
