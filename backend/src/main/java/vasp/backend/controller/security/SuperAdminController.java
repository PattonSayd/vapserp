package vasp.backend.controller.security;

import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.config.ApiGroup;
import vasp.backend.dto.CreateTenantRequest;
import vasp.backend.dto.LoginResponse;
import vasp.backend.dto.SuperAdminLoginRequest;
import vasp.backend.dto.UserDefault;
import vasp.backend.dto.organization.OrganizationListDto;
import vasp.backend.entities.security.SuperAdmin;
import vasp.backend.service.security.SuperAdminService;
import vasp.backend.service.organization.OrganizationService;
import vasp.backend.util.JwtUtil;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

/**
 * Controller for SuperAdmin operations
 */
@RestController
@RequestMapping("/api/super-admin")
@ApiGroup({"superadmin"})
public class SuperAdminController {

    private final SuperAdminService superAdminService;
    private final OrganizationService organizationService;
    private final JwtUtil jwtUtil;


    public SuperAdminController(SuperAdminService superAdminService, OrganizationService organizationService, JwtUtil jwtUtil) {
        this.superAdminService = superAdminService;
        this.organizationService = organizationService;
        this.jwtUtil = jwtUtil;
    }

    @PostMapping("/login")
    public ResponseWrapper<LoginResponse> login(@Valid @RequestBody SuperAdminLoginRequest request) {
        if (superAdminService.validateCredentials(request.getUsername(), request.getPassword())) {

            Optional<SuperAdmin> user = superAdminService.findByUsername(request.getUsername());

            if (!user.isPresent()) {
                return ResponseWrapper.error("Invalid credentials");
            }
            String token = jwtUtil.generateToken("superadmin:" + user.get().getUsername(), user.get().getId(), null);

            return ResponseWrapper.success(new LoginResponse(token, user.get().getId(), user.get().getUsername()), "Login successful");
        }
        return ResponseWrapper.error("Invalid credentials");
    }

    @PostMapping("/tenants")
    public ResponseWrapper<String> createTenant(@Valid @RequestBody CreateTenantRequest request) {
        return ResponseWrapper.error("Deprecated: Use /api/organization endpoint instead");
    }

    @GetMapping("/tenants")
    public ResponseWrapper<List<OrganizationListDto>> getAllTenants() {
        List<OrganizationListDto> tenants = organizationService.getAllOrganizations().stream()
                .map(OrganizationListDto::fromEntity)
                .collect(Collectors.toList());
        return ResponseWrapper.success(tenants);
    }

    @DeleteMapping("/tenants/{tenantId}")
    public ResponseWrapper<String> deleteTenant(@PathVariable UUID tenantId) {
        try {
            organizationService.deleteOrganization(tenantId);
            return ResponseWrapper.success("Organization deleted successfully");
        } catch (Exception e) {
            return ResponseWrapper.error("Failed to delete organization: " + e.getMessage());
        }
    }

    @GetMapping("/super-admins")
    public ResponseWrapper<List<SuperAdmin>> getAllSuperAdmins() {
        List<SuperAdmin> superAdmins = superAdminService.findAll();
        return ResponseWrapper.success(superAdmins);
    }

    @DeleteMapping("/super-admins/{id}")
    public ResponseWrapper<String> deleteSuperAdmin(@PathVariable UUID id) {
        try {
            superAdminService.deleteSuperAdmin(id);
            return ResponseWrapper.success("SuperAdmin deleted successfully");
        } catch (Exception e) {
            return ResponseWrapper.error("Failed to delete SuperAdmin: " + e.getMessage());
        }
    }
}