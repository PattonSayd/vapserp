import { ReactElement } from "react";

export type RegistrationFooterButtonsProps = {
  parentDivClasses?: string;
  parentDivParentClasses?: string;
  backButtonClasses?: string;
  nextButtonClasses?: string;
  backButtonOnClick?: () => void;
  nextButtonOnClick?: () => void;
  nextButtonIconRight?: ReactElement;
  nextButtonIconLeft?: ReactElement;
  backButtonIconRight?: ReactElement;
  backButtonIconLeft?: ReactElement;
  backButtonText?: string;
  nextButtonText?: string;
  nextButtonIsLoading?:boolean,
  nextButtonLoadingText?: string
};
