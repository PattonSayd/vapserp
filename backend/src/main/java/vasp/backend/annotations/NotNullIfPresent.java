package vasp.backend.annotations;

import jakarta.validation.Constraint;
import jakarta.validation.Payload;

import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

@Target({ ElementType.FIELD })
@Retention(RetentionPolicy.RUNTIME)
@Constraint(validatedBy = NotNullIfPresentValidator.class)
public @interface NotNullIfPresent {

    String message() default "Value cannot be null when provided";

    Class<?>[] groups() default {};

    Class<? extends Payload>[] payload() default {};
}

