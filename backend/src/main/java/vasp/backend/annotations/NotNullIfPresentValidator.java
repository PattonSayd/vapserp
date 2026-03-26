package vasp.backend.annotations;

import jakarta.validation.ConstraintValidator;
import jakarta.validation.ConstraintValidatorContext;
import org.openapitools.jackson.nullable.JsonNullable;

public class NotNullIfPresentValidator implements ConstraintValidator<NotNullIfPresent, JsonNullable<?>> {

    @Override
    public boolean isValid(JsonNullable<?> value, ConstraintValidatorContext context) {

        // Field not provided → allowed
        if (value == null || !value.isPresent()) {
            return true;
        }

        // Field is provided → must not be null
        return value.get() != null;
    }
}