package vasp.backend.service;

import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Service for sending emails via Brevo API
 * This is the recommended method as it doesn't require sender verification
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class BrevoEmailService {

    private final ObjectMapper objectMapper;
    private final HttpClient httpClient = HttpClient.newHttpClient();

    @Value("${brevo.api.key}")
    private String apiKey;

    @Value("${brevo.api.url}")
    private String apiUrl;

    @Value("${brevo.sender.email}")
    private String defaultSenderEmail;

    @Value("${brevo.sender.name}")
    private String defaultSenderName;

    /**
     * Send email to multiple recipients with custom sender
     *
     * @param recipientList List of recipient email addresses
     * @param subject       Email subject
     * @param text          Email body (plain text)
     * @param htmlBody      Email body (HTML) - optional
     */
    public void sendEmail(List<String> recipientList, String subject, String text, String htmlBody) {
        try {
            // Build request body
            Map<String, Object> emailData = new HashMap<>();

            // Sender
            Map<String, String> sender = new HashMap<>();
            sender.put("email", defaultSenderEmail);
            sender.put("name", defaultSenderName);
            emailData.put("sender", sender);

            // Recipients
            List<Map<String, String>> recipients = recipientList.stream()
                    .map(email -> {
                        Map<String, String> recipient = new HashMap<>();
                        recipient.put("email", email);
                        return recipient;
                    })
                    .toList();
            emailData.put("to", recipients);

            // Subject
            emailData.put("subject", subject);

            // Content
            if (htmlBody != null && !htmlBody.isEmpty()) {
                emailData.put("htmlContent", htmlBody);
            }
            if (text != null && !text.isEmpty()) {
                emailData.put("textContent", text);
            }

            // Convert to JSON
            String jsonBody = objectMapper.writeValueAsString(emailData);

            // Build HTTP request
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(apiUrl))
                    .header("accept", "application/json")
                    .header("content-type", "application/json")
                    .header("api-key", apiKey)
                    .POST(HttpRequest.BodyPublishers.ofString(jsonBody))
                    .build();

            // Send request
            HttpResponse<String> response = httpClient.send(request, HttpResponse.BodyHandlers.ofString());

            if (response.statusCode() >= 200 && response.statusCode() < 300) {
                log.info("Email sent successfully via Brevo API to {} recipients. Response: {}",
                        recipientList.size(), response.body());
            } else {
                log.error("Failed to send email via Brevo API. Status: {}, Response: {}",
                        response.statusCode(), response.body());
                throw new RuntimeException("Failed to send email via Brevo API. Status: " + response.statusCode());
            }

        } catch (Exception e) {
            log.error("Error sending email via Brevo API to: {}", recipientList, e);
            throw new RuntimeException("Failed to send email via Brevo API", e);
        }
    }
}
