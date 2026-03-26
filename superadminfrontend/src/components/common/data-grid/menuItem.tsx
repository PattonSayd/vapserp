"use client";
import React from "react";

const MenuItem: React.FC<{
  icon: React.ReactNode;
  label: string;
  onClick: () => void;
}> = ({ icon, label, onClick }) => (
  <div
    className="menu-item"
    role="menuitem"
    tabIndex={0}
    onKeyDown={(e) => {
      if (e.key === "Enter" || e.key === " ") {
        e.preventDefault();
        onClick();
      }
    }}
    onClick={(e) => {
      e.stopPropagation();
      onClick();
    }}
  >
    <span style={{ display: "flex", width: 16, justifyContent: "center" }}>
      {icon}
    </span>
    <span className="mi-label">{label}</span>
  </div>
);

export default MenuItem;