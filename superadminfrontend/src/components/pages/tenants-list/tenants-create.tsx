import{ useCallback, useMemo, useRef, useState } from "react";
import CreateMainPage from "../create/create-main-page";
import { ChevronRight } from "lucide-react";
import { createOrganization } from "@/services/create-organization/create-organization";
import { toast } from "react-toastify";
import {
  AdminFormHandle,
  GeneralFormHandle,
  SettingsFormHandle,
} from "@/types/component/form-values-type";
import { CreateOrganizationPayload } from "@/types/api/create-organization/create-organization-types";
import Button from "@/components/ui/button";
import CreateHeader from "../create/create-header";

const TenantsCreate = () => {
  const [isLoading, setIsLoading] = useState(false);
  const generalRef = useRef<GeneralFormHandle>(null);
  const adminRef = useRef<AdminFormHandle>(null);
  const settingsRef = useRef<SettingsFormHandle>(null);
  const chevronIcon = useMemo(() => <ChevronRight size={15} />, []);

  const handleCreateOrganization = useCallback(async () => {
    if (generalRef.current && adminRef.current && settingsRef.current) {
      setIsLoading(true);

      try {
        const generalValues = generalRef.current.getValues();
        const adminValues = adminRef.current.getValues();
        const settingsValues = settingsRef.current.getValues();

        const payload: CreateOrganizationPayload = {
          companyName: generalValues.companyName,
          taxNumber: generalValues.taxNumber,
          address: generalValues.address,
          sector: generalValues.sector,
          email: generalValues.email,
          phoneNumber: generalValues.phoneNumber,
          adminFullName: adminValues.adminFullName,
          adminPassword: adminValues.adminPassword,
          adminPhoneNumber: adminValues.adminPhoneNumber,
          parameters: {
            defaultCurrencyId: settingsValues.defaultCurrency,
            decimalPlaces: parseInt(settingsValues.decimalPrecision, 10) || 0,
            tax: 0,
            industry: settingsValues.industry,
            costingMethod: settingsValues.costingMethod,
            dateFormat: settingsValues.dateFormat,
            country: "Azerbaijan",
            city: generalValues.city,
            region: generalValues.region,
            address: generalValues.address,
            brandColor: settingsValues.brandColor,
          },
        };

        const result = await createOrganization(payload);

        if (result.success) {
          toast.success("The organization has been successfully established!");
        }
      } catch {
        toast.error("An error occurred when creating an organization");
      } finally {
        setIsLoading(false);
      }
    } else {
      toast.error("The forms are not ready. Try again");
    }
  }, []);
  return (
    <div className="flex flex-col mx-auto p-3">
      <div className="">
        <CreateHeader h1Element="Create Organization" />
        <div className="flex flex-col md:flex-row bg-transparent overflow-hidden w-full">
          <CreateMainPage />
        </div>
      </div>
      <div className="flex justify-end">
        <Button
          endIcon={chevronIcon}
          type="button"
          onClick={handleCreateOrganization}
          isLoading={isLoading}
          classes={`text-white bg-base-500 !w-32 !font-bold !text-base !rounded-md shadow-md transition-all duration-200 hover:!bg-base-600 hover:shadow-xl hover:translate-y-[-1px]`}
        >
          Create
        </Button>
      </div>
    </div>
  );
};

export default TenantsCreate;
