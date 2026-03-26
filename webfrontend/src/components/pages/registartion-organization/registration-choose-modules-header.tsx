import React from "react";

const RegistrationChooseModulesHeader = React.memo(() => {
  return (
    <div className="pt-12">
      <div className="max-w-6xl mx-auto">
        <div className="flex flex-col gap-2 text-center">
          <h1 className="lg:text-3xl md:text-2xl font-bold text-gray-900">
            Choose Your Modules
          </h1>
          <p className="text-gray-500 lg:text-xl md:text-base">
            Select the organization you want to access
          </p>
        </div>
      </div>
    </div>
  );
});

RegistrationChooseModulesHeader.displayName = "RegistrationChooseModulesHeader";

export default RegistrationChooseModulesHeader;
