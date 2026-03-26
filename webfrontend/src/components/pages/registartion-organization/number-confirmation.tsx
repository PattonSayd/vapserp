"use client";
import React, { useState, useCallback } from "react";
import NumberConfirmationCheck from "./number-confirmation-check";
import { BaseStepProps } from "@/types/api/register/register-types";

const NumberConfirmation = React.memo(({ onNext }: BaseStepProps) => {
  const [code, setCode] = useState<string[]>(["", "", "", "", "", ""]);
  const resetCode = useCallback(() => {
    setCode(["", "", "", "", "", ""]);
  }, []);
  const handleSetCode = useCallback((newCode: string[]) => {
    setCode(newCode);
  }, []);

  return (
    <div>
      <NumberConfirmationCheck
        code={code}
        setCode={handleSetCode}
        resetCode={resetCode}
        onNext={onNext}
      />
    </div>
  );
});

NumberConfirmation.displayName = "NumberConfirmation";

export default NumberConfirmation;
