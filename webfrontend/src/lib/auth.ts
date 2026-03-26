import { jwtDecode } from "jwt-decode";
import { IDecodedToken } from "@/types/api/auth";

export function decodeJwt(token: string): IDecodedToken {
  return jwtDecode(token);
}
export function isTokenExpired(token: IDecodedToken): boolean {
  if (!token.exp) return true;
  const currentTime = Math.floor(Date.now() / 1000);
  return token.exp < currentTime;
}
