export interface ModulesGridProps {
  selectedModules: string[];
  onToggleModule: (id: string) => void;
}

export interface ModuleCardProps {
  module: {
    id: string;
    icon: React.ReactNode;
    name: string;
    title: string;
    price: string;
    bgColor: string;
  };
  isSelected: boolean;
  onClick: (id: string) => void;
}

export interface PlansSectionProps {
  selectedPlanId: string;
  onSelectPlan: (id: string) => void;
}

export interface PlanCardProps {
  plan: {
    id: string;
    name: string;
    description: string;
    day: string;
  };
  isSelected: boolean;
  onClick: (id: string) => void;
}
