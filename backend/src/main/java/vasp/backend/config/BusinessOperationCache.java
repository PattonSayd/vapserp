package vasp.backend.config;

import org.springframework.core.MethodParameter;
import org.springframework.stereotype.Component;
import vasp.backend.annotations.BusinessOperation;

import java.lang.reflect.Method;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Component
public class BusinessOperationCache {
    private final Map<Method, BusinessOperation> cache = new ConcurrentHashMap<>();

    public BusinessOperation get(MethodParameter parameter) {
        return cache.computeIfAbsent(parameter.getMethod(),
                m -> {
                    if (m != null) {
                        return m.getAnnotation(BusinessOperation.class);
                    }
                    return null;
                });
    }
}
