import React from "react";
import { CircleCheckBig } from "lucide-react";

const SuccessHeader = React.memo(() => {
  return (
    <div className="max-w-5xl w-full flex flex-col items-center text-center gap-2">
      <div className="flex items-center justify-center w-20 h-20 rounded-full bg-[#0052CC]">
        <CircleCheckBig color="white" strokeWidth={2} size={40} />
      </div>
      <h1 className="text-2xl md:text-3xl font-semibold text-gray-900">
        Successfully Payed
      </h1>
      <p className="text-sm text-[#9096A0] font-normal">
        Thank you for creating your organization. Below is a summary of the
        details you provided.
      </p>
    </div>
  );
});

SuccessHeader.displayName = "SuccessHeader";

export default SuccessHeader;
