package vasp.backend.dto.notification;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotEmpty;

import java.util.List;

public record EmailRequestDto(
        @NotEmpty(message = "Recipient list cannot be empty")
        @Valid
        List<@Email(message = "Each recipient must be a valid email address") String> recipientList,
        
        @NotEmpty(message = "Subject cannot be empty")
        String subject,
        String text,
        String htmlBody
) {
}
