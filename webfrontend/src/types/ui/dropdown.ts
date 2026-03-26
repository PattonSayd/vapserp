import { ReactNode } from "react";

export type IDropdownMenuItem = {
  id: string;
  title: string;
  icon?: React.ReactNode;
  link?: string;
  action?: () => void;
};
export interface ITriggerMenu {
  startIcon?: ReactNode;
  title?: string;
  isHideTitle?: boolean;
}

export interface DropdownProps {
  endIcon?: boolean;
  classes?: string;
  btnClasses?: string;
  currentTheme?: string;
  dropdownClasses?: string;
  triggerMenu: ITriggerMenu;
  dropdownMenu: IDropdownMenuItem[];
}
