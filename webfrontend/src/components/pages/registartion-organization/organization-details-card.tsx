import React from "react";
import { Building2 } from "lucide-react";
import { OrganizationDetailsCardProps } from "@/types/api/registration-organization/registration-organization-success-types";

const OrganizationDetailsCard = React.memo(
  ({ data }: OrganizationDetailsCardProps) => {
    const infoFields = [
      { label: "Email Address", value: data?.email },
      { label: "Phone Number", value: data?.phoneOrganization },
      { label: "Tax Type", value: data?.taxType },
      { label: "License Type", value: data?.plan },
      { label: "Tax Number", value: data?.taxNumber },
    ];

    return (
      <div className="flex flex-col gap-4 border border-[#99BAEB] rounded-lg lg:w-[67%] md:w-[60%] lg:px-8 lg:py-12 md:px-3 md:py-12 h-85">
        <div className="flex items-center gap-2">
          <div className="w-11 h-11 bg-[#E6F1FD] rounded-xl flex items-center justify-center">
            <Building2 color="#0052CC" />
          </div>
          <div className="flex flex-col gap-2">
            <div className="text-xs font-semibold text-[#9295A1] uppercase tracking-wide">
              Organization
            </div>
            <h3 className="text-xl font-bold text-gray-900">
              {data?.companyName || "Organization Name"}
            </h3>
          </div>
        </div>

        <div className="border-b border-[#99BAEB]" />

        <div className="space-y-6">
          <div className="grid grid-cols-2 gap-6">
            {infoFields.slice(0, 4).map((item, index) => (
              <div key={index} className="flex justify-start items-start gap-2">
                <div className="flex flex-col gap-2">
                  <span className="text-xs text-[#9C9AA5] font-semibold">
                    {item.label}
                  </span>
                  <p className="text-gray-900 text-sm font-medium">
                    {item.value || "404"}
                  </p>
                </div>
              </div>
            ))}
          </div>

          <div className="flex justify-start items-start gap-2">
            <div className="flex flex-col gap-2">
              <span className="text-xs text-[#9C9AA5] font-semibold">
                {infoFields[4].label}
              </span>
              <p className="text-gray-900 text-sm font-medium">
                {infoFields[4].value || "404"}
              </p>
            </div>
          </div>
        </div>
      </div>
    );
  }
);

OrganizationDetailsCard.displayName = "OrganizationDetailsCard";

export default OrganizationDetailsCard;
