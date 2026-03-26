"use client";

import { Check } from "lucide-react";
import React, { useMemo, memo, useCallback } from "react";
import { CheckboxProps, CheckboxSize, LabelSize } from "@/types/ui/check-box";

const ICON_SIZES: Record<CheckboxSize, string> = { xs: "w-3 h-3", sm: "w-3.5 h-3.5", md: "w-4 h-4", lg: "w-5 h-5" };
const LABEL_SIZE_CLASSES: Record<LabelSize, string> = {
  xs: "text-[12px]", sm: "text-[14px]", md: "text-[16px]", lg: "text-[18px]",
};
const SIZE_CLASSES: Record<CheckboxSize, string> = {
  xs: "w-3 h-3 text-[12px]", sm: "w-4 h-4 text-[14px]", md: "w-5 h-5 text-[16px]", lg: "w-6 h-6 text-[18px]",
};

const getResponsiveClasses = <T,>(
  sizeProp: T | { base?: T; md?: T; lg?: T; xl?: T },
  classMap: Record<string, string>,
  defaultSize: T ): string => { if (typeof sizeProp === "string") {return classMap[sizeProp as string]}

  const responsiveProp = sizeProp as { base?: T; md?: T; lg?: T; xl?: T };
  const baseSize = responsiveProp.base || defaultSize;
  const mdSize = responsiveProp.md || baseSize;
  const lgSize = responsiveProp.lg || mdSize;
  const xlSize = responsiveProp.xl || lgSize;

  return `
    ${classMap[baseSize as string]}
    md:${classMap[mdSize as string].replace(/\s+/g, " md:")}
    lg:${classMap[lgSize as string].replace(/\s+/g, " lg:")}
    xl:${classMap[xlSize as string].replace(/\s+/g, " xl:")}
  `;
};

const getFlexClasses = (flexProp: string | { base?: string; md?: string; lg?: string; xl?: string } = "" ): string => {
  if (typeof flexProp === "string") {return flexProp}

  const baseFlex = flexProp.base || "";
  const mdFlex = flexProp.md || baseFlex;
  const lgFlex = flexProp.lg || mdFlex;
  const xlFlex = flexProp.xl || lgFlex;

  return `${baseFlex} ${mdFlex ? `md:${mdFlex}` : ""} ${lgFlex ? `lg:${lgFlex}` : ""} ${xlFlex ? `xl:${xlFlex}` : ""}`;
};

const Checkbox: React.FC<CheckboxProps> = memo(({
  id,
  name,
  label,
  classes = "",
  boxClassName = "",
  IconSize = "xs",
  labelSize = "xs",
  error,
  touched,
  checked,
  onChange,
  disabled,
  checkedIcon,
  inputAndLabelFlex,
  ...rest
}) => {
  const hasError = touched && error;
  const sizeClass = useMemo(() => getResponsiveClasses(IconSize, SIZE_CLASSES, "xs"),[IconSize]);
  const labelSizeClass = useMemo(() => getResponsiveClasses(labelSize, LABEL_SIZE_CLASSES, "xs"),[labelSize]);
  const flexClass = useMemo(() => getFlexClasses(inputAndLabelFlex),[inputAndLabelFlex]);
  const iconSizeClass = useMemo(() => getResponsiveClasses(IconSize, ICON_SIZES, "xs"),[IconSize]);
  const handleToggle = useCallback(() => {if (!disabled) {onChange(!checked)}}, [disabled, checked, onChange]);
  const inputId = id || name;

  return (
    <div className={`flex flex-col gap-1 h-fit ${classes}`}>
      <div className={`flex flex-row gap-2 items-center ${flexClass}`}>
        <div className="relative flex items-center">
          <input
            type="checkbox"
            id={inputId}
            name={name}
            checked={checked}
            disabled={disabled}
            onChange={handleToggle}
            className="sr-only"
            {...rest} />
          <div
            onClick={handleToggle}
            className={`flex items-center justify-center border-1 rounded cursor-pointer transition-colors ${sizeClass} ${
              checked
                ? "bg-base-400 border-base-400 hover:bg-base-500 hover:border-base-500"
                : "bg-white border-base-300 hover:border-base-400"} 
            ${disabled ? "opacity-50 cursor-not-allowed" : ""} ${boxClassName}`} >
            {checked &&
              (checkedIcon || (
                <Check className={`text-white ${iconSizeClass}`} strokeWidth={3} />
              ))}
          </div>
        </div>
        {label && (
          <label
            htmlFor={inputId}
            className={`font-medium text-gray-700 cursor-pointer select-none ${labelSizeClass}`} >
              {label}
          </label>
        )}
      </div>
      {hasError && (
        <div className="text-red-500 text-xs md:text-sm lg:text-base mt-1">
          {error}
        </div>
      )}
    </div>
  );
});

Checkbox.displayName = 'Checkbox';

export default Checkbox;