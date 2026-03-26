export interface ISubGroupApiResponse {
  id: number | string;
  name: string;
  stockMainGroup?: {
    name?: string;
  };
    mainGroup?: {
    name?: string;
  };
}

export interface ISubGroupForm {
  name: string;
  mainGroupId: string;
}
