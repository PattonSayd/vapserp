"use client";
import React from "react";
import Input from "@/components/ui/input";
import { Search } from "lucide-react";

interface SearchInputProps {
  value: string;
  onChange: (value: string) => void;
  placeholder?: string;
}

const SearchInput: React.FC<SearchInputProps> = ({
  value,
  onChange,
  placeholder = "Search...",
}) => {
  return (
    <Input
      size="xs"
      endIcon={<Search size={14} className="text-base-400" />}
      classes="!w-[300px] !p-2 bg-white focus-within:!border-base-400"
      placeholder={placeholder}
      value={value}
      onChange={(e) => onChange(e.target.value)}
    />
  );
};

export default SearchInput;
