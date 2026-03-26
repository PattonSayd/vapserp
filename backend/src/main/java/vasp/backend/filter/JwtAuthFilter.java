package vasp.backend.filter;

import io.jsonwebtoken.Claims;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;
import vasp.backend.config.TenantContext;
import vasp.backend.entities.Organization;
import vasp.backend.repositories.security.UserRepository;
import vasp.backend.repositories.security.OrganizationRepository;
import vasp.backend.util.JwtUtil;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Optional;

@Component
@RequiredArgsConstructor
@Slf4j
public class JwtAuthFilter extends OncePerRequestFilter {

    private final JwtUtil jwtUtil;
    private final UserRepository userRepository;
    private final OrganizationRepository organizationRepository;

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain)
            throws ServletException, IOException {
        // Clear any stale tenant context at the very beginning of the request processing
        TenantContext.clear();

        try {
            String authHeader = request.getHeader("Authorization");
            if (authHeader != null && authHeader.startsWith("Bearer ")) {
                String token = authHeader.substring(7);
                try {
                    String usernameWithTenant = jwtUtil.extractUsername(token);
                    if (usernameWithTenant != null && SecurityContextHolder.getContext().getAuthentication() == null) {

                        // Handle super admin tokens
                        if (usernameWithTenant.startsWith("superadmin:")) {
                            String superAdminUsername = usernameWithTenant.substring(11);

                            UsernamePasswordAuthenticationToken authToken = new UsernamePasswordAuthenticationToken(
                                    new User(superAdminUsername, "", Collections.emptyList()), null, Collections.emptyList());
                            authToken.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
                            SecurityContextHolder.getContext().setAuthentication(authToken);
                        }
                        // Handle tenant user tokens (format: username@tenantName)
                        else if (usernameWithTenant.contains("@")) {
                            String[] parts = usernameWithTenant.split("@");
                            if (parts.length == 2) {
                                String username = parts[0];
                                String tenantName = parts[1];

                                // Lookup tenant in GLOBAL (public) schema first. Do NOT set tenant context yet.
                                Optional<Organization> tenantOpt = organizationRepository.findByName(tenantName);
                                if (tenantOpt.isPresent() && tenantOpt.get().isActive()) {
                                    Organization tenant = tenantOpt.get();

                                    // Now that tenant is verified, set context to the tenant for subsequent queries
                                    TenantContext.setCurrentTenant(tenant.getName());

                                    // Check if user exists in tenant
                                    boolean userExists = userRepository.findByUsername(username).isPresent();
                                    if (userExists) {


                                        Claims claims = jwtUtil.extractUserInfo(token);

                                        String userId = claims.get("userId", String.class);
                                        String roleId = claims.get("roleId", String.class);
                                        String roleName = claims.get("ROLE_", String.class);

                                        Collection<GrantedAuthority> authorities = new ArrayList<>();

                                        if (roleId != null) {
                                            authorities.add(new SimpleGrantedAuthority("ROLE_ID_" + roleId));
                                            authorities.add(new SimpleGrantedAuthority("ROLE_" + roleName));
                                        } else {
                                            authorities.add(new SimpleGrantedAuthority("ROLE_ANONYMOUS"));
                                        }

                                        if (userId != null) {
                                            authorities.add(new SimpleGrantedAuthority("USER_" + userId));
                                        }


                                        UsernamePasswordAuthenticationToken authToken = new UsernamePasswordAuthenticationToken(
                                                new User(username, "", Collections.emptyList()),
                                                null,
                                                authorities
                                        );

                                        authToken.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
                                        SecurityContextHolder.getContext().setAuthentication(authToken);
                                    } else {
                                        log.warn("JWT authentication failed: User '{}' not found in tenant '{}'", username, tenantName);
                                    }
                                } else {
                                    log.warn("JWT authentication failed: Tenant '{}' not found or inactive", tenantName);
                                }
                            }
                        }
                    }
                } catch (Exception e) {
                    log.error("JWT authentication error: {}", e.getMessage());
                }
            }

            filterChain.doFilter(request, response);
        } finally {
            // Always clear tenant context to avoid leaking it to the next request on the same thread
            TenantContext.clear();
        }
    }
}
