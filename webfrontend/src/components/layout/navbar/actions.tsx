import React from "react";
import ThemeSwitcher from "@/components/common/theme-switcher";
import {
  Grip,
  Calculator,
  NotepadText,
  SquareCheckBig,
  CalendarDays,
  Clock,
  ShieldQuestion,
} from "lucide-react";

const Actions = () => {
  return (
    <div className="flex items-center gap-3 p-2 rounded-sm bg-base-400">
      <Calculator
        className="cursor-pointer hover:scale-120 transition-transform duration-200"
        size={16}
      />
      <NotepadText
        className="cursor-pointer hover:scale-120 transition-transform duration-200"
        size={16}
      />
      <SquareCheckBig
        className="cursor-pointer hover:scale-120 transition-transform duration-200"
        size={16}
      />
      <CalendarDays
        className="cursor-pointer hover:scale-120 transition-transform duration-200"
        size={16}
      />
      <Clock
        className="cursor-pointer hover:scale-120 transition-transform duration-200"
        size={16}
      />
      <ThemeSwitcher />
      <Grip
        className="cursor-pointer hover:scale-120 transition-transform duration-200"
        size={16}
      />
      <ShieldQuestion
        className="cursor-pointer hover:scale-120 transition-transform duration-200"
        size={16}
      />
    </div>
  );
};

export default Actions;
