"use client";
import { FC } from "react";
import Image from "next/image";
import { ChevronDown } from "lucide-react";
import { SidebarItemProps } from "@/types/common/sidebar";
import { useRouter } from "next/navigation";
import { useModuleTabs } from "@/store/module-tabs";

const SidebarItem: FC<SidebarItemProps> = ({
  module,
  isOpen,
  isActive,
  onClick,
}) => {
  const router = useRouter();
  const { addTab, setActiveTab } = useModuleTabs((state) => state);

  const handleClick = () => {
    if (module.submenus && module.submenus.length > 0) {
      onClick();
    } else {
      addTab(module);
      setActiveTab(module);
      router.push("/modules");
    }
  };

  return (
    <button
      onClick={handleClick}
      className={`flex items-center justify-between p-2 w-full cursor-pointer rounded-lg text-white transition-colors duration-150 ${
        isActive ? "bg-base-400 hover:bg-base-500" : "hover:bg-base-600"
      }`}
    >
      <div
        title={module.displayName}
        className={`flex items-center truncate gap-2 ${
          !isOpen ? "justify-center w-full" : ""
        }`}
      >
        <Image
          alt="Logo"
          width={16}
          height={16}
          src={"/icons/modules/" + module.icon + ".svg"}
          className="invert"
        />

        {isOpen && (
          <span className="text-sm truncate">{module.displayName}</span>
        )}
      </div>

      {isOpen && module.submenus && module.submenus?.length > 0 && (
        <ChevronDown
          size={18}
          className={`transform transition-transform duration-200 flex-shrink-0 text-white ${
            isActive ? "-rotate-90" : ""
          }`}
        />
      )}
    </button>
  );
};

export default SidebarItem;
