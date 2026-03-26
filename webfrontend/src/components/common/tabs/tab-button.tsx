import React from "react";
import Image from "next/image";
import { ITabButtonProps } from "@/types/common/tabs";

const TabButton: React.FC<ITabButtonProps> = ({ tab, isActive, onRemove }) => (
  <div
    className={`group relative flex items-center gap-1 p-2 text-[12px] transition whitespace-nowrap rounded-none ${
      isActive ? "bg-base-400" : "bg-base-100"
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
      className={isActive ? "invert" : "invert-[0]"}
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
      className="ml-2 cursor-pointer font-bold text-sm leading-none transition"
    >
      ×
    </span>
  </div>
);

export default TabButton;
