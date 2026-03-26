export interface IProps {
  onAddClick?: () => void;
  isGroupingEnabled?: boolean;
  selectDisabled?: boolean;
  disabledActions?: {
    add?: boolean;
    edit?: boolean;
    delete?: boolean;
  };
  selectedItems?: string | string[];
  setSelectedItems?: React.Dispatch<React.SetStateAction<string | string[]>>;
  isColumnSearchEnabled?: boolean;
}
