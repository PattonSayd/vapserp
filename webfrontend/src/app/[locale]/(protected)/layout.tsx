import React from "react";
import LayoutShell from "@/components/layout/lahout-shell";

const layout = ({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) => {
  return <LayoutShell>{children}</LayoutShell>;
};

export default layout;
