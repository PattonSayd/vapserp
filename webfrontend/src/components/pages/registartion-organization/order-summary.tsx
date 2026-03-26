import React from "react";
import { Info } from "lucide-react";
import Button from "@/components/ui/button";
import { useOrganizationData } from "@/store/register/organization-data";
import { OrderSummaryProps } from "@/types/api/registration-organization/registration-payment-information-types";

const OrderSummary = React.memo(({ onSubmit }: OrderSummaryProps) => {
  const { data } = useOrganizationData((state) => state);

  return (
    <section className="bg-[#F6F8FC] border-t-10 border-[#0052CC] rounded-lg p-6 h-fit flex flex-col gap-6 md:max-w-3xl mx-auto lg:max-w-6xl">
      <h2 className="text-lg font-bold text-gray-900">Order Summary</h2>

      <div className="space-y-3">
        <div className="flex flex-col gap-2 border border-[#86B4F9] rounded-md px-3 py-4 bg-[#E4EEFF]">
          <div className="flex justify-between items-center">
            <span className="text-sm text-[#707EA9]">Selected Plan</span>
            <span className="text-xs font-semibold text-white bg-[#0052CC] px-3 py-2 rounded-lg shadow-[2px_5px_13px_#003BE245]">
              {data?.plan || "404"}
            </span>
          </div>

          <div className="flex justify-between items-center">
            <span className="text-sm text-[#707EA9]">Number of Modules</span>
            <span className="text-base font-semibold text-[#0052CC]">
              {data?.selectedModules?.length || "404"}
            </span>
          </div>
        </div>

        <div className="border-1 border-gray-200"></div>

        <div className="flex flex-col gap-3">
          <div className="flex justify-between items-center">
            <span className="text-sm text-[#71717A]">Subtotal</span>
            <span className="text-sm font-bold text-[#1A1A1A]">339 AZN</span>
          </div>

          <div className="flex justify-between items-center">
            <span className="text-sm text-[#71717A]">
              Tax <span className="text-xs">(18%)</span>
            </span>
            <span className="text-sm font-bold text-[#1A1A1A]">61 AZN</span>
          </div>
        </div>

        <div className="border-1 border-gray-200"></div>

        <div className="flex justify-between items-center border border-[#86B4F9] rounded-md bg-[#E4EEFF] px-3 py-4">
          <span className="text-base font-bold text-gray-900">Total</span>
          <span className="text-2xl font-bold text-[#0052CC]">400 AZN</span>
        </div>
      </div>

      <div className="bg-[#E4EEFFA3] border border-[#86B4F966] rounded-lg p-4 flex items-top gap-3">
        <Info size={20} className="text-[#0052CC] flex-shrink-0 mt-1" />
        <p className="text-xs text-gray-700 leading-relaxed">
          You will be charged once you confirm payment. Your subscription will
          activate immediately following trial expiration.
        </p>
      </div>

      <div className="border-1 border-gray-200"></div>

      <div>
        <p className="text-xs text-[#1A1A1A] font-semibold">
          {data.companyName}
        </p>
        <p className="text-xs text-[#71717A] font-normal">
          Tax Number: {data.taxNumber}
        </p>
      </div>

      <Button
        type="submit"
        classes="!w-full !bg-[#0052CC] !text-white !font-semibold !py-3 !rounded-lg hover:!shadow-[3px_10px_20px_#003BE252]"
        onClick={onSubmit}
      >
        Complete Payment
      </Button>
    </section>
  );
});

OrderSummary.displayName = "OrderSummary";

export default OrderSummary;
