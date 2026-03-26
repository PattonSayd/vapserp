import { useEffect } from "react";
import { useFormikContext } from "formik";
import { BranchErrorWatcherProps, ICustomerCreateValues } from "@/types/api/sales-management/definition-cards/customer-definition-card";


const BranchErrorWatcher = ({ setErrorMessage, setOpenErrorModal }: BranchErrorWatcherProps) => {
  const { errors, touched } = useFormikContext<ICustomerCreateValues>();
  useEffect(() => {
    if (errors.branches && touched.branches && typeof errors.branches === 'string') {
      setErrorMessage(errors.branches);
      setOpenErrorModal(true);
    }
  }, [errors.branches, touched.branches, setErrorMessage, setOpenErrorModal]);
  return null;
};


export default BranchErrorWatcher;