package vasp.backend.controller.security;

import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.LoginResponse;
import vasp.backend.dto.OrganizationLoginResponse;
import vasp.backend.dto.security.AuthRequest;
import vasp.backend.service.security.UserAuthService;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final UserAuthService userAuthService;

    public AuthController(UserAuthService userAuthService) {
        this.userAuthService = userAuthService;
    }

    @PostMapping("/signup")
    public ResponseWrapper<LoginResponse> signup(@Valid @RequestBody AuthRequest request) {
        return userAuthService.signup(request);
    }

    @PostMapping("/login")
    public ResponseWrapper<OrganizationLoginResponse> login(@Valid @RequestBody AuthRequest request) {
        return userAuthService.login(request);
    }
}
