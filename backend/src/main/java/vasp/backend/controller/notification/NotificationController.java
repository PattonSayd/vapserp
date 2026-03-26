package vasp.backend.controller.notification;

import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.notification.EmailRequestDto;
import vasp.backend.dto.notification.OtpRequestDto;
import vasp.backend.service.BrevoEmailService;

import java.util.List;

@RestController
@RequestMapping("/api")
public class NotificationController {
    private final BrevoEmailService brevoEmailService;

    public NotificationController(BrevoEmailService brevoEmailService) {
        this.brevoEmailService = brevoEmailService;
    }

    @PostMapping("notification/sendEmail")
    public ResponseWrapper<String> sendMail(@Valid @RequestBody EmailRequestDto emailRequestDto) {

        brevoEmailService.sendEmail(
                emailRequestDto.recipientList(),
                emailRequestDto.subject(),
                emailRequestDto.text(),
                emailRequestDto.htmlBody()
        );

        return ResponseWrapper.success("Mail sent successfully");
    }

    @PostMapping("otp/sendEmail")
    public ResponseWrapper<String> sendEmailOtp(@Valid @RequestBody OtpRequestDto otpRequestDto) {

        brevoEmailService.sendEmail(
                List.of(otpRequestDto.recipient()),
                "OTP Verification",
                "",
                String.format("OTP: <b>%s</b>", otpRequestDto.otpCode())
        );

        return ResponseWrapper.success("OTP sent successfully");
    }
}
