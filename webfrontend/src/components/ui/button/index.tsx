import React, { useState } from "react";
import { ButtonProps } from "@/types/ui/button";

const Button = ({
  children,
  onClick,
  startIcon,
  endIcon,
  type = "button",
  classes = "",
  isLoading = false,
  loadingText = "Loading...",
  disabled = false,
}: ButtonProps & {
  isLoading?: boolean;
  loadingText?: string;
  disabled?: boolean;
}) => {
  const [isClicked, setIsClicked] = useState(false);

  const handleClick = (e: React.MouseEvent<HTMLButtonElement>) => {
    setIsClicked(true);
    if (onClick) onClick(e);
    setTimeout(() => setIsClicked(false), 100);
  };

  return (
    <button
      onClick={handleClick}
      type={type}
      disabled={isLoading || disabled}
      className={`${classes} flex gap-1 items-center p-2 rounded-sm cursor-pointer text-sm justify-center relative overflow-hidden transition-all duration-150 bg-base-400 hover:bg-base-500 ${
        isClicked ? "scale-95" : "scale-100"
      } ${isLoading || disabled ? "opacity-70 !cursor-not-allowed" : ""}`}
    >
      {isLoading ? (
        <span className="animate-pulse">{loadingText}</span>
      ) : (
        <>
          {startIcon && <span className="icon">{startIcon}</span>}
          {children}
          {endIcon && <span className="icon">{endIcon}</span>}
        </>
      )}
    </button>
  );
};

export default Button;
