package vasp.backend.dto;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class CreateTenantRequest {
    private String name;        // Hetzner
    private String description; // Hetzner Cloud Services
    private String contactEmail;
    private String contactPhone;
}