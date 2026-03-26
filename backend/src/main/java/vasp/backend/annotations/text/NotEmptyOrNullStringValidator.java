package vasp.backend.annotations.text;

import jakarta.validation.ConstraintValidator;
import jakarta.validation.ConstraintValidatorContext;

public class NotEmptyOrNullStringValidator implements ConstraintValidator<NotEmptyOrNull, String> {

    @Override
    public void initialize(NotEmptyOrNull constraintAnnotation) {
    }

    @Override
    public boolean isValid(String value, ConstraintValidatorContext context) {
        return value != null && !value.trim().isEmpty();
    }
}
