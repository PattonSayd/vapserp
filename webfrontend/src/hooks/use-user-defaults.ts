import { useMemo } from "react";
import { useSession } from "next-auth/react";
import { IUserDefaults,ISession } from "@/types/api/user-defaults";


const useUserDefaults = (): IUserDefaults | null => {
  const { data: session } = useSession();

  const userDefaults = useMemo(() => {
    if (!session) return null;
    const result:IUserDefaults | null = (session as ISession).userDefaults ?? null
    return result;
  }, [session]);

  return userDefaults;
};

export default useUserDefaults;
