"use client";

import Input from "@/components/ui/input";
import React, { useState, useEffect, useRef } from "react";

const hslToHex = (h: number, s: number, l: number): string => {
  l /= 100;
  const a = (s * Math.min(l, 1 - l)) / 100;
  const f = (n: number) => {
    const k = (n + h / 30) % 12;
    const color = l - a * Math.max(Math.min(k - 3, 9 - k, 1), -1);
    return Math.round(255 * color)
      .toString(16)
      .padStart(2, "0");
  };
  return `#${f(0)}${f(8)}${f(4)}`;
};

const hexToHsl = (hex: string): { h: number; s: number; l: number } => {
  let r = 0,
    g = 0,
    b = 0;
  if (hex.length === 4) {
    r = parseInt(hex[1] + hex[1], 16);
    g = parseInt(hex[2] + hex[2], 16);
    b = parseInt(hex[3] + hex[3], 16);
  } else if (hex.length === 7) {
    r = parseInt(hex[1] + hex[2], 16);
    g = parseInt(hex[3] + hex[4], 16);
    b = parseInt(hex[5] + hex[6], 16);
  }
  r /= 255;
  g /= 255;
  b /= 255;
  const max = Math.max(r, g, b),
    min = Math.min(r, g, b);
  let h = 0;
let s = 0;
const l = (max + min) / 2;

if (max !== min) {
  const d = max - min;
  s = l > 0.5 ? d / (2 - max - min) : d / (max + min);
  switch (max) {
    case r:
      h = ((g - b) / d + (g < b ? 6 : 0)) / 6;
      break;
    case g:
      h = ((b - r) / d + 2) / 6;
      break;
    case b:
      h = ((r - g) / d + 4) / 6;
      break;
  }
}

  return {
    h: Math.round(h * 360),
    s: Math.round(s * 100),
    l: Math.round(l * 100),
  };
};

interface CustomColorPickerProps {
  label?: string;
  name: string;
  value: string;
  onChange: (e: { target: { name: string; value: string } }) => void;
  error?: string;
  touched?: boolean;
}

const BrandСolorPicker: React.FC<CustomColorPickerProps> = ({
  label = "Brand Color",
  name,
  value,
  onChange,
  error,
  touched,
}) => {
  const [isPaletteOpen, setIsPaletteOpen] = useState(false);
  const [inputValue, setInputValue] = useState(value);
  const paletteRef = useRef<HTMLDivElement>(null);

  const initialHsl = hexToHsl(value);
  const [hue, setHue] = useState(initialHsl.h);
  const [saturation, setSaturation] = useState(initialHsl.s);
  const [lightness, setLightness] = useState(initialHsl.l);

  useEffect(() => {
    setInputValue(value);
    const hsl = hexToHsl(value);
    setHue(hsl.h);
    setSaturation(hsl.s);
    setLightness(hsl.l);
  }, [value]);

  useEffect(() => {
    const handleClickOutside = (event: MouseEvent) => {
      if (
        paletteRef.current &&
        !paletteRef.current.contains(event.target as Node)
      ) {
        setIsPaletteOpen(false);
      }
    };
    if (isPaletteOpen) {
      document.addEventListener("mousedown", handleClickOutside);
    }
    return () => document.removeEventListener("mousedown", handleClickOutside);
  }, [isPaletteOpen]);

  const handleColorChange = (
    newHue: number,
    newSaturation: number,
    newLightness: number
  ) => {
    setHue(newHue);
    setSaturation(newSaturation);
    setLightness(newLightness);
    const hex = hslToHex(newHue, newSaturation, newLightness);
    setInputValue(hex);
    onChange({ target: { name, value: hex } });
  };

  const handleInputChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const val = e.target.value;
    setInputValue(val);
    if (/^#[0-9A-F]{6}$/i.test(val)) {
      onChange({ target: { name, value: val } });
      const hsl = hexToHsl(val);
      setHue(hsl.h);
      setSaturation(hsl.s);
      setLightness(hsl.l);
    }
  };

  return (
    <div className="flex flex-col gap-1 relative w-fit">
      <label className="text-sm font-medium text-gray-700">{label}</label>
      <div className="flex items-center gap-3">
        <div
          className="w-9 h-9 rounded-md border-2 border-gray-300 shadow-sm cursor-pointer"
          style={{ backgroundColor: value }}
          onClick={() => setIsPaletteOpen(!isPaletteOpen)}
        />
        <Input
          type="text"
          name={name}
          onChange={handleInputChange}
          value={inputValue}
          classes={`px-3 rounded-md focus:outline-none border !w-[100px] ${
            error && touched ? "border-red-500" : "border-gray-300"
          }`}
          size="sm"
          placeholder="#0052CC"
        />
      </div>

      {error && touched && (
        <div className="text-red-500 text-xs mt-1">{error}</div>
      )}

      {isPaletteOpen && (
        <div
          ref={paletteRef}
          className="absolute left-0 bottom-full mt-2 z-50 bg-white shadow-xl rounded-lg p-4 border border-gray-200"
        >
          <div
            className="w-full h-32 rounded-md mb-3 cursor-crosshair"
            style={{
              background: `linear-gradient(to top, #000, hsl(${hue}, 100%, 50%)), linear-gradient(to right, #fff, hsl(${hue}, 100%, 50%))`,
            }}
            onClick={(e) => {
              const rect = e.currentTarget.getBoundingClientRect();
              const x = e.clientX - rect.left;
              const y = e.clientY - rect.top;
              const newSaturation = (x / rect.width) * 100;
              const newLightness = 100 - (y / rect.height) * 100;
              handleColorChange(hue, newSaturation, newLightness);
            }}
          />
          <input
            type="range"
            min="0"
            max="360"
            value={hue}
            onChange={(e) =>
              handleColorChange(Number(e.target.value), saturation, lightness)
            }
            className="w-full h-2 rounded-lg appearance-none cursor-pointer"
            style={{
              background: `linear-gradient(to right, 
                hsl(0, 100%, 50%), 
                hsl(60, 100%, 50%), 
                hsl(120, 100%, 50%), 
                hsl(180, 100%, 50%), 
                hsl(240, 100%, 50%), 
                hsl(300, 100%, 50%), 
                hsl(360, 100%, 50%))`,
            }}
          />
        </div>
      )}
    </div>
  );
};

export default BrandСolorPicker;
