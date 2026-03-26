"use client";
import { FC } from "react";
import Image from "next/image";
import { ChevronDown } from "lucide-react";
import { SidebarItemProps } from "@/types/common/sidebar";

const SidebarItem: FC<SidebarItemProps> = ({
  module,
  isOpen,
  isActive,
  onClick,
}) => {
  return (
    <button
      onClick={onClick}
      className="flex items-center justify-between p-2 w-full cursor-pointer rounded-sm hover:bg-base-600"
    >
      {/* Icon + Module Name (if sidebar is open) */}
      <div
        title={module.displayName}
        className={`flex items-center truncate gap-2 ${
          !isOpen ? "justify-center w-full" : ""
        }`}
      >
        {/* Sidebar icon */}
        <Image
          alt="Logo"
          width={16}
          height={16}
          src={"/icons/modules/" + module.icon + ".svg"}
          className="invert"
        />

        {/* Display name only visible if sidebar is expanded */}
        {isOpen && (
          <span className="text-sm truncate">{module.displayName}</span>
        )}
      </div>

      {/* Chevron only shows if sidebar is open AND module has submenus */}
      {isOpen && module.submenus && module.submenus?.length > 0 && (
        <ChevronDown
          size={18}
          className={`transform transition-transform duration-200 flex-shrink-0 ${
            isActive ? "-rotate-90" : ""
          }`}
        />
      )}
    </button>
  );
};

export default SidebarItem;
