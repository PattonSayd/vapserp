import React from "react";
import Link from "next/link";
import { AnchorProps } from "@/types/ui/link";

const Anchor = ({ to, children, startIcon, endIcon, classes }: AnchorProps) => {
  return (
    <Link
      href={to}
      className={`inline-flex items-center gap-1 rounded-none ${classes || ""}`}
    >
      {startIcon}
      <span>{children}</span>
      {endIcon}
    </Link>
  );
};

export default Anchor;
