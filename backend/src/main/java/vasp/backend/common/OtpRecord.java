package vasp.backend.common;

import lombok.Getter;
import lombok.Setter;

import java.time.Instant;

@Getter
@Setter
public class OtpRecord {
    private final String code;
    private final Instant expiresAt;
    private int attempts;                     // verification attempts used
    private Instant lastSentAt;               // for resend cooldown
    private Instant rateWindowStart;          // start of per-recipient window
    private int sendsInWindow;                // # sends inside current window

    public OtpRecord(String code, Instant expiresAt, Instant now) {
        this.code = code;
        this.expiresAt = expiresAt;
        this.attempts = 0;
        this.lastSentAt = now;
        this.rateWindowStart = now;
        this.sendsInWindow = 1;               // first send at creation
    }

    public void incrementAttempts() {
        this.attempts++;
    }
}