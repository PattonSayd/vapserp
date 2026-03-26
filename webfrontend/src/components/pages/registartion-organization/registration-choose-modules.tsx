"use client";

import { useFormik } from "formik";
import ModulesGrid from "./modules-grid";
import PlansSection from "./plans-section";
import { ChevronRight } from "lucide-react";
import { useState, useMemo, useCallback } from "react";
import { BaseStepProps } from "@/types/api/register/register-types";
import RegistrationFooterButtons from "./registration-footer-buttons";
import { useOrganizationData } from "@/store/register/organization-data";
import RegistrationChooseModulesHeader from "./registration-choose-modules-header";
import { REGISTRATION_CHOOSE_MODULES_DATA, REGISTRATION_CHOOSE_MODULES_PLAN_OPTIONS } from "./mock-data";

const getInitialSelectedModules = () =>
  REGISTRATION_CHOOSE_MODULES_DATA.filter((module) => module.check).map(
    (module) => module.id
  );

const RegistrationChooseModules = ({ onNext, onBack }: BaseStepProps) => {
  const initialModules = useMemo(() => getInitialSelectedModules(), []);
  const [selectedModules, setSelectedModules] =
    useState<string[]>(initialModules);
  const [selectedPlanId, setSelectedPlanId] = useState<string>("1");
  const { setData } = useOrganizationData((state) => state);

  const formik = useFormik({
    initialValues: {
      plan: "",
      totalAmount: "45 AZN",
      selectedModules: initialModules,
    },
    onSubmit: () => {},
  });

  const toggleModule = useCallback((id: string) => {
    setSelectedModules((prev) =>
      prev.includes(id)
        ? prev.filter((moduleId) => moduleId !== id)
        : [...prev, id]
    );
  }, []);

  const selectPlan = useCallback((id: string) => {
    setSelectedPlanId(id);
  }, []);

  const handleSubmit = useCallback(() => {
    const selectedPlan = REGISTRATION_CHOOSE_MODULES_PLAN_OPTIONS.find(
      (p) => p.id === selectedPlanId
    )?.name;

    setData({ plan: selectedPlan || "", selectedModules });
    formik.handleSubmit();
    onNext();
  }, [selectedPlanId, selectedModules, setData, onNext, formik]);

  return (
    <div className="min-h-screen flex flex-col gap-8">
      <RegistrationChooseModulesHeader />
      <div>
        <div className="lg:max-w-7xl md:max-w-3xl mx-auto flex flex-col lg:gap-7 md:gap-5 md:px-4">
          <ModulesGrid
            selectedModules={selectedModules}
            onToggleModule={toggleModule}
          />
          <PlansSection
            selectedPlanId={selectedPlanId}
            onSelectPlan={selectPlan}
          />
        </div>
      </div>
      <RegistrationFooterButtons
        backButtonOnClick={onBack}
        nextButtonOnClick={handleSubmit}
        nextButtonIconRight={<ChevronRight size={17} />}
        parentDivParentClasses="lg:px-2"
      />
    </div>
  );
};

export default RegistrationChooseModules;
