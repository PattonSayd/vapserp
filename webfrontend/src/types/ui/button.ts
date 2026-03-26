import React from "react";

export interface ButtonProps
  extends React.ButtonHTMLAttributes<HTMLButtonElement> {
  classes?: string;
  isLoading?: boolean;
  loadingText?: string;
  endIcon?: React.ReactNode;
  startIcon?: React.ReactNode;
}
