import React from "react";
import { Clock4 } from "lucide-react";
import { TrialPeriodInfoProps } from "@/types/api/registration-organization/registration-payment-success-types";

const TrialPeriodInfo = React.memo(({ priceNote }: TrialPeriodInfoProps) => {
  return (
    <div className="flex flex-col gap-3 lg:!min-w-5xl md:!min-w-2xl md:max-w-2xl mx-auto">
      <div className="bg-[#E4EEFF] border border-[#86B4F9] rounded-lg p-4 flex gap-4 items-center">
        <Clock4 color="#707EA9" />
        <div className="">
          <span className="text-[#0052CC] text-base font-semibold">
            Trial Period Information
          </span>
          <p className="text-[#707EA9] text-sm font-normal">{priceNote}</p>
        </div>
      </div>
      <p className="text-[#9096A0] font-normal text-sm">
        Your organization has been created and is ready to use. You can now
        access your organization&apos;s dashboard or return to the home page.
      </p>
      <div className="flex gap-4 justify-center"></div>
    </div>
  );
});

TrialPeriodInfo.displayName = "TrialPeriodInfo";

export default TrialPeriodInfo;
