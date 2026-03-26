package vasp.backend.annotations.text;

import jakarta.validation.ConstraintValidator;
import jakarta.validation.ConstraintValidatorContext;

import java.util.UUID;

public class NotEmptyOrNullUUIDValidator implements ConstraintValidator<NotEmptyOrNull, UUID> {

    @Override
    public void initialize(NotEmptyOrNull constraintAnnotation) {
    }

    @Override
    public boolean isValid(UUID value, ConstraintValidatorContext context) {
        return value != null;
    }
}
