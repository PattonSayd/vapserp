"use client";
import Link from "next/link";
import Image from "next/image";
import { useState } from "react";
import { signIn } from "next-auth/react";
import Input from "@/components/ui/input";
import Anchor from "@/components/ui/link";
import { useRouter } from "next/navigation";
import LanguageSwitcher from "./language-switcher";
import { useTranslations, useLocale } from "next-intl";

const LoginForm = () => {
  const t = useTranslations("loginPage");
  const router = useRouter();
  const [username, setUsername] = useState<string>("");
  const [password, setPassword] = useState("");
  const [errorMsg, setErrorMsg] = useState("");
  const [isLoading, setIsLoading] = useState(false);
  const locale = useLocale();

  const handleLogin = async (e: React.FormEvent) => {
    e.preventDefault();
    setIsLoading(true);

    const res = await signIn("credentials", {
      redirect: false,
      username,
      password,
      callbackUrl: "/",
    });

    setIsLoading(false);
    if (res?.error) {
      setErrorMsg(t("loginError"));
    } else if (res?.ok) {
      router.push("/");
    }
  };

  return (
    <div className="min-h-screen bg-[#f2f4f8] flex items-center justify-center relative p-5 font-sans">

      <div className="absolute top-5 right-5">
        <LanguageSwitcher 
        classes="!px-3 !py-2 !rounded-lg !bg-white !text-sm !appearance-none !text-black !border-none"
        btnClasses="!px-3 !py-2 !bg-white !text-sm !appearance-none !text-black !border-none"
        dropdownClasses="!border-none !bg-white" />
      </div>

      <div className="bg-white p-10 rounded-2xl shadow-xl w-full max-w-[420px]">
        <div className="flex justify-center mb-5">
          <Image src="/logo.png" alt="Logo" width={100} height={60} />
        </div>

        <h2 className="text-center text-xl font-bold mb-8">Superadmin Panel</h2>

        {errorMsg && (
          <div className="p-3 bg-red-50 border border-red-200 rounded mb-4 text-red-700 text-center">
            <p>{errorMsg}</p>
          </div>
        )}

        <form className="flex flex-col gap-2" onSubmit={handleLogin}>
        <Input
        required
        type="text"
        name="email"
        labelId="email"
        value={username}
        placeholder={t("enterEmail")}
        onChange={(e) => setUsername(e.target.value)}
        label="Email"
        classes="!border-base-400 placeholder:text-base-300 focus-within:!border-base-500"
      />

         <Input
        required
        name="password"
        type="password"
        value={password}
        labelId="password"
        placeholder={t("enterPassword")}
        onChange={(e) => setPassword(e.target.value)}
        classes="!border-base-400 placeholder:text-base-300 focus-within:!border-base-500"
        label="Password"
      />
          <div className="flex justify-between items-center text-sm mb-5">
            <label className="flex items-center gap-1.5">
              <input type="checkbox" /> Remember Me
            </label>

            <Link href="#" className="text-blue-600 font-medium hover:underline">
              Forgot Password?
            </Link>
          </div>

          <button
            type="submit"
            className="bg-[#0056d2] text-white py-3 w-full rounded-lg text-base cursor-pointer font-medium disabled:opacity-50"
            disabled={isLoading}
          >
            {isLoading ? "Loading..." : "Log In"}
          </button>

          <p className="text-center mt-5 text-sm">
            Don&apos;t have an account?
             <Anchor to={`/${locale}/create`} classes="text-sm text-base-400 hover:text-base-800">
          {t("register")}
        </Anchor>
          </p>
        </form>
      </div>
    </div>
  );
};

export default LoginForm;
