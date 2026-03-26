package vasp.backend.dto.notification;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotEmpty;

public record OtpRequestDto(
        @Email(message = "Each recipient must be a valid email address")
        String recipient,
        @NotEmpty(message = "OTP cannot be empty")
        String otpCode
) {
}
