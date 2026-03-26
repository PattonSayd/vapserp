import React from "react";
import { ModuleCardProps } from "@/types/api/registration-organization/registration-choose-modules-types";

const ModuleCard = React.memo(
  ({ module, isSelected, onClick }: ModuleCardProps) => {
    return (
      <div
        className={`rounded-xl p-4 transition-all cursor-pointer  ${
          isSelected
            ? "border-2 border-[#0052CC] bg-white shadow-md shadow-[#003BE252]"
            : "border-2 border-blue-50 bg-blue-50"
        }`}
        onClick={() => onClick(module.id)}
      >
        <div className="relative flex flex-col gap-2">
          <div className="flex justify-left gap-4 items-center">
            <div
              className={`flex-shrink-0 w-12 h-12 rounded-lg flex items-center justify-center text-white ${module.bgColor}`}
            >
              {module.icon}
            </div>
            <h3 className="font-black text-gray-900 text-sm border-b w-full border-[#C8C8C8] py-3">
              {module.name}
            </h3>
          </div>

          <div className="flex-1 min-w-0">
            <div className="flex items-start justify-between gap-2 mb-2"></div>
            <p className="text-xs text-[#71717A] leading-relaxed">
              {module.title}
            </p>
          </div>
          <span
            className={`text-xs px-2 py-1 rounded-xl font-medium flex-shrink-0 absolute lg:top-[-5px] lg:right-[-5px] md:top-[-12px] md:right-[-12px] ${
              isSelected
                ? "bg-[#D1E3FF] text-[#0052CC]"
                : "bg-[#DBE5F5] text-[#26203B]"
            }`}
          >
            {module.price}
          </span>
        </div>
      </div>
    );
  }
);

ModuleCard.displayName = "ModuleCard";

export default ModuleCard;
