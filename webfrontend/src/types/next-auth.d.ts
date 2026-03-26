import { DefaultSession } from "next-auth";

declare module "next-auth" {
  interface Session extends DefaultSession {
    accessToken?: string;
    exp?: number;
    user?: {
      name?: string;
    };
  }

  interface JWT {
    accessToken: string;
    accessTokenExpires: number;
    exp: number;
    name: string;
  }
}
