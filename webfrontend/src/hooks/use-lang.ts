"use client";
import { usePathname } from "next/navigation";

const useLang = (): string => {
  const pathname = usePathname();
  if (!pathname) return "az";
  const lang = pathname.split("/")[1];
  const LANGS = ["az", "en", "ru", "tr"];
  return LANGS.includes(lang) ? lang : "az";
};

export default useLang;
