import Image from "next/image";
import logo from "@/../public/logo.png";

export default function InfoSection() {
  return (
    <div className="md:w-1/2 w-full flex flex-col gap-2 items-center justify-center bg-gradient-to-br from-blue-50/90 via-blue-100/80 to-blue-200/70 relative backdrop-blur-sm">
      <div className="relative z-10 flex items-center justify-center mb-8">
        <Image
          src={logo}
          alt="Logo"
          width={200}
          height={200}
          className="drop-shadow-xl animate-logo-bounce"
          priority={false}
        />
      </div>
    </div>
  );
}
