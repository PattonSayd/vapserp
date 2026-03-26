package vasp.backend.service.security;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.config.TenantContext;
import vasp.backend.dto.LoginResponse;
import vasp.backend.dto.OrganizationLoginResponse;
import vasp.backend.dto.UserDefault;
import vasp.backend.dto.security.AuthRequest;
import vasp.backend.entities.Organization;
import vasp.backend.entities.User;
import vasp.backend.entities.security.Role;
import vasp.backend.enums.ErrorCode;
import vasp.backend.repositories.security.OrganizationRepository;
import vasp.backend.repositories.security.UserRepository;
import vasp.backend.util.JwtUtil;

import java.util.Optional;


@Service
public class UserAuthService {

    private final PasswordEncoder passwordEncoder;
    private final JwtUtil jwtUtil;
    private final OrganizationRepository organizationRepository;
    private final UserRepository repository;

    public UserAuthService(UserRepository repository, PasswordEncoder passwordEncoder, JwtUtil jwtUtil, OrganizationRepository organizationRepository) {
        this.repository = repository;
        this.passwordEncoder = passwordEncoder;
        this.jwtUtil = jwtUtil;
        this.organizationRepository = organizationRepository;
    }


    public ResponseWrapper<OrganizationLoginResponse> login(AuthRequest req) {
        // Find tenant by prefix
        Optional<Organization> tenantOpt = organizationRepository.findByName(req.tenantPrefix());

        if (tenantOpt.isEmpty()) {
            return ResponseWrapper.error(ErrorCode.TENANT_NOT_FOUND, "Invalid tenant: " + req.tenantPrefix());
        }

        Organization tenant = tenantOpt.get();

        if (!tenant.isActive()) {
            return ResponseWrapper.error("Tenant is not active");
        }
        // Set tenant context for this request
        TenantContext.setCurrentTenant(tenant.getName());

        try {
            return repository.findByUsername(req.username())
                    .filter(u -> u.isActive() && passwordEncoder.matches(req.password(), u.getPassword()))
                    .map(currentUser -> {

                        Role role  = currentUser.getRole();
                        //generate token
                        String token = jwtUtil.generateToken(currentUser.getUsername() + "@" + tenant.getName(),currentUser.getId(),role);
                        //user default
                        UserDefault userDefault =  UserDefault.fromEntity(currentUser);
                        //response
                        return ResponseWrapper.success(
                            new OrganizationLoginResponse(token, currentUser.getId(), currentUser.getUsername(), tenant.getName(),userDefault),
                            "Login successful"
                        );
                    })
                    .orElse(ResponseWrapper.error(ErrorCode.INVALID_CREDENTIALS));
        } finally {
            TenantContext.clear();
        }
    }

    public ResponseWrapper<LoginResponse> signup(AuthRequest req) {
        // Find tenant by prefix
        Optional<Organization> tenantOpt = organizationRepository.findByName(req.tenantPrefix());

        if (tenantOpt.isEmpty()) {
            return ResponseWrapper.error("Invalid tenant: " + req.tenantPrefix());
        }

        Organization tenant = tenantOpt.get();

        if (!tenant.isActive()) {
            return ResponseWrapper.error("Tenant is not active");
        }

        // Set tenant context for this request
        TenantContext.setCurrentTenant(tenant.getName());

        try {
            if (repository.existsByUsername(req.username())) {
                return ResponseWrapper.error("Username already exists in this tenant");
            }

            User user = new User();
            user.setUsername(req.username());
            user.setPassword(passwordEncoder.encode(req.password()));
            user.setActive(true);

            repository.save(user);

            String token = jwtUtil.generateToken(user.getUsername() + "@" + tenant.getName(),user.getId(), null);
            return ResponseWrapper.success(
                    new LoginResponse(token, user.getId(), user.getUsername(), tenant.getName()),
                    "User registered successfully"
            );
        } finally {
            TenantContext.clear();
        }
    }
}
