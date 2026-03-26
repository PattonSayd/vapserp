import React, { useRef } from "react";
import { ITabContentProps } from "@/types/common/tabs";
import dynamic from "next/dynamic";

const tabComponentMap: Record<string, React.ComponentType | null> = {
  organization: dynamic(() => import("@/components/pages/tenants-list/tenants-list")),
  CREATE_ORGANIZATION: dynamic(() => import("@/components/pages/tenants-list/tenants-create"))
};

const TabContent: React.FC<ITabContentProps> = ({ tabKey }) => {
  const cache = useRef<Record<string, React.ReactNode>>({});

  if (!cache.current[tabKey]) {
    const Component = tabComponentMap[tabKey];
    cache.current[tabKey] = Component ? (
      <Component />
    ) : (
      <div>Seçilmiş tab üçün komponent tapılmadı.</div>
    );
  }

  return (
    <>
      {Object.entries(cache.current).map(([key, node]) => (
        <div key={key} hidden={key !== tabKey}>
          {node}
        </div>
      ))}
    </>
  );
};

export default TabContent;
