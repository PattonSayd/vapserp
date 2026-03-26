package vasp.backend.config;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.github.fge.jsonpatch.JsonPatch;
import org.springframework.core.MethodParameter;
import org.springframework.http.HttpInputMessage;
import org.springframework.http.converter.HttpMessageConverter;
import org.springframework.web.bind.annotation.ControllerAdvice;
import vasp.backend.annotations.BusinessOperation;
import org.springframework.web.servlet.mvc.method.annotation.RequestBodyAdvice;
import vasp.backend.exceptions.AccessDeniedException;
import vasp.backend.service.security.FieldPermissionService;
import vasp.backend.service.security.UserService;

import java.lang.reflect.Type;
import java.util.Set;
import java.util.stream.Collectors;

@ControllerAdvice
public class JsonPatchRequestBodyAdvice implements RequestBodyAdvice {
    private final ObjectMapper objectMapper;
    private final UserService userService;
    private final FieldPermissionService fieldPermissionService;
    private final BusinessOperationCache businessOperationCache;

    public JsonPatchRequestBodyAdvice(ObjectMapper objectMapper, UserService userService, FieldPermissionService fieldPermissionService, BusinessOperationCache businessOperationCache) {
        this.objectMapper = objectMapper;
        this.userService = userService;
        this.fieldPermissionService = fieldPermissionService;
        this.businessOperationCache = businessOperationCache;
    }

    @Override
    public boolean supports(MethodParameter methodParameter, Type targetType,
                            Class<? extends HttpMessageConverter<?>> converterType) {
        // Only for JsonPath parameter
        return JsonPatch.class.isAssignableFrom(methodParameter.getParameterType());
    }

    @Override
    public Object handleEmptyBody(Object body, HttpInputMessage inputMessage,
                                  MethodParameter parameter, Type targetType,
                                  Class<? extends HttpMessageConverter<?>> converterType) {
        return body;
    }

    @Override
    public HttpInputMessage beforeBodyRead(HttpInputMessage inputMessage, MethodParameter parameter,
                                           Type targetType, Class<? extends HttpMessageConverter<?>> converterType) {
        return inputMessage;
    }

    @Override
    public Object afterBodyRead(Object body, HttpInputMessage inputMessage, MethodParameter parameter,
                                Type targetType, Class<? extends HttpMessageConverter<?>> converterType) {
        if (body instanceof JsonPatch patch) {

            //We use the cache to avoid additional reflection overhead (after the first query).
            BusinessOperation bo = businessOperationCache.get(parameter);
            if (bo == null) {
                throw new AccessDeniedException("BusinessOperation annotation not added to the action.");
            }

            //get user role
            var roleId = userService.currentRoleId();

            //get restricted field and add / to start.
            Set<String> restrictedFields = fieldPermissionService.getHiddenFieldsForRole(bo.value().name(), roleId)
                    .stream()
                    .map(f -> "/" + f)
                    .collect(Collectors.toSet());

            JsonNode patchNode = objectMapper.valueToTree(patch);

            for (JsonNode op : patchNode) {
                String path = op.get("path").asText();
                if (restrictedFields.contains(path)) {
                    throw new AccessDeniedException("User cannot update restricted fields.Field : " + path);
                }
            }
        }
        return body;
    }
}
