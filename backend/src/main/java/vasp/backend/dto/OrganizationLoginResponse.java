package vasp.backend.dto;

import java.util.UUID;

public record OrganizationLoginResponse(String token,
                                        UUID userId,
                                        String username,
                                        String tenantName,
                                        UserDefault userDefaults) {
    // Constructor for backward compatibility (without tenant)
    public OrganizationLoginResponse(String token, UUID userId, String username,UserDefault userDefaults) {
        this(token,
                userId,
                username,
null,
                userDefaults);
    }
}

