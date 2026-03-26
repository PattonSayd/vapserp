package vasp.backend.dto.purchasing.importDocument;

import jakarta.validation.constraints.NotNull;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.area.Area;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.importFiles.Customs;
import vasp.backend.entities.purchasing.ImportAccountingGroup;
import vasp.backend.entities.purchasing.ImportDocument;
import vasp.backend.enums.purchasing.ExpenseDistributionCriteria;

import java.util.UUID;

public record ImportDocumentCreateDto(
        @NotEmptyOrNull String code,
        @NotEmptyOrNull String name,
        String description,
        @NotEmptyOrNull UUID customerId,
        UUID departureCountryId,
        UUID customId,
        UUID accountingGroupId,
        @NotNull ExpenseDistributionCriteria expenseDistributionCriteria
) {

    public static ImportDocument toEntity(UUID id, ImportDocumentCreateDto dto,
                                          Customer customer,
                                          Area departureCountry,
                                          Customs customs,
                                          ImportAccountingGroup accountingGroup) {
        ImportDocument entity = new ImportDocument();
        entity.setId(id);
        entity.setCode(dto.code());
        entity.setName(dto.name());
        entity.setDescription(dto.description());
        entity.setCustomer(customer);
        entity.setDepartureCountry(departureCountry);
        entity.setCustoms(customs);
        entity.setAccountingGroup(accountingGroup);
        entity.setExpenseDistributionCriteria(dto.expenseDistributionCriteria());
        return entity;
    }

    public static ImportDocumentCreateDto fromEntity(ImportDocument entity) {
        return new ImportDocumentCreateDto(
                entity.getCode(),
                entity.getName(),
                entity.getDescription(),
                entity.getCustomer() != null ? entity.getCustomer().getId() : null,
                entity.getDepartureCountry() != null ? entity.getDepartureCountry().getId() : null,
                entity.getCustoms() != null ? entity.getCustoms().getId() : null,
                entity.getAccountingGroup() != null ? entity.getAccountingGroup().getId() : null,
                entity.getExpenseDistributionCriteria() != null ? entity.getExpenseDistributionCriteria() : null
        );
    }
}
