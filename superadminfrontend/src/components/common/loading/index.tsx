import React from "react";

const Loading: React.FC<{ text?: string }> = ({ text = "Loading..." }) => {
  return (
    <div
      className="flex flex-col items-center justify-center p-8 bg-white rounded-lg shadow-lg"
      role="status"
      aria-live="polite"
    >
      <div
        className="
          inline-block h-8 w-8 animate-spin rounded-full border-4 border-solid 
          border-current border-r-transparent text-base-500 
          motion-reduce:animate-[spin_1.5s_linear_infinite]"
      />
      <div className="mt-3 text-base-600 text-sm font-medium">{text}</div>
    </div>
  );
};

export default Loading;
