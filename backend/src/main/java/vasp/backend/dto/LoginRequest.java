package vasp.backend.dto;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class LoginRequest {
    private String tenantPrefix; // Hetzner
    private String username;     // user123
    private String password;     // password123
}