export interface IUserDefaults {
  id: string;
  docPrefix: string;
  username: string;
  fullName: string;
  email: string;
  active: boolean;
  role: string;
  group: string;

  bankAccount: string;
  cashAccount: string;

  customer: string;
  supplier: string;
  responsibilityCenter: {
    id: string;
    name?: string;
  };
  warehouse: {
    id: string;
    name?: string;
  };

  project: {
    id: string;
    name?: string;
  };
}
export interface ISession {
  userDefaults?: IUserDefaults;
}
