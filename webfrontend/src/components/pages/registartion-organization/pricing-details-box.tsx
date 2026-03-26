import React from "react";
import { Info } from "lucide-react";
import { PRICE_NOTE } from "./mock-data";

const PricingDetailsBox = React.memo(() => {
  return (
    <div className="bg-base-50 border border-base-200 rounded-lg lg:p-6 md:p-3 mx-auto md:w-[96%] lg:w-[99%]">
      <div className="flex gap-4">
        <div className="flex-shrink-0">
          <Info className="w-5 h-5 text-blue-600" />
        </div>
        <div>
          <h4 className="lg:text-sm md:text-xs font-semibold text-[#0052CC]">
            Pricing Details
          </h4>
          <p className="lg:text-xs md:text-xs text-[#707EA9 font-normal]">
            {PRICE_NOTE.priceNote}
          </p>
        </div>
      </div>
    </div>
  );
});

PricingDetailsBox.displayName = "PricingDetailsBox";

export default PricingDetailsBox;
