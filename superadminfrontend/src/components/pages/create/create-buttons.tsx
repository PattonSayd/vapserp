import React from "react";
import Button from "@/components/ui/button";
import { CreateButtonsTypes } from "@/types/component/create-button-type";

const ButtonContent = ({ left, text, right }: { left?: React.ReactNode; text?: string; right?: React.ReactNode; }) => (
  <div className="flex items-center justify-center gap-2">
    {left}<span>{text}</span>{right}
  </div>
);

const CreateButtons = ({
  parentDivClasses,
  parentDivParentClasses,
  backButtonClasses,
  nextButtonClasses,
  backButtonOnClick,
  nextButtonOnClick,
  nextButtonIconRight,
  nextButtonIconLeft,
  backButtonIconRight,
  backButtonIconLeft,
  backButtonText = "Cancel",
  nextButtonText = "Continue",
  nextButtonIsLoading = false,
  nextButtonLoadingText = "Loading...",
}: CreateButtonsTypes & { nextButtonIsLoading?: boolean; nextButtonLoadingText?: string; }) => {
  return (
    <div className={`md:px-2 lg:p-0 ${parentDivParentClasses || ""}`}>
      <div
        className={`flex gap-3 justify-end lg:max-w-7xl md:max-w-3xl mx-auto py-4 ${
          parentDivClasses || ""
        }`}
      >
        <Button
          type="button"
          onClick={backButtonOnClick}
          classes={`!bg-transparent text-base-500 !border !border-[#0052CC] !text-base hover:!bg-white hover:text-base-500 !w-32 font-bold !rounded-md shadow-md transition-all duration-200 hover:shadow-xl hover:translate-y-[-1px]
                ${backButtonClasses || ""}
            `}
        >
          <ButtonContent
            left={backButtonIconLeft}
            text={backButtonText}
            right={backButtonIconRight}
          />
        </Button>

        <Button
          type="button"
          onClick={nextButtonOnClick}
          isLoading={nextButtonIsLoading}
          loadingText={nextButtonLoadingText}
          classes={`!text-white !bg-base-500 !w-32 font-bold text-base !rounded-md shadow-md transition-all duration-200 hover:!bg-base-600 hover:shadow-xl hover:translate-y-[-1px]
                ${nextButtonClasses || ""}
            `}
        >
          <ButtonContent
            left={nextButtonIconLeft}
            text={nextButtonText}
            right={nextButtonIconRight}
          />
        </Button>
      </div>
    </div>
  );
};

export default React.memo(CreateButtons);
