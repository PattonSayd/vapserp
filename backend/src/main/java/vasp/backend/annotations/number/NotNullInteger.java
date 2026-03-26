package vasp.backend.annotations.number;

import jakarta.validation.Constraint;
import jakarta.validation.Payload;

import java.lang.annotation.*;

@Documented
@Constraint(validatedBy = {
        NotEmptyOrNullIntegerValidator.class
})
@Target({ElementType.FIELD, ElementType.PARAMETER,ElementType.METHOD})
@Retention(RetentionPolicy.RUNTIME)
public @interface NotNullInteger {
    String message() default "Integer must not be null";
    Class<?>[] groups() default {};
    Class<? extends Payload>[] payload() default {};
}