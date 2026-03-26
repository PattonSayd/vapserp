package vasp.backend.validator;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.organization.OrganizationCreateDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.repositories.security.OrganizationRepository;


@Component
@RequiredArgsConstructor
@Slf4j
public class OrganizationValidatorImpl implements OrganizationValidator {

    private final OrganizationRepository repository;

    @Override
    public void validateForCreate(OrganizationCreateDto organization) {
        if (repository.existsByName(organization.companyName())) {
            log.error("Organization with name '{}' already exists", organization.companyName());
            throw new AlreadyExistsException("Organization with name '" + organization.companyName() + "' already exists");
        }

        String schemaName = organization.generateSchemaName();

        if (repository.existsBySchemaName(schemaName)) {
            log.error("Schema with name '{}' already exists", schemaName);
            throw new AlreadyExistsException("Schema with name '" + schemaName + "' already exists");
        }
    }
}
