"use client";
import React, { useEffect, useRef, useState } from "react";
import { createPortal } from "react-dom";
import { ContextMenuAction, RowId } from "@/types/common/data-grid";
import * as LucideIcons from "lucide-react";
import { LucideIcon } from "lucide-react";

interface ContextMenuProps<T = Record<string, unknown>> {
  visible: boolean;
  x: number;
  y: number;
  actions: ContextMenuAction[];
  rowData: T;
  rowId: RowId;
  onClose: () => void;
}

const ContextMenu = <T = Record<string, unknown>>({
  visible,
  x,
  y,
  actions,
  rowData,
  rowId,
  onClose,
}: ContextMenuProps<T>) => {
  const menuRef = useRef<HTMLDivElement>(null);
  const [isClient, setIsClient] = useState(false);
  const [position, setPosition] = useState({ x: 0, y: 0 });
  

  useEffect(() => {
    setIsClient(true);
  }, []);

  useEffect(() => {
    if (!visible || !isClient) return;
    const updatePosition = () => {
      const rect = menuRef.current?.getBoundingClientRect();
      if (rect) {
        let newX = x;
        let newY = y;
        
      
        if (newX + rect.width > window.innerWidth) {
          newX = window.innerWidth - rect.width - 10;
        }
        
        if (newY + rect.height > window.innerHeight) {
          newY = window.innerHeight - rect.height - 10;
        }
        
        setPosition({ x: newX, y: newY });
      } else {
        setPosition({ x, y });
      }
    };
    
    const timeoutId = setTimeout(updatePosition, 10);
    
    return () => clearTimeout(timeoutId);
  }, [visible, x, y, isClient]);

  useEffect(() => {
    if (!visible || !isClient) return;

    const handleClickOutside = (event: MouseEvent) => {
      if (menuRef.current && !menuRef.current.contains(event.target as Node)) {
        onClose();
      }
    };

    const handleEscape = (event: KeyboardEvent) => {
      if (event.key === "Escape") {
        onClose();
      }
    };

    const handleResize = () => {
      onClose();
    };

    const handleScroll = () => {
      onClose();
    };

    const timeoutId = setTimeout(() => {
      document.addEventListener("click", handleClickOutside, true);
      document.addEventListener("keydown", handleEscape);
      window.addEventListener("resize", handleResize);
      window.addEventListener("scroll", handleScroll, true);
    }, 100);

    return () => {
      clearTimeout(timeoutId);
      document.removeEventListener("click", handleClickOutside, true);
      document.removeEventListener("keydown", handleEscape);
      window.removeEventListener("resize", handleResize);
      window.removeEventListener("scroll", handleScroll, true);
    };
  }, [visible, onClose, isClient]);

  if (!visible || actions.length === 0 || !isClient) {
    return null;
  }

  const menuContent = (
    <div
      ref={menuRef}
      className="fixed z-[9999] bg-white border border-gray-200 rounded-md shadow-lg py-1 min-w-[120px]"
      style={{
        left: `${position.x}px`,
        top: `${position.y}px`,
      }}
    >
      {actions.map((action, index) => {
        const IconComponent = action.icon 
          ? (LucideIcons as unknown as Record<string, LucideIcon>)[action.icon]
          : null;
        
        return (
          <button
            key={action.id ?? index}
            className={`w-full px-3 py-2 text-left text-sm hover:bg-gray-100 flex items-center gap-2 ${
              action.disabled ? "opacity-50 cursor-not-allowed" : "cursor-pointer"
            }`}
            onClick={() => {
              if (!action.disabled) {
                action.action(rowData as Record<string, unknown>, rowId);
                onClose();
              }
            }}
            disabled={action.disabled}
          >
            {IconComponent && (
              <IconComponent className="text-gray-500" size={16} />
            )}
            <span>{action.title}</span>
          </button>
        );
      })}
    </div>
  );

  return typeof window !== "undefined" ? createPortal(menuContent, document.body) : null;
};

export default ContextMenu;
