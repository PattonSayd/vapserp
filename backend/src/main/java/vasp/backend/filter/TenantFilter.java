package vasp.backend.filter;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;
import vasp.backend.config.TenantContext;

import java.io.IOException;

/**
 * Cleanup filter that ensures TenantContext is always cleared per request.
 * Actual tenant resolution and authentication happen in JwtAuthFilter.
 */
@Component
public class TenantFilter extends OncePerRequestFilter {

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response,
                                    FilterChain filterChain) throws ServletException, IOException {
        try {
            filterChain.doFilter(request, response);
        } finally {
            // Always clear tenant context after request to prevent ThreadLocal leakage
            TenantContext.clear();
        }
    }
}