import React from "react";

const Loading: React.FC<{ text?: string }> = ({ text = "Loading..." }) => {
  return (
    <div className="loading-root" role="status" aria-live="polite">
      <div className="spinner" />
      <div className="loading-text">{text}</div>
    </div>
  );
};

export default Loading;
