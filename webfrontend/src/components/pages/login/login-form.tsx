"use client";
import { useState } from "react";
import { signIn } from "next-auth/react";
import Input from "@/components/ui/input";
import Anchor from "@/components/ui/link";
import { Lock, Mail } from "lucide-react";
import { useRouter } from "next/navigation";
import { useTranslations } from "next-intl";
import Button from "@/components/ui/button";
import LanguageSwitcher from "./language-switcher";
import { useLocale } from "next-intl";

const LoginForm = () => {
  const t = useTranslations("loginPage");
  const locale = useLocale();

  const router = useRouter();
  const [username, setUsername] = useState<string>("");
  const [password, setPassword] = useState<string>("");
  const [errorMsg, setErrorMsg] = useState<string>("");
  const [isLoading, setIsLoading] = useState<boolean>(false);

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
    <form
      onSubmit={handleLogin}
      className="md:w-1/2 w-full flex flex-col gap-6 px-12 py-16 bg-white/95 text-[#1d4e89]"
    >
      <div className="flex flex-col gap-3 items-center mb-6">
        <div className="bg-base-500 p-4 rounded-sm shadow-2xl hover:scale-110 transition-transform duration-300">
          <Lock className="w-8 h-8" />
        </div>
        <h3 className="text-3xl font-bold text-base-900">{t("login")}</h3>
      </div>
      {errorMsg && (
        <div className="relative z-10 p-2.5 bg-red-100 border border-red-300 rounded-sm">
          <p className="text-red-600 text-sm text-center">{errorMsg}</p>
        </div>
      )}
      <Input
        required
        type="text"
        name="email"
        labelId="email"
        value={username}
        placeholder={t("enterEmail")}
        onChange={(e) => setUsername(e.target.value)}
        startIcon={<Mail className="w-5 h-5 " />}
        classes="border !border-blue-300  placeholder:text-base-400 focus-within:!border-blue-500"
      />
      <Input
        required
        name="password"
        type="password"
        value={password}
        labelId="password"
        placeholder={t("enterPassword")}
        onChange={(e) => setPassword(e.target.value)}
        startIcon={<Lock className="w-5 h-5 " />}
        classes="border !border-blue-300  placeholder:text-base-400 focus-within:!border-blue-500"
      />
      <div className="flex items-center justify-between text-sm  relative z-10">
        <label className="flex items-center gap-3 cursor-pointer transition-colors">
          <input type="checkbox" className="w-4 h-4 accent-blue-500 rounded" />
          <span>{t("remember")}</span>
        </label>
        <a href="#" className=" font-medium transition-colors hover:underline">
          {t("forgotPassword")}
        </a>
      </div>
      <LanguageSwitcher
        classes="!flex items-center w-full !justify-between !border !border-gray-300 py-2 !bg-white shadow my-2 !text-black !justify-between"
        dropdownClasses="w-full !bg-white !border-gray-300 "
        btnClasses="!bg-white !text-black !hover:bg-gray-500"
      />
      <Button
        type="submit"
        disabled={isLoading}
        isLoading={isLoading}
        loadingText={t("loading")}
        classes="bg-base-500 hover:bg-base-600 py-2"
      >
        {t("login")}
      </Button>
      <div className="flex items-center mt-4 relative z-10 gap-1">
        <span className="text-sm text-black">{t("noAccount")}</span>
        <Anchor to={`/${locale}/register`} classes="text-sm">
          {t("register")}
        </Anchor>
      </div>
    </form>
  );
};

export default LoginForm;
