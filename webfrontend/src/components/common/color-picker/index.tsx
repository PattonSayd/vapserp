import React from "react";
import "@rc-component/color-picker/assets/index.css";
import RcColorPicker from "@rc-component/color-picker";
import type { Color } from "@rc-component/color-picker";
import { IColorPickerProps } from "@/types/common/data-grid";

const ColorPicker: React.FC<IColorPickerProps> = ({ value, onChange }) => {
  const handlePickerChange = (color: Color) => {
    const hexValue = color.toHexString();

    onChange(hexValue);
  };

  return (
    <div>
      <RcColorPicker
        value={value}
        onChange={handlePickerChange}
        disabledAlpha
      />
    </div>
  );
};

export default ColorPicker;
