package vasp.backend.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import vasp.backend.common.OtpRecord;
import vasp.backend.config.OtpProperties;
import vasp.backend.exceptions.OtpExceptions;

import java.security.SecureRandom;
import java.time.Clock;
import java.time.Duration;
import java.time.Instant;
import java.util.List;
import java.util.Objects;
import java.util.concurrent.ConcurrentHashMap;

@Service
public class OtpService {
    private final BrevoEmailService brevoEmailService;
    private final OtpProperties props;
    private final Clock clock;

    // in-memory store; key = recipient identifier
    private final ConcurrentHashMap<String, OtpRecord> store = new ConcurrentHashMap<>();
    private final SecureRandom rnd = new SecureRandom();

    @Autowired
    public OtpService(BrevoEmailService brevoEmailService, OtpProperties props) {
        this(brevoEmailService, props, Clock.systemUTC());
    }

    // for tests
    OtpService(BrevoEmailService brevoEmailService, OtpProperties props, Clock clock) {
        this.brevoEmailService = Objects.requireNonNull(brevoEmailService);
        this.props = Objects.requireNonNull(props);
        this.clock = Objects.requireNonNull(clock);
    }

    private String generateOtp() {
        // 6 digits
        return String.format("%06d", rnd.nextInt(1_000_000));
    }

    /**
     * Create or update current OTP and send.
     */
    public void sendEmailOtp(String recipient) {
        Instant now = Instant.now(clock);

        store.compute(recipient, (key, existing) -> {
            // If existing present, enforce resend cooldown & rate window
            if (existing != null) {
                enforceResendCooldown(existing, now);
                enforceRateLimit(existing, now);
                // new code + TTL
                OtpRecord fresh = new OtpRecord(generateOtp(),
                        now.plusSeconds(props.getTtlSeconds()),
                        now);
                // carry over the rate window state
                fresh.setRateWindowStart(existing.getRateWindowStart());
                fresh.setSendsInWindow(existing.getSendsInWindow());
                // bump counts (send occurs below)
                sendOtpEmail(recipient, fresh.getCode());
                fresh.setLastSentAt(now);
                fresh.setSendsInWindow(fresh.getSendsInWindow() + 1);
                return fresh;
            } else {
                // send kode
                OtpRecord record = new OtpRecord(
                        generateOtp(),
                        now.plusSeconds(props.getTtlSeconds()),
                        now
                );
                sendOtpEmail(recipient, record.getCode());
                return record;
            }
        });
    }

    /**
     * Resend the same OTP or generates a new one.
     */
    public void resendEmailOtp(String recipient) {
        Instant now = Instant.now(clock);

        store.compute(recipient, (key, record) -> {
            if (record == null) {
                // No existing OTP
                OtpRecord fresh = new OtpRecord(generateOtp(),
                        now.plusSeconds(props.getTtlSeconds()),
                        now);
                sendOtpEmail(recipient, fresh.getCode());
                return fresh;
            }

            enforceResendCooldown(record, now);
            enforceRateLimit(record, now);

            if (now.isAfter(record.getExpiresAt())) {
                //if expired make new code
                OtpRecord fresh = new OtpRecord(generateOtp(),
                        now.plusSeconds(props.getTtlSeconds()),
                        now);

                fresh.setRateWindowStart(record.getRateWindowStart());
                fresh.setSendsInWindow(record.getSendsInWindow());
                sendOtpEmail(recipient, fresh.getCode());
                fresh.setLastSentAt(now);
                fresh.setSendsInWindow(fresh.getSendsInWindow() + 1);
                return fresh;
            } else {
                // resend same code
                sendOtpEmail(recipient, record.getCode());
                record.setLastSentAt(now);
                record.setSendsInWindow(record.getSendsInWindow() + 1);
                return record;
            }
        });
    }

    /**
     * Verify the OTP; returns true if matched & consumes it.
     */
    public boolean verify(String recipient, String code) {
        Instant now = Instant.now(clock);
        OtpRecord record = store.get(recipient);
        if (record == null) throw new OtpExceptions.OtpNotFoundException();

        if (now.isAfter(record.getExpiresAt())) {
            store.remove(recipient);
            throw new OtpExceptions.OtpExpiredException();
        }

        if (record.getAttempts() >= props.getMaxAttempts()) {
            store.remove(recipient);
            throw new OtpExceptions.OtpTooManyAttemptsException();
        }

        if (record.getCode().equals(code)) {
            // success
            store.remove(recipient);
            return true;
        } else {
            record.incrementAttempts();
            if (record.getAttempts() >= props.getMaxAttempts()) {
                store.remove(recipient);
                throw new OtpExceptions.OtpTooManyAttemptsException();
            }
            return false;
        }
    }
    
    private void enforceResendCooldown(OtpRecord record, Instant now) {
        long elapsed = Duration.between(record.getLastSentAt(), now).getSeconds();
        long need = props.getResendCooldownSeconds();
        if (elapsed < need) {
            throw new OtpExceptions.OtpResendCooldownException(need - elapsed);
        }
    }

    private void enforceRateLimit(OtpRecord record, Instant now) {
        long windowSec = props.getRateWindowSeconds();
        Instant windowStart = record.getRateWindowStart();

        if (Duration.between(windowStart, now).getSeconds() >= windowSec) {
            // rotate window
            record.setRateWindowStart(now);
            record.setSendsInWindow(0);
        }

        if (record.getSendsInWindow() >= props.getRateWindowMaxSends()) {
            throw new OtpExceptions.OtpRateLimitException();
        }
    }

    private void sendOtpEmail(String recipient, String otp) {
        brevoEmailService.sendEmail(
                List.of(recipient),
                "OTP Verification",
                "",
                String.format("OTP: <b>%s</b><br/>This code expires in %d minutes.",
                        otp, props.getTtlSeconds() / 60)
        );
    }
}
