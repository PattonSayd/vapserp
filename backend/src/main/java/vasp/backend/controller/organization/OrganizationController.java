package vasp.backend.controller.organization;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.config.ApiGroup;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.organization.*;
import vasp.backend.service.organization.OrganizationService;

import java.util.Set;
import java.util.UUID;

/**
 * REST Controller for managing organizations (tenants)
 * Provides endpoints for CRUD operations on organizations
 */
@Slf4j
@RestController
@RequestMapping("/api/organization")
@RequiredArgsConstructor
@ApiGroup({"superadmin"})
public class OrganizationController {

    private final OrganizationService organizationService;

    /**
     * Get all organizations with pagination and filtering
     * POST /api/organization/list (with filters)
     * GET /api/organization (simple list)
     */
    @PostMapping("/list")
    public ResponseWrapper<Page<OrganizationListDto>> getAllOrganizations(
            @RequestBody(required = false) PaginationAndFilter request) {
        try {
            if (request == null) {
                request = new PaginationAndFilter();
            }

            // Define allowed sort properties
            var allowedSortProps = Set.of("name", "schemaName", "createdAt", "active");
            var defaultSort = Sort.by(Sort.Order.desc("createdAt"));

            // Create pageable
            Pageable pageable = request.toPageable(allowedSortProps, defaultSort);

            Page<OrganizationListDto> organizations = organizationService.getAllOrganizations(pageable);
            return ResponseWrapper.success(organizations);

        } catch (Exception e) {
            log.error("Error fetching organizations: {}", e.getMessage(), e);
            return ResponseWrapper.error("Failed to fetch organizations: " + e.getMessage());
        }
    }

    /**
     * Get organization by ID
     * GET /api/organization/{id}
     */
    @GetMapping("/{id}")
    public ResponseWrapper<OrganizationDto> getOrganizationById(@PathVariable UUID id) {
        try {
            return organizationService.getOrganizationById(id)
                    .map(ResponseWrapper::success)
                    .orElseGet(() -> ResponseWrapper.error("Organization not found with ID: " + id));
        } catch (Exception e) {
            log.error("Error fetching organization {}: {}", id, e.getMessage(), e);
            return ResponseWrapper.error("Failed to fetch organization: " + e.getMessage());
        }
    }

    /**
     * Get organization by name
     * GET /api/organization/by-name/{name}
     */
    @GetMapping("/by-name/{name}")
    public ResponseWrapper<OrganizationDto> getOrganizationByName(@PathVariable String name) {
        try {
            return organizationService.getOrganizationByName(name)
                    .map(ResponseWrapper::success)
                    .orElseGet(() -> ResponseWrapper.error("Organization not found with name: " + name));
        } catch (Exception e) {
            log.error("Error fetching organization {}: {}", name, e.getMessage(), e);
            return ResponseWrapper.error("Failed to fetch organization: " + e.getMessage());
        }
    }

    /**
     * Create a new organization
     * POST /api/organization
     * This endpoint:
     * 1. Creates a new tenant record
     * 2. Creates a new database schema
     * 3. Runs Flyway migrations on the new schema
     * 4. Creates an initial admin user for the organization
     */
    @PostMapping("/register")
    @ResponseStatus(HttpStatus.CREATED)
    public ResponseWrapper<OrganizationDto> createOrganization(
            @Valid @RequestBody OrganizationCreateDto request) {
        try {
            log.info("Received request to create organization: {}", request.companyName());
            OrganizationDto organization = organizationService.createOrganization(request);
            return ResponseWrapper.success(organization);

        } catch (Exception e) {
            log.error("Error creating organization: {}", e.getMessage(), e);
            return ResponseWrapper.error("Failed to create organization: " + e.getMessage());
        }
    }

    /**
     * Verify organization OTP
     */
    @PostMapping("/verify")
    @ResponseStatus(HttpStatus.CREATED)
    public ResponseWrapper<OrganizationDto> verifyOrganization(
            @Valid @RequestBody OrganizationVerifyDto request) {
        log.info("Received otp for verify organization: {}", request.id());
        OrganizationDto organization = organizationService.verifyOrganization(request);
        return ResponseWrapper.success(organization);

    }

    /**
     * Send new OTP code
     */
    @PostMapping("/resend-otp")
    @ResponseStatus(HttpStatus.CREATED)
    public ResponseWrapper<Boolean> resendOtp(
            @Valid @RequestBody OrganizationVerifyDto request) {
        log.info("New OTP for verify organization: {}", request.id());
        Boolean result = organizationService.resendOtp(request);
        return ResponseWrapper.success(result);
    }

    /**
     * Update organization information
     * PATCH /api/organization/{id}
     */
    @PatchMapping("/{id}")
    public ResponseWrapper<OrganizationDto> updateOrganization(
            @PathVariable UUID id,
            @Valid @RequestBody OrganizationUpdateDto request) {
        try {
            OrganizationDto organization = organizationService.updateOrganization(id, request);
            return ResponseWrapper.success(organization);

        } catch (Exception e) {
            log.error("Error updating organization {}: {}", id, e.getMessage(), e);
            return ResponseWrapper.error("Failed to update organization: " + e.getMessage());
        }
    }

    /**
     * Soft delete organization (mark as inactive)
     * DELETE /api/organization/{id}
     */
    @DeleteMapping("/{id}")
    public ResponseWrapper<Void> deleteOrganization(@PathVariable UUID id) {
        try {
            organizationService.deleteOrganization(id);
            return ResponseWrapper.success(null);

        } catch (Exception e) {
            log.error("Error deleting organization {}: {}", id, e.getMessage(), e);
            return ResponseWrapper.error("Failed to delete organization: " + e.getMessage());
        }
    }

    /**
     * Permanently delete organization and its schema
     * DELETE /api/organization/{id}/permanent
     * WARNING: This action cannot be undone!
     */
    @DeleteMapping("/{id}/permanent")
    public ResponseWrapper<Void> permanentlyDeleteOrganization(@PathVariable UUID id) {
        try {
            organizationService.permanentlyDeleteOrganization(id);
            return ResponseWrapper.success(null);

        } catch (Exception e) {
            log.error("Error permanently deleting organization {}: {}", id, e.getMessage(), e);
            return ResponseWrapper.error("Failed to permanently delete organization: " + e.getMessage());
        }
    }
}
