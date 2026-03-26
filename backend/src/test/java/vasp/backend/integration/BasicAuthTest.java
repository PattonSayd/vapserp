package vasp.backend.integration;

import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MvcResult;
import vasp.backend.dto.security.AuthRequest;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultHandlers.print;

/**
 * Basic authentication test.
 * Extends BaseIntegrationTest, so tenant/user/token are ready!
 */
public class BasicAuthTest extends BaseIntegrationTest {

    @Test
    public void testLoginWithDirectDatabaseSetup() throws Exception {
        AuthRequest loginRequest = new AuthRequest(
                getTestOrganization().getName(),
                getTestUser().getUsername(),
                "testpass123"
        );

        String requestJson = objectMapper.writeValueAsString(loginRequest);

        MvcResult result = mockMvc.perform(post("/api/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(requestJson))
                .andDo(print())
                .andReturn();

        String responseBody = result.getResponse().getContentAsString();

        var jsonResponse = objectMapper.readTree(responseBody);

        if (jsonResponse.has("success") && jsonResponse.get("success").asBoolean()) {
            // Get token
            String token = jsonResponse.get("data").get("token").asText();
            String username = jsonResponse.get("data").get("username").asText();

            assertThat(token).isNotNull();
            assertThat(token).isNotEmpty();
            assertThat(username).isEqualTo(getTestUser().getUsername());

        } else {
            String errorMessage = jsonResponse.has("message") ? jsonResponse.get("message").asText() : "Unknown error";
           throw new AssertionError("Login failed: " + errorMessage);
        }
    }
}
