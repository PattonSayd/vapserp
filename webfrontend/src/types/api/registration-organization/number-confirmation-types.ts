export interface NumberConfirmationCheckProps {
  code: string[];
  setCode: (code: string[]) => void;
  resetCode: () => void;
  onNext?: () => void;
}

export interface TimerProps {
  timeLeft: number;
  isResendActive: boolean;
  onResend: () => void;
  isLoading : boolean
}

export interface CodeInputProps {
  code: string[];
  error: string;
  inputRefs: React.RefObject<HTMLInputElement[]>;
  onChange: (index: number, value: string) => void;
}

export type LocalProps = CodeInputProps & {
  setCode: (newCode: string[]) => void;
};