"use client";
import Image from "next/image";
import logo from "@/../public/logo.png";
import Anchor from "@/components/ui/link";
import { useTranslations } from "next-intl";
import appstore from "@/../public/appstore.webp";
import playstore from "@/../public/playstore.webp";
import React, { useEffect, useState } from "react";

export default function ResponsiveBlocker({ children } : { children: React.ReactNode }) {
  const [isMobile, setIsMobile] = useState(false);
  const t = useTranslations("responsiveBlocker");

  useEffect(() => {
    const checkScreen = () => setIsMobile(window.innerWidth < 1024);
    checkScreen();
    window.addEventListener("resize", checkScreen);
    return () => window.removeEventListener("resize", checkScreen);
  }, []);

  if (isMobile) {
    return (
      <div 
        className="w-full min-h-screen flex flex-col gap-3 items-center justify-center bg-linear-to-br from-base-50/90 via-base-100/80 to-base-200/70 relative backdrop-blur-sm px-6"
      >
        <div className="relative z-10 flex items-center justify-center mb-8 mt-2">
          <Image
            src={logo}
            alt="Logo"
            width={200}
            height={200}
            className="drop-shadow-xl animate-logo-bounce"
            priority={false}
          />
        </div>

        <h1 
          className="text-2xl font-black text-base-900 mb-2 drop-shadow-xl tracking-tight text-center"
        >
          {t("title")}
        </h1>
        <p 
          className="text-base text-base-800 mb-7 text-center font-medium leading-relaxed"
        >
          {t("description")}
        </p>

        <div className="flex justify-center flex-wrap gap-4 w-full z-10 mb-2">
          <Anchor to="https://play.google.com/store">
            <Image
              src={playstore}
              alt="Play Store"
              width={180}
              height={56}
              className="w-full h-auto rounded-sm"
            />
          </Anchor>
          <Anchor to="https://apps.apple.com/">
            <Image
              src={appstore}
              alt="App Store"
              width={180}
              height={56}
              className="w-full h-auto rounded-sm"
            />
          </Anchor>
        </div>
      </div>
    );
  }

  return <>{children}</>;
}
