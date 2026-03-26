import React from "react";
import { PAYMENT_SUCCESS_COLUMNS_CONFIG } from "./mock-data";
import { OrganizationDetailsCardProps } from "@/types/api/registration-organization/registration-organization-success-types";

const PaymentSuccessOrganization = React.memo(
  ({ data }: OrganizationDetailsCardProps) => {
    const FieldItem = ({
      field,
    }: {
      field: (typeof PAYMENT_SUCCESS_COLUMNS_CONFIG)[0][0];
    }) => {
      const Icon = field.icon;
      return (
        <div className="flex items-start gap-3">
          {Icon && (
            <Icon className="w-4 h-4 text-[#9C9AA5] mt-0.5 flex-shrink-0" />
          )}
          <div className="flex flex-col gap-1">
            <span className="text-xs text-[#9C9AA5] font-semibold">
              {field.label}
            </span>
            <p className="text-gray-900 text-sm font-medium break-words">
              {data?.[field.key as keyof typeof data] || "404"}
            </p>
          </div>
        </div>
      );
    };

    return (
      <div className="flex flex-col mx-auto gap-4 bg-[#F6F8FC] border border-[#99BAEB] rounded-lg px-6 py-7 lg:min-w-5xl md:min-w-2xl md:max-w-2xl">
        <p className="text-[#474E56] text-2xl font-bold">
          Organization details
        </p>
        <div className="border-b border-[#99BAEB]"></div>
        <div className="grid grid-cols-1 md:grid-cols-2 gap-8">
          {PAYMENT_SUCCESS_COLUMNS_CONFIG.map((column, columnIndex) => (
            <div key={columnIndex} className="flex flex-col space-y-6">
              {column.map((field) => (
                <FieldItem key={field.key} field={field} />
              ))}
            </div>
          ))}
        </div>
      </div>
    );
  }
);

PaymentSuccessOrganization.displayName = "OrganizationDetailsCard";

export default PaymentSuccessOrganization;
