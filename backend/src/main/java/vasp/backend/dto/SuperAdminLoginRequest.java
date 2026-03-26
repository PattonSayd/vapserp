package vasp.backend.dto;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class SuperAdminLoginRequest {
    private String username; // root
    private String password; // admin123
}