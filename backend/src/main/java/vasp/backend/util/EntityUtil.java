package vasp.backend.util;

import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

public class EntityUtil {
    public static List<String> getFieldNames(Class<?> dtoClass) {
        String className = dtoClass.getSimpleName(); // e.g., "Product"
        return Arrays.stream(dtoClass.getDeclaredFields())
                .map(field -> className + "." + field.getName())
                .collect(Collectors.toList());
    }



    // New method: multiple classes
    public static List<String> getFieldNames(List<Class<?>> classes) {
        return classes.stream()
                .flatMap(clazz -> Arrays.stream(clazz.getDeclaredFields())
                        .map(field -> clazz.getSimpleName() + "." + field.getName()))
                .collect(Collectors.toList());
    }
}
