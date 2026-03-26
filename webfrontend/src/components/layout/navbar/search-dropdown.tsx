import React, { useEffect, useRef } from "react";
import Image from "next/image";
import { ExtendedSearchDropdownProps } from "@/types/common/sidebar";

const SearchDropdown: React.FC<ExtendedSearchDropdownProps> = ({
  open,
  dropdownRef,
  results,
  onSelect,
  activeIndex = -1,
}) => {
  const itemRefs = useRef<(HTMLDivElement | null)[]>([]);

  useEffect(() => {
    if (activeIndex >= 0 && itemRefs.current[activeIndex]) {
      itemRefs.current[activeIndex]?.scrollIntoView({
        block: "nearest",
      });
    }
  }, [activeIndex]);

  if (!open) return null;

  return (
    <>
      {results.length > 0 && (
        <div
          ref={dropdownRef}
          className="absolute left-0 right-0 top-9 bg-base-300 shadow-xl rounded-sm z-50 max-h-72 overflow-auto border border-base-300"
        >
          {results.map((item, idx) => (
            <div
              key={item.id || idx}
              ref={(el) => {
                itemRefs.current[idx] = el;
              }}
              className={`flex items-center gap-2 px-4 py-2 cursor-pointer transition-all group text-white ${
                idx === activeIndex
                  ? "border-l-4 border-base-200"
                  : "hover:border-l-4 border-base-200"
              }`}
              onClick={() => onSelect(item)}
            >
              <Image
                alt="Logo"
                width={16}
                height={16}
                className="invert"
                src={"/icons/modules/" + item.icon + ".svg"}
              />
              <span className="font-medium text-base-content truncate text-sm">
                {item.displayName}
              </span>
            </div>
          ))}
        </div>
      )}
    </>
  );
};

export default SearchDropdown;
