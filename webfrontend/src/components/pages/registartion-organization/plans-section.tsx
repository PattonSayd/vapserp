import React from "react";
import PlanCard from "./plan-card";
import { REGISTRATION_CHOOSE_MODULES_PLAN_OPTIONS } from "./mock-data";
import { PlansSectionProps } from "@/types/api/registration-organization/registration-choose-modules-types";

const PlansSection = React.memo(
  ({ selectedPlanId, onSelectPlan }: PlansSectionProps) => {
    return (
      <div className="flex flex-col gap-5">
        <div className="flex justify-between">
          <h2 className="text-lg font-bold text-gray-900">Your plan</h2>
          <div className="flex flex-col gap-0">
            <p className="text-md font-bold text-[#26203B]"> 45 AZN </p>
            <span className="text-xs text-end text-[#71717A]">/ month</span>
          </div>
        </div>

        <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
          {REGISTRATION_CHOOSE_MODULES_PLAN_OPTIONS.map((plan) => (
            <PlanCard
              key={plan.id}
              plan={plan}
              isSelected={selectedPlanId === plan.id}
              onClick={onSelectPlan}
            />
          ))}
        </div>
      </div>
    );
  }
);

PlansSection.displayName = "PlansSection";

export default PlansSection;
