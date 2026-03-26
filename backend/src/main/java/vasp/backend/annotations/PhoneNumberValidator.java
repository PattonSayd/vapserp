package vasp.backend.annotations;

import jakarta.validation.ConstraintValidator;
import jakarta.validation.ConstraintValidatorContext;

import java.util.regex.Pattern;

public class PhoneNumberValidator implements ConstraintValidator<ValidPhone, String> {

    // Regex allows formats like: 994 55 558 0056
    private static final String PHONE_REGEX =
            "^(994)\\s?(50|51|55|70|77|90)\\s?\\d{3}\\s?\\d{4}$";

    private static final Pattern PHONE_PATTERN = Pattern.compile(PHONE_REGEX);

    @Override
    public boolean isValid(String value, ConstraintValidatorContext context) {
        if (value == null || value.isBlank()) {
            return false;
        }
        return PHONE_PATTERN.matcher(value).matches();
    }
}
