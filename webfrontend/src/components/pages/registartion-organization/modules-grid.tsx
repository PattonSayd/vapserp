import React from "react";
import ModuleCard from "./module-card";
import { REGISTRATION_CHOOSE_MODULES_DATA } from "./mock-data";
import { ModulesGridProps } from "@/types/api/registration-organization/registration-choose-modules-types";

const ModulesGrid = React.memo(
  ({ selectedModules, onToggleModule }: ModulesGridProps) => {
    return (
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 lg:gap-4 md:gap-3">
        {REGISTRATION_CHOOSE_MODULES_DATA.map((module) => {
          const isSelected = selectedModules.includes(module.id);
          return (
            <ModuleCard
              key={module.id}
              module={module}
              isSelected={isSelected}
              onClick={onToggleModule}
            />
          );
        })}
      </div>
    );
  }
);

ModulesGrid.displayName = "ModulesGrid";

export default ModulesGrid;
