"use client";

import Image from "next/image";
import Actions from "./actions";
import Anchor from "@/components/ui/link";
import NavbarSearch from "./navbar-search";
import { useUser } from "@/hooks/use-user";
import logo from "@/../public/logo-white.png";
import { userDropdownMenu } from "@/consts/navbar";
import logoDark from "@/../public/logo-black.png";
import React, { useEffect, useState } from "react";
import Dropdown from "@/components/common/dropdown";
import SidebarIcon from "@/../public/icons/icon-sidebar-white.png";
import LanguageSwitcher from "@/components/pages/login/language-switcher";

interface IProps {
  isOpen: boolean;
  setIsOpen: (isOpen: boolean) => void;
}

const Navbar = ({ isOpen, setIsOpen }: IProps) => {
  const { user } = useUser();
  const [theme, setTheme] = useState<string>("corporate-blue");

  useEffect(() => {
    const currentTheme =
      document.documentElement.dataset.theme || "corporate-blue";
    setTheme(currentTheme);

    const observer = new MutationObserver(() => {
      const newTheme =
        document.documentElement.dataset.theme || "corporate-blue";
      setTheme(newTheme);
    });

    observer.observe(document.documentElement, {
      attributes: true,
      attributeFilter: ["data-theme"],
    });

    return () => observer.disconnect();
  }, []);

  return (
    <nav className="flex items-center gap-2 bg-base-700 px-3 py-2 h-[55px] z-20 border-b-1 border-base-300">
      {/* Left section: sidebar toggle + logo */}
      <div className="flex-1 flex items-center gap-3">
        <div
          className="cursor-pointer p-1.5 rounded-sm bg-base-400 flex justify-center"
          onClick={() => setIsOpen(!isOpen)}
        >
          <Image
            alt="icon sidebar"
            src={SidebarIcon}
            width={15}
            height={10}
            loading="lazy"
            style={{ height: "auto", width: "12px" }}
          />
        </div>

        <Anchor
          to="/"
          classes="font-bold flex items-center gap-2"
          startIcon={
            <Image
              src={theme === "light" ? logoDark : logo}
              alt="Logo"
              loading="lazy"
              style={{ height: "auto", width: "50px" }}
            />
          }
        />
      </div>

      {/* Middle section: search bar */}
      <div className="flex-1 flex justify-center">
        <NavbarSearch />
      </div>

      {/* Right section: actions + user dropdown */}
      <div className="flex-1 flex justify-end gap-2 items-center">
        <Actions />
        <LanguageSwitcher shortLabel/>
        <Dropdown
          triggerMenu={{ title: user?.name || "Admin" }}
          dropdownMenu={userDropdownMenu}
          classes="p-1.5 bg-base-400 whitespace-nowrap"
        />
      </div>
    </nav>
  );
};

export default Navbar;
