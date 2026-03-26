export interface IStoreBranchDefinitionCardCreateProps {
  open: boolean;
  refetchStoreBranch: () => void;
  setOpenModal: (open: boolean) => void;
}
export default interface IStoreBranchreateValues {
  code: string;
  name: string;
  tin: string;
  representativeId: string;
  regionId: string;
  customerId: string;
}
export interface IStoreBranchResponse {
  id: string;
  code: string;
  name: string;
  tin: string;
  representative?: { id: string; name: string };
  region?: { id: string; name: string };
  customer?: { id: string; name: string };
  auditable?: {
    deleted: boolean;
    createdById: string;
    createdByName: string;
  };
}