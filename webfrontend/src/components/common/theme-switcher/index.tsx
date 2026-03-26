"use client";
import Dropdown from "../dropdown";
import { Palette } from "lucide-react";
import { myThemes } from "@/consts/all-themes";
import React, { useEffect, useState } from "react";

export default function ThemeSwitcher() {
  const [currentTheme, setCurrentTheme] = useState(() => {
    if (typeof window !== "undefined") {
      const savedTheme = localStorage.getItem("theme");
      if (savedTheme && myThemes.find((t) => t.name === savedTheme)) {
        return savedTheme;
      }
    }

    return "corporate-blue";
  });

  useEffect(() => {
    document.documentElement.setAttribute("data-theme", currentTheme);
  }, [currentTheme]);

  const handleThemeChange = (newTheme: string) => {
    document.documentElement.setAttribute("data-theme", newTheme);
    localStorage.setItem("theme", newTheme);
    setCurrentTheme(newTheme);
  };

  const dropdownMenuItems = myThemes.map((t) => ({
    id: t.name,
    title: t.displayName,
    icon: t.icon,
    action: () => handleThemeChange(t.name),
  }));

  return (
    <Dropdown
      triggerMenu={{
        startIcon: (
          <Palette
            size={16}
            className="cursor-pointer hover:scale-120 transition-transform duration-200"
          />
        ),
        isHideTitle: true,
      }}
      dropdownMenu={dropdownMenuItems}
      endIcon={false}
      currentTheme={currentTheme}
    />
  );
}
