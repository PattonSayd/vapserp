import React from "react";
import { PlanCardProps } from "@/types/api/registration-organization/registration-choose-modules-types";

const PlanCard = React.memo(({ plan, isSelected, onClick }: PlanCardProps) => {
  return (
    <div
      className={`rounded-lg border-2 px-6 py-3 cursor-pointer transition-all flex flex-col gap-1 ${
        isSelected
          ? "border-blue-500 bg-blue-50"
          : "border-gray-200 bg-white hover:border-gray-300"
      }`}
      onClick={() => onClick(plan.id)}
    >
      <h3 className="font-bold text-gray-900">{plan.name}</h3>
      <p className="text-xs text-gray-600">{plan.description}</p>
      <p className="text-xs text-white bg-[#0052CC] w-fit px-2 py-1 rounded-xl">
        {plan.day}
      </p>
    </div>
  );
});

PlanCard.displayName = "PlanCard";

export default PlanCard;
