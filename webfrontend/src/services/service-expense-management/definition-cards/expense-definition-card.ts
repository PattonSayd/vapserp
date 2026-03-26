import request from "@/services/request";
import { IStockItem } from "@/types/api/sales-management/definition-cards";
import { IFilter } from "@/types/api/stock-management";
import { createNewData } from "@/utils/create-new-data";
import { ISubGroupApiResponse } from "@/types/api/stock-management/sub-group-definition-card";
import { FlattenedExpense, IExpense, IExpenseCreateValues } from "@/types/api/service-expence-management/definition-cards/expense-definition-card";

export const PAGE_SIZE = 50;

export const getAllExpense = async (page:number = 0,filters:IFilter[] = []): Promise<FlattenedExpense[]> => {
  
  const { data: res } = await request.get(
    { globalOperator: "AND", filters: filters, page, size: PAGE_SIZE },
    "/api/expense/list"
  );

  const list: IExpense[] = res?.data?.content || [];

  return list.map((p) => ({
    id: p.id,
    name: p.name || "",
    foreignName: p.foreignName || "",
    taxCode: p.taxCode || "",
    tax: p.tax?.name || "",
    accounting: p.accounting?.name || "",
    unit: p.unit?.name || "",
    mainGroup: p.mainGroup?.name || "",
    subGroup: p.subGroup?.name || "",
  }));
};

export const createNewExpense = async (values: IExpenseCreateValues) => {
  return createNewData<IExpenseCreateValues>({
    data: values,
    endpoint: "/api/expense",
    successMessage: "Expense created successfully!",
  });
};


export const getAllExpenseMainGroups = async (page = 0): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters: [], page, size: PAGE_SIZE };
  const { data: res } = await request.get(
    options,
    "/api/expense/main-group/list"
  );
  return res?.data?.content || [];
};

export const getAllExpenseSubGroups = async (page:number = 0, filters:IFilter[] = []): Promise<IStockItem[]> => {
  const options = { globalOperator: "AND", filters, page, size: PAGE_SIZE };
  const { data: res } = await request.get(options, "/api/expense/sub-group/list");

  return (
    res?.data?.content.map((item: ISubGroupApiResponse) => ({
      id: item.id,
      name: item.name,
      mainGroupName: item.mainGroup?.name,
    })) || []
  );
};