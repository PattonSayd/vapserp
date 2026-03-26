"use client";
import { Search } from "lucide-react";
import Input from "@/components/ui/input";
import { useRouter } from "next/navigation";
import { useModules } from "@/store/modules";
import searchMenu from "@/utils/search-menu";
import { IModule } from "@/types/api/modules";
import SearchDropdown from "./search-dropdown";
import { useModuleTabs } from "@/store/module-tabs";
import React, { useState, useRef, useEffect, useCallback } from "react";

const NavbarSearch = () => {
  const router = useRouter();
  const [open, setOpen] = useState(false);
  const [search, setSearch] = useState("");
  const [activeIndex, setActiveIndex] = useState(-1);
  const inputRef = useRef<HTMLInputElement>(null);
  const dropdownRef = useRef<HTMLDivElement>(null);
  const modules = useModules((s) => s.modules) || [];
  const [results, setResults] = useState<IModule[]>([]);
  const { addTab, setActiveTab } = useModuleTabs((state) => state);

  const handleSearch = (e: React.ChangeEvent<HTMLInputElement>) => {
    const val = e.target.value;
    setSearch(val);
    setResults(searchMenu(modules, val.trim() ? val : ""));
    setActiveIndex(-1);
    setOpen(true);
  };

  // module select
  const handleSelect = useCallback(
    (item: IModule) => {
      addTab(item);
      setActiveTab(item);
      setSearch("");
      setResults([]);
      setOpen(false);
      router.push("/modules");
    },
    [addTab, setActiveTab, router]
  );

  // Esc/Enter
  const handleKeyDown = useCallback(
    (e: KeyboardEvent) => {
      if (!open) return;

      if (e.key === "ArrowDown" && results.length > 0) {
        e.preventDefault();
        setActiveIndex((prev) => (prev + 1) % results.length);
      } else if (e.key === "ArrowUp" && results.length > 0) {
        e.preventDefault();
        setActiveIndex((prev) => (prev <= 0 ? results.length - 1 : prev - 1));
      } else if (e.key === "Enter" && activeIndex >= 0) {
        e.preventDefault();
        handleSelect(results[activeIndex]);
      } else if (e.key === "Escape") {
        e.preventDefault();
        setSearch("");
        setActiveIndex(-1);
        if (search.trim() && results.length === 0) {
          setSearch("");
        }

        setOpen(false);
        setActiveIndex(-1);
      }
    },
    [open, results, activeIndex, search, handleSelect]
  );

  useEffect(() => {
    const handleClickOutside = (event: MouseEvent) => {
      const inputEl = inputRef.current;
      const dropdownEl = dropdownRef.current;
      if (
        open &&
        inputEl &&
        dropdownEl &&
        !inputEl.contains(event.target as Node) &&
        !dropdownEl.contains(event.target as Node)
      ) {
        setOpen(false);
        setActiveIndex(-1);
      }
    };

    document.addEventListener("mousedown", handleClickOutside);
    document.addEventListener("keydown", handleKeyDown);
    return () => {
      document.removeEventListener("mousedown", handleClickOutside);
      document.removeEventListener("keydown", handleKeyDown);
    };
  }, [open, results, activeIndex, search, handleSelect, handleKeyDown]);

  return (
    <div className="relative w-full max-w-md">
      <Input
        name="search"
        value={search}
        ref={inputRef}
        placeholder="Axtar..."
        onChange={handleSearch}
        startIcon={<Search size={16} />}
        onFocus={() => {
          setResults(searchMenu(modules, ""));
          setOpen(true);
          setActiveIndex(-1);
        }}
        classes="w-full bg-base-400 text-sm !border-transparent !h-7"
      />
      <SearchDropdown
        open={open}
        dropdownRef={dropdownRef}
        results={results}
        activeIndex={activeIndex}
        onSelect={handleSelect}
      />
    </div>
  );
};

export default NavbarSearch;
