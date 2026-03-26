package vasp.backend.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.context.annotation.Configuration;

@Getter
@Setter
@Configuration
public class OtpProperties {

    private int ttlSeconds = 300; // 5 min
    private int maxAttempts = 2;
    private int resendCooldownSeconds = 30;
    private int rateWindowSeconds = 3600; // 1 hour window
    private int rateWindowMaxSends = 10;  // max sends per recipient per window
}