import { StaticImageData } from "next/image";
import turkeyFlag from "../../public/icons/language-flag-icons/turkey-flag.png";
import russiaFlag from "../../public/icons/language-flag-icons/russia-flag.png";
import azerbaijanFlag from "../../public/icons/language-flag-icons/azerbaijan-bug-flag.png";
import usaFlag from "../../public/icons/language-flag-icons/united-states-of-america-flag.png";

export type LanguageCode = "tr" | "en" | "ru" | "az";

export interface LanguageOption {
  id: LanguageCode;
  title: string;
}

export const languageOptions: LanguageOption[] = [
  { id: "tr", title: "Türkçe" },
  { id: "en", title: "English" },
  { id: "ru", title: "Русский" },
  { id: "az", title: "Azərbaycan dili" },
];

export const flagIcons: Record<LanguageCode, StaticImageData> = {
  tr: turkeyFlag,
  en: usaFlag,
  ru: russiaFlag,
  az: azerbaijanFlag,
};
