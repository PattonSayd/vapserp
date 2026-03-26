"use client";
import React from "react";
import Image from "next/image";
import Dropdown from "@/components/common/dropdown";
import { useRouter, usePathname } from "next/navigation";
import { IDropdownMenuItem } from "@/types/ui/dropdown";
import { languageOptions, flagIcons, LanguageCode } from "@/consts/languages";

interface IProps {
  dropdownClasses?: string;
  classes?: string;
  btnClasses?: string;
  shortLabel?: boolean;
}

const LanguageSwitcher = ({
  dropdownClasses = "",
  classes = "",
  btnClasses = "",
  shortLabel = false,
}: IProps) => {
  const router = useRouter();
  const pathname = usePathname();

  const currentLang = (pathname?.split("/")[1] as LanguageCode) || "az";

  const handleChange = (langCode: LanguageCode) => {
    const segments = pathname?.split("/") || [];
    segments[1] = langCode;
    const newPath = "/" + segments.slice(1).join("/");
    router.push(newPath);
  };

  const dropdownMenu: IDropdownMenuItem[] = languageOptions
    .filter((lang) => lang.id !== currentLang) 
    .map((lang) => ({
      id: lang.id,
      title: lang.title,
      icon: (
        <Image
          src={flagIcons[lang.id]}
          alt={lang.title}
          width={20}
          height={20}
          className="rounded-full"
        />
      ),
      action: () => handleChange(lang.id),
    }));

  const selected =
    languageOptions.find((l) => l.id === currentLang) || languageOptions[0];

  return (
    <Dropdown
      triggerMenu={{
        title: shortLabel ? selected.id.toUpperCase() : selected.title,
        startIcon: (
          <Image
            src={flagIcons[selected.id]}
            alt={selected.title}
            width={18}
            height={18}
            className="rounded-full"
          />
        ),
      }}
      dropdownMenu={dropdownMenu}
      dropdownClasses={dropdownClasses}
      btnClasses={btnClasses}
      endIcon={true}
      classes={`p-1.5 bg-base-400 whitespace-nowrap ${classes}`}
      currentTheme={currentLang}
    />
  );
}


export default LanguageSwitcher;