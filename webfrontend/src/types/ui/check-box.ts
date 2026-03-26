export type LabelSize = "xs" | "sm" | "md" | "lg";
export type CheckboxSize = "xs" | "sm" | "md" | "lg";
export interface CheckboxProps
  extends Omit<React.InputHTMLAttributes<HTMLInputElement>,"size" | "onChange"> {
  id?: string;
  name?: string;
  label?: string | React.ReactNode;
  classes?: string;
  boxClassName?: string;
  IconSize?: | CheckboxSize | { base?: CheckboxSize; md?: CheckboxSize; lg?: CheckboxSize; xl?: CheckboxSize }; 
  labelSize?: | LabelSize | { base?: LabelSize; md?: LabelSize; lg?: LabelSize; xl?: LabelSize };
  error?: string;
  touched?: boolean;
  checked?: boolean;
  onChange: (checked: boolean) => void;
  checkedIcon?: React.ReactNode;
  inputAndLabelFlex?: | string | { base?: string; md?: string; lg?: string; xl?: string };
};