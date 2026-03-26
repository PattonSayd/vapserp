package vasp.backend.service.organization;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.config.TenantContext;
import vasp.backend.dto.appsettings.AppSettingsCreateDto;
import vasp.backend.dto.appsettings.AppSettingsDto;
import vasp.backend.dto.organization.*;
import vasp.backend.entities.Organization;
import vasp.backend.entities.User;
import vasp.backend.entities.security.Role;
import vasp.backend.exceptions.GeneralValidationException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.exceptions.OtpExceptions;
import vasp.backend.repositories.security.UserRepository;
import vasp.backend.repositories.security.RoleRepository;
import vasp.backend.repositories.security.OrganizationRepository;
import vasp.backend.service.settingsService.AppSettingsService;
import vasp.backend.service.OtpService;
import vasp.backend.service.security.FlywayTenantService;
import vasp.backend.service.security.TenantSchemaService;
import vasp.backend.validator.OrganizationValidator;

import java.util.List;
import java.util.Objects;
import java.util.Optional;
import java.util.UUID;

/**
 * Service for managing organizations (tenants)
 * Handles organization CRUD operations, schema creation, and initial admin user setup
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class OrganizationService {

    private final OrganizationRepository organizationRepository;
    private final TenantSchemaService tenantSchemaService;
    private final FlywayTenantService flywayTenantService;
    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final PasswordEncoder passwordEncoder;
    private final OrganizationValidator organizationValidator;
    private final OtpService otpService;
    private final AppSettingsService appSettingsService;

    /**
     * Get all organizations with pagination
     */
    public Page<OrganizationListDto> getAllOrganizations(Pageable pageable) {
        log.info("Fetching all organizations with pagination");
        return organizationRepository.findAll(pageable)
                .map(OrganizationListDto::fromEntity);
    }

    /**
     * Get all organizations (without pagination)
     */
    public List<Organization> getAllOrganizations() {
        log.info("Fetching all organizations");
        return organizationRepository.findAll();
    }

    /**
     * Get organization by ID
     */
    public Optional<OrganizationDto> getOrganizationById(UUID id) {
        log.info("Fetching organization by ID: {}", id);
        Organization entity = organizationRepository.findById(id)
                .orElseThrow(() -> new NotFoundException("Organization not found."));
        try {
            TenantContext.setCurrentTenant(entity.getSchemaName());
            AppSettingsDto params = appSettingsService.getSettings()
                    .orElseThrow(() -> new NotFoundException("AppSettings not found."));
            return Optional.of(OrganizationDto.fromEntityWithParams(entity, params));
        } finally {
            TenantContext.clear();
        }
    }

    /**
     * Get organization by name
     */
    public Optional<OrganizationDto> getOrganizationByName(String name) {
        log.info("Fetching organization by name: {}", name);
        Organization entity = organizationRepository.findByName(name)
                .orElseThrow(() -> new NotFoundException("Organization not found."));
        try {
            TenantContext.setCurrentTenant(entity.getSchemaName());
            AppSettingsDto params = appSettingsService.getSettings()
                    .orElseThrow(() -> new NotFoundException("AppSettings not found."));
            return Optional.of(OrganizationDto.fromEntityWithParams(entity, params));
        } finally {
            TenantContext.clear();
        }
    }

    /**
     * Create a new organization with schema and initial admin user
     */
    public OrganizationDto createOrganization(OrganizationCreateDto request) {
        log.info("Creating new organization: {}", request.companyName());

        // Step 1: Create organization and schema in transaction
        Organization tenant = createOrganizationAndSchema(request);

        // Step 2: Create admin user OUTSIDE transaction (new connection will be used)
        try {
            createInitialAdminUser(tenant, request);
            createAppSettings(tenant, request.parameters());
            log.info("Initial admin user created for organization: {}", tenant.getName());
        } catch (Exception e) {
            log.error("Failed to create admin user for '{}': {}", request.companyName(), e.getMessage(), e);
            // Rollback: delete tenant and schema
            try {
                tenantSchemaService.dropTenantSchema(tenant.getSchemaName());
                organizationRepository.delete(tenant);
            } catch (Exception rollbackEx) {
                log.error("Failed to rollback organization creation: {}", rollbackEx.getMessage(), rollbackEx);
            }
            throw new RuntimeException("Failed to create organization: " + e.getMessage(), e);
        }

        return OrganizationDto.fromEntity(tenant);
    }

    /**
     * Create initial setting for the new organization
     */
    private void createAppSettings(Organization organization, AppSettingsCreateDto request) {
        log.info("Creating initial setting for organization: {}", organization.getName());

        // Set organization context to create setting in the correct schema
        // Use SCHEMA NAME directly (not organization name) to avoid conversion issues
        TenantContext.setCurrentTenant(organization.getSchemaName());

        try {
            appSettingsService.createSettings(request);
            log.info("Setting created successfully for organization '{}'",
                    organization.getName());

        } finally {
            // Clear organization context
            TenantContext.clear();
        }
    }

    /**
     * Create organization entity and schema (transactional)
     */
    @Transactional
    protected Organization createOrganizationAndSchema(OrganizationCreateDto request) {
        // Validate uniqueness
        validateOrganizationUniqueness(request);

        // Generate schema name
        String schemaName = request.generateSchemaName();
        log.info("Generated schema name: {}", schemaName);

        // Create tenant entity
        Organization tenant = new Organization();
        tenant.setName(request.companyName());
        tenant.setSchemaName(schemaName);
        tenant.setTaxNumber(request.taxNumber());
        tenant.setAddress(request.address());
        tenant.setSector(request.sector());
        tenant.setDescription("Organization: " + request.companyName());
        tenant.setActive(true);
        tenant.setContactEmail(request.email());
        tenant.setContactPhone(request.phoneNumber());
        tenant.setVerified(false);

        // Save tenant to public schema
        tenant = organizationRepository.save(tenant);
        log.info("Tenant '{}' saved with ID: {}", tenant.getName(), tenant.getId());

        try {
            TenantContext.clear();
            // Create database schema
            tenantSchemaService.createSchema(schemaName);
            log.info("Schema '{}' created successfully", schemaName);

            // Run Flyway migrations for the new schema (creates tables including roles)
            flywayTenantService.migrateTenantSchema(schemaName);
            log.info("Flyway migrations completed for schema: {}", schemaName);


        } catch (Exception e) {
            log.error("Failed to setup schema for '{}': {}", request.companyName(), e.getMessage(), e);
            throw new RuntimeException("Failed to create schema: " + e.getMessage(), e);
        }

        try {
            otpService.sendEmailOtp(tenant.getContactEmail());
        } catch (OtpExceptions.OtpRateLimitException | OtpExceptions.OtpResendCooldownException ex) {
            log.warn("OTP send throttled for {}: {}", tenant.getContactEmail(), ex.getMessage());
        }

        return tenant;
    }

    /**
     * Update organization information
     */
    @Transactional
    public OrganizationDto updateOrganization(UUID id, OrganizationUpdateDto request) {
        log.info("Updating organization with ID: {}", id);

        Organization tenant = organizationRepository.findById(id)
                .orElseThrow(() -> new NotFoundException("Organization not found with ID: " + id));

        // Update fields
        if (request.address() != null) {
            tenant.setAddress(request.address());
        }
        if (request.sector() != null) {
            tenant.setSector(request.sector());
        }
        if (request.description() != null) {
            tenant.setDescription(request.description());
        }
        if (request.contactEmail() != null) {
            tenant.setContactEmail(request.contactEmail());
        }
        if (request.contactPhone() != null) {
            tenant.setContactPhone(request.contactPhone());
        }
        if (request.active() != null) {
            tenant.setActive(request.active());
        }

        tenant = organizationRepository.save(tenant);
        log.info("Organization '{}' updated successfully", tenant.getName());

        return OrganizationDto.fromEntity(tenant);
    }

    @Transactional
    public OrganizationDto verifyOrganization(@Valid OrganizationVerifyDto request) {
        log.info("Verifying organization with ID: {}", request.id());

        Organization tenant = organizationRepository.findById(request.id())
                .orElseThrow(() -> new NotFoundException("Organization not found with ID: " + request.id()));

        if (tenant.isVerified()) {
            throw new GeneralValidationException("Organization already verified.");
        }

        final String email = tenant.getContactEmail();

        boolean ok = otpService.verify(email, request.otp());
        if (ok) {
            tenant.setVerified(true);
            tenant.setOtpCode(request.otp());
            return OrganizationDto.fromEntity(tenant);
        }
        // Normally unreachable because verify() throws on max attempts, etc.
        throw new OtpExceptions.OtpIncorrectException();
    }

    /**
     * Send OTP again (resend)
     */
    @Transactional
    public Boolean resendOtp(@Valid OrganizationVerifyDto request) {
        log.info("Resending OTP for ID: {}", request.id());

        Organization tenant = organizationRepository.findById(request.id())
                .orElseThrow(() -> new NotFoundException("Organization not found with ID: " + request.id()));

        if (!Objects.equals(request.email(), tenant.getContactEmail())) {
            throw new GeneralValidationException("Provided email does not match the organization contact email.");
        }

        if (tenant.isVerified()) {
            throw new GeneralValidationException("A new OTP cannot be issued for an already verified organization.");
        }

        final String email = tenant.getContactEmail();

        otpService.resendEmailOtp(email);
        return true;
    }

    /**
     * Delete organization (soft delete by marking as inactive)
     */
    @Transactional
    public void deleteOrganization(UUID id) {
        log.info("Deleting organization with ID: {}", id);

        Organization tenant = organizationRepository.findById(id)
                .orElseThrow(() -> new NotFoundException("Organization not found with ID: " + id));

        // Mark as inactive instead of hard delete
        tenant.setActive(false);
        tenant.setDeleted(true);
        organizationRepository.save(tenant);

        log.info("Organization '{}' marked as deleted", tenant.getName());
    }

    /**
     * Permanently delete organization and its schema
     */
    @Transactional
    public void permanentlyDeleteOrganization(UUID id) {
        log.info("Permanently deleting organization with ID: {}", id);

        Organization tenant = organizationRepository.findById(id)
                .orElseThrow(() -> new NotFoundException("Organization not found with ID: " + id));

        // Drop schema
        tenantSchemaService.dropTenantSchema(tenant.getSchemaName());
        log.info("Schema '{}' dropped successfully", tenant.getSchemaName());

        // Delete tenant
        organizationRepository.delete(tenant);
        log.info("Organization '{}' permanently deleted", tenant.getName());
    }

    /**
     * Validate organization uniqueness
     */
    private void validateOrganizationUniqueness(OrganizationCreateDto request) {
        organizationValidator.validateForCreate(request);
    }

    /**
     * Create initial admin user for the new organization
     */
    private void createInitialAdminUser(Organization organization, OrganizationCreateDto request) {
        log.info("Creating initial admin user for organization: {}", organization.getName());

        // Set organization context to create user in the correct schema
        // Use SCHEMA NAME directly (not organization name) to avoid conversion issues
        TenantContext.setCurrentTenant(organization.getSchemaName());

        try {
            // Find or create admin role
            Role adminRole = roleRepository.findByName("ADMIN").stream()
                    .findFirst()
                    .orElseGet(() -> {
                        Role role = new Role();
                        role.setName("ADMIN");
                        return roleRepository.save(role);
                    });

            // Create admin user
            User adminUser = new User();
            adminUser.setUsername("administrator");
            adminUser.setPassword(passwordEncoder.encode(request.adminPassword()));
            adminUser.setFullName(request.adminFullName());
            adminUser.setEmail(request.email());
            adminUser.setActive(true);
            adminUser.setRole(adminRole);

            userRepository.save(adminUser);
            log.info("Admin user '{}' created successfully for organization '{}'",
                    adminUser.getUsername(), organization.getName());

        } finally {
            // Clear organization context
            TenantContext.clear();
        }
    }

}
