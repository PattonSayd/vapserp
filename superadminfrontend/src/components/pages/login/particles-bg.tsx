import React from "react";

const ParticlesBg = () => {
  return (
    <div className="absolute inset-0 overflow-hidden pointer-events-none z-0">
      <div className="absolute -top-40 -left-40 w-80 h-80 bg-linear-to-br from-blue-400 to-blue-600 rounded-full opacity-20"></div>
      <div className="absolute -bottom-40 -right-40 w-96 h-96 bg-linear-to-br from-blue-500 to-blue-400 rounded-full opacity-20"></div>
      <div className="absolute top-1/2 left-1/4 w-32 h-32 bg-linear-to-br from-blue-300 to-blue-500 rounded-full opacity-10"></div>
    </div>
  );
};

export default React.memo(ParticlesBg);
