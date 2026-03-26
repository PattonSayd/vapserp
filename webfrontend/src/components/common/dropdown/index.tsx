"use client";
import Anchor from "@/components/ui/link";
import Button from "@/components/ui/button";
import { ChevronDown } from "lucide-react";
import React, { useState, useRef, useEffect } from "react";
import { DropdownProps, IDropdownMenuItem } from "@/types/ui/dropdown";

const Dropdown: React.FC<DropdownProps> = ({
  triggerMenu,
  dropdownMenu,
  endIcon = true,
  classes = "",
  currentTheme,
  dropdownClasses = "",
  btnClasses = ""
}) => {
  const [open, setOpen] = useState(false);
  const ref = useRef<HTMLDivElement>(null);

  // Close dropdown when clicking outside of it
  useEffect(() => {
    function handleClickOutside(event: MouseEvent) {
      if (ref.current && !ref.current.contains(event.target as Node)) {
        setOpen(false);
      }
    }
    document.addEventListener("mousedown", handleClickOutside);
    return () => {
      document.removeEventListener("mousedown", handleClickOutside);
    };
  }, []);

  // Close dropdown on Escape key press
  useEffect(() => {
    function handleKeyDown(event: KeyboardEvent) {
      if (event.key === "Escape") {
        setOpen(false);
      }
    }
    if (open) {
      document.addEventListener("keydown", handleKeyDown);
    }
    return () => {
      document.removeEventListener("keydown", handleKeyDown);
    };
  }, [open]);

  return (
    <div className="relative inline-block text-left" ref={ref}>
      {/* Trigger button */}
      <div
        className={`flex items-center justify-between gap-1 rounded-sm cursor-pointer transition-colors ${classes}`}
        onClick={() => setOpen((o) => !o)}
        onKeyDown={(e) => {
          if (e.key === "Enter" || e.key === " ") {
            e.preventDefault();
            setOpen((o) => !o);
          }
        }}
      >
        <div className="flex items-center gap-1">
          {triggerMenu.startIcon}
          <span className="hidden sm:inline text-sm">{triggerMenu.title}</span>
        </div>
        {endIcon && (
          <ChevronDown
            className={`w-4 h-4 transition-transform duration-200 ${
              open ? "rotate-180" : "rotate-0"
            }`}
          />
        )}
      </div>

      {/* Dropdown menu */}
      {open && (
        <ul
          className={`absolute right-0 top-6 mt-4 w-40 bg-base-400 rounded-sm shadow-lg border border-base-300 z-50 menu grid grid-cols-1 max-h-[400px] overflow-auto ${dropdownClasses}`}
        >
          {dropdownMenu.map(
            ({ id, title, icon, link, action }: IDropdownMenuItem) => (
              <li
                key={id}
                className="text-xs cursor-pointer border-b border-base-100"
              >
                {/* If menu item is a link */}
                {link ? (
                  <Anchor to={link} startIcon={icon}>
                    {title}
                  </Anchor>
                ) : (
                  /* If menu item is an action */
                  <Button
                    onClick={() => {
                      action?.();
                      setOpen(false); // close dropdown after action
                    }}
                    classes={`w-full cursor-pointer flex gap-2 px-2 py-2 rounded text-base-300 justify-start ${btnClasses} ${
                      currentTheme?.toLowerCase() === id?.toLocaleLowerCase()
                        ? "bg-base-500"
                        : ""
                    }`}
                  >
                    {icon && <span>{icon}</span>}
                    {title}
                  </Button>
                )}
              </li>
            )
          )}
        </ul>
      )}
    </div>
  );
};

export default Dropdown;
