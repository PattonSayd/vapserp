package vasp.backend.annotations.number;

import jakarta.validation.Constraint;
import jakarta.validation.Payload;

import java.lang.annotation.*;


@Documented
@Constraint(validatedBy = OnlyPositiveNumberValidator.class)
@Target({ElementType.FIELD, ElementType.PARAMETER,ElementType.METHOD})
@Retention(RetentionPolicy.RUNTIME)
public @interface OnlyPositiveNumber {
    String message() default "Value must not be null and must be a positive number";
    Class<?>[] groups() default {};
    Class<? extends Payload>[] payload() default {};
}