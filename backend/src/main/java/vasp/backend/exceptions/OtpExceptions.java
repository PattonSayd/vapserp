package vasp.backend.exceptions;

import vasp.backend.enums.ErrorCode;

public class OtpExceptions {
    public static class OtpIncorrectException extends BusinessException {
        public OtpIncorrectException() {
            super(ErrorCode.OTP_ERROR, "OTP is incorrect.");
        }
    }

    public static class OtpExpiredException extends BusinessException {
        public OtpExpiredException() {
            super(ErrorCode.OTP_ERROR, "OTP has expired.");
        }
    }

    public static class OtpTooManyAttemptsException extends BusinessException {
        public OtpTooManyAttemptsException() {
            super(ErrorCode.OTP_ERROR, "Too many incorrect attempts.");
        }
    }

    public static class OtpResendCooldownException extends BusinessException {
        public OtpResendCooldownException(long secondsLeft) {
            super(ErrorCode.OTP_ERROR, "Please wait " + secondsLeft + " seconds before resending.");
        }
    }

    public static class OtpRateLimitException extends BusinessException {
        public OtpRateLimitException() {
            super(ErrorCode.OTP_ERROR, "Too many OTP sends for this recipient. Try again later.");
        }
    }

    public static class OtpNotFoundException extends BusinessException {
        public OtpNotFoundException() {
            super(ErrorCode.OTP_ERROR, "No OTP found for recipient.");
        }
    }
}

