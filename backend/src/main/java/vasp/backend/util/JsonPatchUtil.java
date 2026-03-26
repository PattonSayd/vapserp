package vasp.backend.util;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.SerializationFeature;
import com.fasterxml.jackson.databind.ser.impl.SimpleFilterProvider;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import com.github.fge.jsonpatch.JsonPatch;
import org.hibernate.proxy.HibernateProxy;
import vasp.backend.exceptions.AccessDeniedException;
import vasp.backend.validator.Validator;

import java.util.Arrays;
import java.util.Set;

public final class JsonPatchUtil {

    private JsonPatchUtil() {
        // Utility class — prevent instantiation
    }

    // ⚙️ Default configuration
    private static final Set<String> DEFAULT_ALLOWED_OPERATIONS = Set.of("replace", "add");
    private static final Set<String> DEFAULT_RESTRICTED_FIELDS = Set.of(
            "id", "createdAt", "createdBy", "deleted"
    );

    private static final ObjectMapper objectMapper = new ObjectMapper()
            .setFilterProvider(new SimpleFilterProvider().setFailOnUnknownId(false))
            .registerModule(new JavaTimeModule())
            .addMixIn(HibernateProxy.class, IgnoreHibernateProxyMixin.class)
            .configure(SerializationFeature.FAIL_ON_EMPTY_BEANS, false)
            .configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);

    // 🧩 Public entry points
    public static <T> T applyAndValidate(JsonPatch patch, T target, Class<T> targetClass) {
        return applyAndValidate(patch, target, targetClass, null, null, null);
    }

    public static <T> T applyAndValidate(JsonPatch patch, T target, Class<T> targetClass, Validator<T> validator) {
        return applyAndValidate(patch, target, targetClass, validator, null, null);
    }

    public static <T> T applyAndValidate(JsonPatch patch, T target, Class<T> targetClass, Set<String> allowedOps) {
        return applyAndValidate(patch, target, targetClass, null, allowedOps, null);
    }

    public static <T> T applyAndValidate(
            JsonPatch patch,
            T target,
            Class<T> targetClass,
            Validator<T> validator,
            Set<String> allowedOps
    ) {
        return applyAndValidate(patch, target, targetClass, validator, allowedOps, null);
    }

    // 🧠 Core logic
    public static <T> T applyAndValidate(
            JsonPatch patch,
            T target,
            Class<T> targetClass,
            Validator<T> validator,
            Set<String> allowedOps,
            Set<String> restrictedFields
    ) {
        T patched = applyPatch(patch, target, targetClass, allowedOps, restrictedFields);
        if (validator != null) validator.validate(patched);
        return patched;
    }

    private static <T> T applyPatch(
            JsonPatch patch,
            T target,
            Class<T> targetClass,
            Set<String> allowedOps,
            Set<String> restrictedFields
    ) {
        try {
            JsonNode patchNode = objectMapper.valueToTree(patch);
            validatePatch(patchNode,
                    allowedOps != null ? allowedOps : DEFAULT_ALLOWED_OPERATIONS,
                    restrictedFields != null ? restrictedFields : DEFAULT_RESTRICTED_FIELDS
            );

            JsonNode targetNode = objectMapper.valueToTree(target);
            JsonNode patchedNode = patch.apply(targetNode);
            return objectMapper.treeToValue(patchedNode, targetClass);

        } catch (AccessDeniedException e) {
            throw e;
        } catch (Exception e) {
            throw new IllegalArgumentException("Error applying JSON Patch: " + e.getMessage(), e);
        }
    }

    // 🔒 Validation: allowed ops & restricted fields
    private static void validatePatch(JsonNode patchNode, Set<String> allowedOps, Set<String> restrictedFields) {
        for (JsonNode operation : patchNode) {
            // 1️⃣ Validate operation type
            String op = getRequiredText(operation, "op");
            if (!allowedOps.contains(op.toLowerCase())) {
                throw new AccessDeniedException("Patch operation '" + op + "' is not allowed.");
            }

            // 2️⃣ Validate field path
            String path = getRequiredText(operation, "path");
            String normalizedPath = path.startsWith("/") ? path.substring(1) : path;
            String[] pathParts = normalizedPath.split("/");

            for (int i = 0; i < pathParts.length; i++) {
                String joinedPath = String.join("/", Arrays.copyOfRange(pathParts, 0, i + 1));

                if (restrictedFields.contains(pathParts[i]) || restrictedFields.contains(joinedPath)) {
                    throw new AccessDeniedException(
                            "Modification of restricted field '" + path + "' is not allowed."
                    );
                }
            }
        }
    }

    // 🧰 Helper to ensure path/op exist
    private static String getRequiredText(JsonNode node, String fieldName) {
        JsonNode valueNode = node.get(fieldName);
        if (valueNode == null || !valueNode.isTextual()) {
            throw new IllegalArgumentException("Invalid patch operation: missing or invalid '" + fieldName + "' field.");
        }
        return valueNode.asText();
    }

    // 🧩 Hibernate proxy ignore mixin
    public abstract static class IgnoreHibernateProxyMixin {
        @JsonIgnore
        public abstract Object getHibernateLazyInitializer();

        @JsonIgnore
        public abstract Object getHandler();
    }
}
