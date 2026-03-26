export interface ILoginResponse {
  data: {
    token: string;
    userId: string;
    username: string;
    userDefaults?: Record<string, unknown> | null;
  };
}

export interface IDecodedToken {
  exp: number;
  iat: number;
  sub: string;
  [key: string]: unknown;
}

export interface IExtendedToken {
  exp?: number;
  [key: string]: unknown;
}

export interface ICustomSession {
  user: {
    name?: string;
  };
  accessToken?: string;
  exp?: number;
}

export interface IUser {
  id: string;
  name: string;
  accessToken: string;
  accessTokenExpires: number;
  exp: number;
  userDefaults?: Record<string, unknown>;
}
