"use client";
import React from "react";
import { LocalProps } from "@/types/api/registration-organization/number-confirmation-types";

const CodeInput = React.memo(
  ({ code, error, inputRefs, onChange, setCode }: LocalProps) => {
    const handlePaste = (e: React.ClipboardEvent<HTMLInputElement>, startIndex: number) => {
      e.preventDefault();
      const pasted = e.clipboardData.getData("text") || "";
      const digits = pasted.replace(/\D/g, "").split("").slice(0, 6 - startIndex);
      if (digits.length === 0) return;
      // new array add in one at time start with startIndex
      const newCode = [...code];
      digits.forEach((d, i) => {
        const idx = startIndex + i;
        if (idx < 6) newCode[idx] = d;
      });
      // render state
      setCode(newCode);
      // focus next input or delete focus full all inpur
      setTimeout(() => {
        const nextIndex = startIndex + digits.length;
        if (nextIndex < 6) {
          inputRefs.current[nextIndex]?.focus();
        } else {
          inputRefs.current[5]?.blur();
        }
      }, 0);
    };

    return (
      <div className="flex flex-col gap-2">
        <div className="flex justify-center gap-3">
          {code.map((num, index) => (
            <input
              key={index}
              ref={(el) => {
                if (el) inputRefs.current[index] = el;
              }}
              type="text"
              inputMode="numeric"
              maxLength={1}
              value={num}
              onChange={(e) => onChange(index, e.target.value)}
              onPaste={(e) => handlePaste(e, index)}
              className={`w-12 h-12 text-center border rounded-md text-xl font-semibold transition-all focus:outline-none bg-white ${
                error
                  ? "border-[#DE350B] text-[#DE350B]"
                  : "border-[#DFE1E6] focus:border-[#0052CC]"
              }`}
            />
          ))}
        </div>
        {error ? ( <p className="text-[#DE350B] text-sm font-medium mb-1">{error}</p> ) : ( <p className="text-transparent text-sm font-medium mb-1">asd</p> )}
      </div>
    );
  }
);

CodeInput.displayName = "CodeInput";
export default CodeInput;
