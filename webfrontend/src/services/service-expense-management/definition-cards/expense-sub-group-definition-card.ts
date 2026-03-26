
import { createNewData } from "@/utils/create-new-data";
export const createNewExpenseSubGroup = async (values: {
  name: string;
  mainGroupId: string;
}) => {
  return createNewData<{ name: string; mainGroupId: string }>({
    endpoint: "/api/expense/sub-group",
    data: values,
    successMessage: "Expense Sub Group created successfully!",
  });
};
