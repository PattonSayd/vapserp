"use client";
import { useSession } from "next-auth/react";
import { jwtDecode } from "jwt-decode";
import { ICustomSession, IDecodedToken } from "@/types/api/auth";

export const useDecodedToken = (): IDecodedToken | null => {
  const { data: session } = useSession();
  const accessToken = (session as ICustomSession)?.accessToken || null;

  let decodedToken: IDecodedToken | null = null;
  if (accessToken) {
    try {
      decodedToken = jwtDecode<IDecodedToken>(accessToken);
    } catch (error) {
      console.error("Token decode error:", error);
    }
  }

  return decodedToken;
};
