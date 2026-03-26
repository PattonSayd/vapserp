import React from "react";
import { CircleCheckBig } from "lucide-react";
import { SuccessHeaderProps } from "@/types/api/registration-organization/registration-organization-success-types";

const SuccessHeader = React.memo(
  ({ h1Text, titleText, icon }: SuccessHeaderProps) => {
    return (
      <div className="max-w-5xl w-full flex flex-col items-center text-center gap-2">
        {icon && (
          <div className="flex items-center justify-center w-20 h-20 rounded-full bg-[#0052CC]">
            <CircleCheckBig color="white" strokeWidth={2} size={40} />
          </div>
        )}

        {h1Text && (
          <h1 className="text-2xl md:text-3xl font-semibold text-gray-900">
            {h1Text}
          </h1>
        )}

        {titleText && (
          <p className="text-sm text-[#9096A0] font-normal">{titleText}</p>
        )}
      </div>
    );
  }
);

SuccessHeader.displayName = "SuccessHeader";

export default SuccessHeader;
