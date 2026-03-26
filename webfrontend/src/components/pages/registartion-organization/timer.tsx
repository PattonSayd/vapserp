"use client";
import React, { useMemo } from "react";
import Button from "@/components/ui/button";
import { TimerProps } from "@/types/api/registration-organization/number-confirmation-types";

const Timer = React.memo(
  ({ timeLeft, isResendActive, onResend, isLoading }: TimerProps) => {
    const formatTime = useMemo(() => {
      const m = Math.floor(timeLeft / 60).toString().padStart(2, "0");
      const s = (timeLeft % 60).toString().padStart(2, "0");
      return `${m}:${s}`;
    }, [timeLeft]);

    return (
      <div className="flex flex-col items-center gap-5 mt-1">
        {timeLeft > 0 ? (
          <span className="text-[#6B778C] font-medium">
            Time left: {formatTime}
          </span>
        ) : (
          <Button
            onClick={onResend}
            disabled={!isResendActive || isLoading}
            isLoading={isLoading}
            loadingText="Sending ..."
            classes={`!w-48 !rounded-md !font-bold text-base ${
              isResendActive && !isLoading
                ? "!text-white !border !border-[#0052CC] !bg-[#0052CC] hover:!shadow-[1px_2px_10px_#003BE252]"
                : "!text-[#A5ADBA] !border !border-[#DFE1E6] !bg-gray-100 cursor-not-allowed"
            }`}
          >
            Sending again
          </Button>
        )}
      </div>
    );
  }
);

Timer.displayName = "Timer";
export default Timer;