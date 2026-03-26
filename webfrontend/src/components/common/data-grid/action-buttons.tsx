"use client";
import React from "react";
import Button from "@/components/ui/button";
import { ActionButtonsProps } from "@/types/common/data-grid";

const ActionButtons = ({ buttons }: ActionButtonsProps) => {
  return (
    <div className="flex flex-row gap-2">
      {buttons.map(
        (btn, i) =>
          btn.disabled || (
            <Button
              key={i}
              type="button"
              classes={`!p-1.5 !h-fit !bg-white !text-black border-1 border-base-300 !flex !flex-row ${
                btn.disabled ? "opacity-50 cursor-not-allowed" : ""
              }`}
              aria-label={btn.label}
              onClick={btn.onClick}
              disabled={btn.disabled}
            >
              {btn.icon}
            </Button>
          )
      )}
    </div>
  );
};

export default ActionButtons;
