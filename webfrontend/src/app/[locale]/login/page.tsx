"use client";
import LoginForm from "@/components/pages/login/login-form";
import ParticlesBg from "@/components/pages/login/particles-bg";
import InfoSection from "@/components/pages/login/info-section";

const LoginPage = () => {
  return (
    <div className="min-h-screen flex items-center justify-center bg-base-500 relative overflow-hidden">
      <ParticlesBg />
      <div className="relative z-10 flex flex-col md:flex-row backdrop-blur-xl bg-white/10 rounded-sm shadow-2xl overflow-hidden max-w-6xl w-full border border-white/20 mx-4">
        <InfoSection />
        <LoginForm />
      </div>
    </div>
  );
};

export default LoginPage;
