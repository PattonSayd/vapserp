import React from "react";
import { CircleCheckBig } from "lucide-react";

const SuccessMessageCard = React.memo(() => {
  return (
    <div className="bg-[#0052CC] rounded-xl text-white flex flex-col gap-5 items-center justify-center text-center lg:w-[31%] md:w-[35%] lg:p-6 md:p-1 h-85">
      <div className="flex items-center justify-center w-22 h-22 rounded-full bg-[#8AB9FF] bg-opacity-20">
        <CircleCheckBig color="white" strokeWidth={2} size={55} />
      </div>
      <h2 className="text-xl font-bold">All Set!</h2>
      <p className="text-sm text-blue-100 leading-6">
        Your organization has been created and is ready to use. You can now
        access your organization&apos;s dashboard or return to the home page.
      </p>
    </div>
  );
});

SuccessMessageCard.displayName = "SuccessMessageCard";

export default SuccessMessageCard;
