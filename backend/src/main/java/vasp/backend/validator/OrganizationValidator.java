package vasp.backend.validator;

import vasp.backend.dto.organization.OrganizationCreateDto;

public interface OrganizationValidator {
        void validateForCreate(OrganizationCreateDto organization);
}
