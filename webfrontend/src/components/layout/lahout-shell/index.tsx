"use client";
import Navbar from "@/components/layout/navbar";
import Sidebar from "@/components/common/sidebar";
import React, { useState, useEffect } from "react";

type LayoutShellProps = {
  children: React.ReactNode;
};

const LayoutShell: React.FC<LayoutShellProps> = ({ children }) => {
  const [isOpen, setIsOpen] = useState<boolean>(true);

  useEffect(() => {
    const handleKeyDown = (event: KeyboardEvent) => {
      if ((event.ctrlKey || event.metaKey) && event.key.toLowerCase() === "b") {
        event.preventDefault();
        setIsOpen((prev) => !prev);
      }
    };

    window.addEventListener("keydown", handleKeyDown);
    return () => {
      window.removeEventListener("keydown", handleKeyDown);
    };
  }, []);

  return (
    <>
      <div className="fixed top-0 left-0 right-0 z-50">
        <Navbar isOpen={isOpen} setIsOpen={setIsOpen} />
      </div>

      <div className="flex h-screen pt-[55px] overflow-y-auto">
        <div className="flex-shrink-0">
          <Sidebar isOpen={isOpen} />
        </div>

        <div className="flex-1 overflow-auto">{children}</div>
      </div>
    </>
  );
};

export default LayoutShell;
