import React from "react";
import Image from "next/image";
import { ITabButtonProps } from "@/types/common/tabs";

const TabButton: React.FC<ITabButtonProps> = ({ tab, isActive, onRemove }) => (
  <div
    className={`group relative flex items-center gap-1.5 px-3 py-2 text-[12px] transition whitespace-nowrap rounded-md border-b-2 font-medium cursor-pointer 
      ${
        isActive
          ? "bg-base-500 text-white border-base-500 shadow-md"
          : "bg-base-200 text-gray-700 hover:bg-base-400 border-transparent hover:shadow-sm"
      }`}
    style={{ minWidth: 100 }}
    // Allow closing the tab with middle mouse button
    onMouseUp={(e) => {
      if (e.button === 1) {
        e.preventDefault();
        e.stopPropagation();
        onRemove();
      }
    }}
  >
    {/* Tab icon */}
    <Image
      alt="Logo"
      width={16}
      height={16}
      src={"/icons/modules/" + tab.icon + ".svg"}
      className={isActive ? "invert" : "invert-0"}
    />

    {/* Tab name */}
    {tab.displayName}

    {/* Remove (close) button */}
    <span
      onClick={(e) => {
        e.preventDefault();
        e.stopPropagation();
        onRemove();
      }}
      aria-label={`Delete ${tab.displayName}`}
      title={`Delete ${tab.displayName}`}
      className={`ml-2 cursor-pointer font-extrabold text-base leading-none transition ${
        isActive
          ? "text-white hover:text-base-100"
          : "text-gray-500 hover:text-base-500"
      }`}
    >
      ×
    </span>
  </div>
);

export default TabButton;
