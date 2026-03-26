"use client";
import "swiper/css";
import "swiper/css/free-mode";
import "swiper/css/mousewheel";
import TabButton from "./tab-button";
import { useRef, useEffect } from "react";
import { Swiper, SwiperSlide } from "swiper/react";
import { useModuleTabs } from "@/store/module-tabs";
import { FreeMode, Mousewheel } from "swiper/modules";
import type { Swiper as SwiperClass } from "swiper/types";

const TabContainer = () => {
  const swiperRef = useRef<SwiperClass | null>(null);
  const { tabs, setTabs, activeTab, setActiveTab } = useModuleTabs(
    (state) => state
  );

  useEffect(() => {
    if (!activeTab || !swiperRef.current) return;
    const activeTabIndex = tabs.findIndex((tab) => tab.id === activeTab.id);
    if (activeTabIndex !== -1) {
      swiperRef.current.slideTo(activeTabIndex, 300);
    }
  }, [activeTab, tabs]);

  // If no tabs are open, display a fallback message
  if (!tabs.length) {
    return (
      <div className="w-full h-64 flex items-center justify-center">
        <div className="text-center text-gray-600">
          <div className="text-2xl font-semibold mb-2 text-base-500">
            Tapılmadı
          </div>
          <div>Açıq modul tapılmadı və ya səhifə mövcud deyil.</div>
        </div>
      </div>
    );
  }

  // Removes a tab and updates the activeTab if needed
  const removeTab = (tabToRemove: { id?: string }) => {
    const filteredTabs = tabs.filter((t) => t.id !== tabToRemove.id);
    setTabs(filteredTabs);

    // If the removed tab was active, activate the last remaining tab (or none)
    if (activeTab?.id === tabToRemove.id) {
      if (filteredTabs.length) {
        setActiveTab(filteredTabs[Math.max(0, filteredTabs.length - 1)]);
      } else {
        setActiveTab(null);
      }
    }
  };

  return (
    <div className="w-full bg-base-50 border-b border-base-300 shadow-sm tab-swiper relative p-1">
      <Swiper
        slidesPerView="auto"
        freeMode
        mousewheel
        spaceBetween={6}
        modules={[FreeMode, Mousewheel]}
        className="w-full p-0"
        onSwiper={(swiper) => {
          // Save Swiper instance for later use (e.g., slideTo active tab)
          swiperRef.current = swiper;
        }}
      >
        {tabs.map((tab, i) => (
          <SwiperSlide
            key={tab.id || i}
            style={{ width: "max-content" }}
            className="flex items-center"
          >
            {/* Make tab focusable & keyboard accessible */}
            <div
              onClick={() => setActiveTab(tab)}
              className="h-full flex items-center"
              tabIndex={0}
              role="button"
              aria-label={tab.displayName}
              onKeyDown={(e) => {
                if (e.key === "Enter" || e.key === " ") {
                  setActiveTab(tab);
                }
              }}
            >
              <TabButton
                tab={tab}
                isActive={activeTab?.id === tab.id}
                onRemove={() => removeTab(tab)}
              />
            </div>
          </SwiperSlide>
        ))}
      </Swiper>
    </div>
  );
};

export default TabContainer;
