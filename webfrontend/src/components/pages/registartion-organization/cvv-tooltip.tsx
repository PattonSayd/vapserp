import React from "react";
import Image from "next/image";

const CvvTooltip = React.memo(() => {
  return (
    <div className="absolute z-10 bottom-full mb-0 right-0 bg-white p-3 rounded-lg shadow-lg border border-gray-200 w-64">
      <p className="text-sm font-medium text-gray-900 mb-2">What is CVV?</p>
      <p className="text-xs text-gray-600 mb-3">
        CVV (Card Verification Value) is a 3-digit number on the back of your
        card.
      </p>
      <div className="relative h-32 w-full">
        <Image
          alt="CVV location on card"
          src={"/pay-cards-icons/cvv-help.webp"}
          fill
          className="object-contain"
          loading="lazy"
        />
      </div>
      <p className="text-xs text-gray-500 mt-2">
        For American Express, the CVV is a 4-digit number on the front of the
        card.
      </p>
    </div>
  );
});

CvvTooltip.displayName = "CvvTooltip";

export default CvvTooltip;
