package vasp.backend.dto;

import java.util.UUID;

public record LoginResponse(String token,
                            UUID userId,
                            String username,
                            String tenantName) {
    // Constructor for backward compatibility (without tenant)
    public LoginResponse(String token, UUID userId, String username) {
        this(token,
                userId,
                username,
null);
    }
}
