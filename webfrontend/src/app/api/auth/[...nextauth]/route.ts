import NextAuth from "next-auth";
import { JWT } from "next-auth/jwt";
import { Session } from "next-auth";
import {jwtDecode} from "jwt-decode";

import Credentials from "next-auth/providers/credentials";
import { ILoginResponse, IDecodedToken } from "@/types/api/auth";

interface IUser {
  id: string;
  name: string;
  accessToken: string;
  accessTokenExpires: number;
  exp: number;
  userDefaults?: Record<string, unknown>;
}

const handler = NextAuth({
  providers: [
    Credentials({
      name: "credentials",
      credentials: {
        username: { label: "Username", type: "text" },
        password: { label: "Password", type: "password" },
      },
      async authorize(credentials): Promise<IUser | null> {
        const res = await fetch(
          `${process.env.NEXT_PUBLIC_BACKEND_URL}/api/auth/login`,
          {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
              tenantPrefix: "hetzner",
              username: credentials?.username,
              password: credentials?.password,
            }),
          }
        );

        const result: ILoginResponse = await res.json();

        if (res.ok && result?.data?.token) {
          const decoded: IDecodedToken = jwtDecode(result.data.token);
          console.log(result);
          
          // include userDefaults from API response into the returned user object
          return {
            id: result.data.userId,
            name: result.data.username,
            accessToken: result.data.token,
            accessTokenExpires: decoded.exp * 1000,
            exp: decoded.exp,
            userDefaults: result.data.userDefaults ?? undefined,
          };
        }

        return null;
      },
    }),
  ],

  session: {
    strategy: "jwt",
  },

  callbacks: {
    // Persist accessToken, expiry and userDefaults into the JWT
    async jwt({ token, user }): Promise<JWT> {
      if (user) {
        const customUser = user as IUser;

        token.accessToken = customUser.accessToken;
        token.accessTokenExpires = customUser.accessTokenExpires;
        token.exp = customUser.exp;
        token.name = customUser.name;

        // store userDefaults in the token so it flows to the session
        if (customUser.userDefaults) {
          token.userDefaults = customUser.userDefaults;
        }
      }

      return token;
    },

    // Expose token props (including userDefaults) on the session object
    async session({ session, token }): Promise<Session> {
      session.user = {
        name: token.name ?? "",
      };

      // attach accessToken + expiry
      (session as Session & { accessToken?: string; exp?: number }).accessToken =
        token.accessToken as string | undefined;

      (session as Session & { accessToken?: string; exp?: number }).exp =
        token.exp as number | undefined;

      // attach userDefaults as a top-level field on session
      (session as Session & { userDefaults?: Record<string, unknown> }).userDefaults =
        (token as JWT & { userDefaults?: Record<string, unknown> }).userDefaults;

      return session;
    },
  },

  secret: process.env.NEXTAUTH_SECRET,

  pages: {
    signIn: "/login",
  },
});

export { handler as GET, handler as POST };