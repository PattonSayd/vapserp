"use client";

import Image from "next/image";
import { useEffect } from "react";
import Anchor from "@/components/ui/link";
import { useUser } from "@/hooks/use-user";
import NavbarSearch from "./navbar-search";
import { IProps } from "@/types/ui/navbar";
import logo from "@/../public/logo-white.png";
import { userDropdownMenu } from "@/consts/navbar";
import Dropdown from "@/components/common/dropdown";
import { PanelRightClose, PanelRightOpen } from "lucide-react";
import LanguageSwitcher from "@/components/pages/login/language-switcher";

const Navbar = ({ isOpen, setIsOpen }: IProps) => {
  const { user } = useUser();

  useEffect(() => {
    if ( document.documentElement.getAttribute("data-theme") !== "minimal-blue") {
      document.documentElement.setAttribute("data-theme", "minimal-blue");
    }
  }, []);

  return (
    <nav className="flex items-center gap-2 bg-base-700 px-3 py-2 h-[55px] z-20 border-b border-base-300 shadow-lg">
      {/* Left section: sidebar toggle + logo */}
      <div className="flex-1 flex items-center gap-3">
        <div className="relative group">
          <div
            className="cursor-pointer p-1.5 rounded-md bg-base-400 flex justify-center hover:bg-base-500 transition-colors duration-150 text-white"
            onClick={() => setIsOpen(!isOpen)}
          >
            {isOpen ? ( <PanelRightOpen size={22} /> ) : ( <PanelRightClose size={22} />)}
          </div>
          {/* ToolTip */}
          <div
            className="absolute top-full left-1/2 -translate-x-1/2 mt-2 px-2 py-1 bg-base-800 text-white text-xs whitespace-nowrap rounded-md 
                    opacity-0 invisible pointer-events-none transition-opacity duration-200 group-hover:opacity-100 group-hover:visible z-50 shadow-md" >
            Ctrl + B
          </div>
        </div>
        <Anchor
          to="/"
          classes="font-bold flex items-center gap-2"
          startIcon={
            <Image
              src={logo}
              alt="Logo"
              width={50}
              height={40}
              loading="lazy"
              style={{ height: "auto", width: "50px" }}
            />
          }
        />
      </div>
      {/* Middle section: search bar (handled in NavbarSearch) */}
      <div className="flex-1 flex justify-center">
        <NavbarSearch />
      </div>
      {/* Right section: actions + user dropdown */}
      <div className="flex-1 flex justify-end gap-2 items-center text-white">
        <LanguageSwitcher shortLabel classes="hover:bg-base-500" />
        <Dropdown
          triggerMenu={{ title: user?.name || "Admin" }}
          dropdownMenu={userDropdownMenu}
          classes="p-1.5 bg-base-400 whitespace-nowrap rounded-md hover:bg-base-500 transition-colors"
        />
      </div>
    </nav>
  );
};

export default Navbar;
