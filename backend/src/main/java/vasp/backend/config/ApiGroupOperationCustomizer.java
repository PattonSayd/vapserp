package vasp.backend.config;

import io.swagger.v3.oas.models.Operation;
import org.springdoc.core.customizers.OperationCustomizer;
import org.springframework.web.method.HandlerMethod;

public class ApiGroupOperationCustomizer implements OperationCustomizer {

    private final String targetGroup;
    private final boolean excludeMode;

    public ApiGroupOperationCustomizer(String targetGroup, boolean excludeMode) {
        this.targetGroup = targetGroup;
        this.excludeMode = excludeMode;
    }

    @Override
    public Operation customize(Operation operation, HandlerMethod handlerMethod) {
        // Check method-level annotation first
        ApiGroup methodAnnotation = handlerMethod.getMethodAnnotation(ApiGroup.class);
        if (methodAnnotation != null) {
            return filterOperation(operation, methodAnnotation.value());
        }

        // Check class-level annotation
        ApiGroup classAnnotation = handlerMethod.getBeanType().getAnnotation(ApiGroup.class);
        if (classAnnotation != null) {
            return filterOperation(operation, classAnnotation.value());
        }

        // If no annotation, include in public but not in superadmin
        if (excludeMode) {
            return operation; // Include in public (no annotation means public)
        } else {
            return null; // Exclude from superadmin (no annotation means not superadmin)
        }
    }

    private Operation filterOperation(Operation operation, String[] groups) {
        boolean hasSuperAdmin = containsGroup(groups, targetGroup);

        if (excludeMode) {
            // Public API: exclude if it has "superadmin" group
            return hasSuperAdmin ? null : operation;
        } else {
            // SuperAdmin API: include only if it has "superadmin" group
            return hasSuperAdmin ? operation : null;
        }
    }

    private boolean containsGroup(String[] groups, String target) {
        for (String group : groups) {
            if (group.equals(target)) {
                return true;
            }
        }
        return false;
    }
}