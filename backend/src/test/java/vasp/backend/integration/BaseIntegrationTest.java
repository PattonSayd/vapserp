package vasp.backend.integration;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.BeforeAll;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.annotation.Import;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.config.TestMinioServiceConfig;
import vasp.backend.entities.Organization;
import vasp.backend.entities.User;
import vasp.backend.entities.security.Role;
import vasp.backend.repositories.security.OrganizationRepository;
import vasp.backend.repositories.security.RoleRepository;
import vasp.backend.repositories.security.UserRepository;
import vasp.backend.util.JwtUtil;

/**
 * Base class for integration tests.
 * Note: Without extending this class, tests will fail. So please extend your test class with this.
 */
@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
@Transactional
@Import(TestMinioServiceConfig.class)
public abstract class BaseIntegrationTest {

    @Autowired
    protected MockMvc mockMvc;

    @Autowired
    protected ObjectMapper objectMapper;

    protected static Organization testOrganization;
    protected static User testUser;
    protected static Role testRole;
    protected static String authToken;

    private static boolean initialized = false;

    @BeforeAll
    public static void baseSetup(@Autowired OrganizationRepository orgRepo,
                                   @Autowired UserRepository userRepo,
                                   @Autowired RoleRepository roleRepo,
                                   @Autowired PasswordEncoder encoder,
                                   @Autowired JwtUtil jwt) {
        if (!initialized) {

            // 1. Create organization
            testOrganization = new Organization();
            testOrganization.setName("Test Company");
            testOrganization.setSchemaName("test_company");
            testOrganization.setTaxNumber("1234567890");
            testOrganization.setAddress("Test Address");
            testOrganization.setSector("Technology");
            testOrganization.setActive(true);
            testOrganization.setContactEmail("test@test.com");
            testOrganization.setContactPhone("+1234567890");
            testOrganization = orgRepo.save(testOrganization);

            // 2. Create role
            testRole = new Role();
            testRole.setName("ADMIN");
            testRole = roleRepo.save(testRole);

            // 3. Create user
            testUser = new User();
            testUser.setUsername("testuser");
            testUser.setPassword(encoder.encode("testpass123"));
            testUser.setFullName("Test User");
            testUser.setActive(true);
            testUser.setRole(testRole);
            testUser = userRepo.save(testUser);

            // 4. Generate JWT token
            authToken = jwt.generateToken(
                    testUser.getUsername() + "@" + testOrganization.getName(),
                    testUser.getId(),
                    testRole
            );
            initialized = true;
        }
    }
    /**
     * Returns the test user
     */
    protected User getTestUser() {
        return testUser;
    }

    /**
     * Returns the test organization
     */
    protected Organization getTestOrganization() {
        return testOrganization;
    }

    /**
     * Creates the Authorization header value
     */
    protected String authHeader() {
        return "Bearer " + authToken;
    }
}
