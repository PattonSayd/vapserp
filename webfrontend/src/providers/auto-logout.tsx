"use client";

import { useRouter } from "next/navigation";
import { ReactNode, useEffect } from "react";
import { signOut, useSession } from "next-auth/react";
import { useDecodedToken } from "@/hooks/use-decoded-token";

const AutoLogoutProvider = ({ children }: { children: ReactNode }) => {
  const { data: session } = useSession();
  const { push } = useRouter();
  const decoded = useDecodedToken();

  useEffect(() => {
    if (session && decoded?.exp) {
      const expiryTime = decoded.exp * 1000;
      const currentTime = Date.now();

      if (currentTime > expiryTime) {
        signOut({ redirect: false }).then(() => {
          push("/login");
        })
      }
    }
  }, [decoded, push, session]);

  return <>{children}</>;
};

export default AutoLogoutProvider;
