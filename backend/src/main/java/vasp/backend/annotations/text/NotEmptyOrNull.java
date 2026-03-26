package vasp.backend.annotations.text;

import jakarta.validation.Constraint;
import jakarta.validation.Payload;

import java.lang.annotation.*;

@Documented
@Constraint(validatedBy = {
        NotEmptyOrNullStringValidator.class,
        NotEmptyOrNullUUIDValidator.class
})
@Target({ElementType.FIELD, ElementType.PARAMETER,ElementType.METHOD})
@Retention(RetentionPolicy.RUNTIME)
public @interface NotEmptyOrNull {
    String message() default "String | UUID must not be null or empty";
    Class<?>[] groups() default {};
    Class<? extends Payload>[] payload() default {};
}