package vasp.backend.config;

import com.fasterxml.jackson.databind.ser.FilterProvider;
import com.fasterxml.jackson.databind.ser.impl.SimpleBeanPropertyFilter;
import com.fasterxml.jackson.databind.ser.impl.SimpleFilterProvider;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.MethodParameter;
import org.springframework.http.MediaType;
import org.springframework.http.converter.HttpMessageConverter;
import org.springframework.http.converter.json.MappingJacksonValue;
import org.springframework.http.server.ServerHttpRequest;
import org.springframework.http.server.ServerHttpResponse;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.servlet.mvc.method.annotation.ResponseBodyAdvice;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.security.FieldPermissionService;
import vasp.backend.service.security.UserService;

/**
 * This class intercepts responses from controller methods annotated with @BusinessOperation
 * and applies JSON filtering based on user permissions.
 */
@ControllerAdvice
public class JsonFilterAdvice implements ResponseBodyAdvice<Object> {

    /** Service to get field permissions based on user roles.
     */
     private final FieldPermissionService fieldPermissionService;
     private final UserService userService;

    public JsonFilterAdvice(FieldPermissionService fieldPermissionService, UserService userService) {
        this.fieldPermissionService = fieldPermissionService;
        this.userService = userService;
    }
    /**
     * This method checks if the controller method or its class
     * is annotated with @BusinessOperation.
     */
    @Override
    public boolean supports(MethodParameter returnType,
                            Class<? extends HttpMessageConverter<?>> converterType) {
        try {
            return returnType.hasMethodAnnotation(BusinessOperation.class)
                    || returnType.getContainingClass().isAnnotationPresent(BusinessOperation.class);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    /**
     * This method is called before the response body is written.
     * It checks for the @BusinessOperation annotation and hides
     * the appropriate JSON filter based on user permissions.
     */
    @Override
    public Object beforeBodyWrite(Object body,
                                  MethodParameter returnType,
                                  MediaType selectedContentType,
                                  Class<? extends HttpMessageConverter<?>> selectedConverterType,
                                  ServerHttpRequest request,
                                  ServerHttpResponse response) {

        if (body == null) return null;

        BusinessOperation annotation = returnType.getMethodAnnotation(BusinessOperation.class);
        if (annotation == null) return body;

        ModuleItemEnum module = annotation.value();

        var hiddenFields = fieldPermissionService.getHiddenFieldsForRole(module.name(),userService.currentRoleId());
        // Always wrap so a FilterProvider is available for @JsonFilter types
        MappingJacksonValue wrapper = new MappingJacksonValue(body);

        SimpleBeanPropertyFilter filter = (hiddenFields == null || hiddenFields.isEmpty())
                ? SimpleBeanPropertyFilter.serializeAll() // no-op
                : SimpleBeanPropertyFilter.serializeAllExcept(new java.util.HashSet<>(hiddenFields)); // aply filter

        FilterProvider filters = new SimpleFilterProvider()
                .addFilter(module.name(), filter)
                .setFailOnUnknownId(false); // don't blow up if other @JsonFilter ids appear

        wrapper.setFilters(filters);
        return wrapper;
    }
}
