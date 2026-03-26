package vasp.backend.dto.purchasing.importDocument;

import vasp.backend.dto.auditable.AuditableDtoImpl;
import vasp.backend.dto.auditable.AuditableMapper;
import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.purchasing.ImportDocument;
import vasp.backend.enums.purchasing.ExpenseDistributionCriteria;

import java.util.UUID;

public record ImportDocumentDto(
        UUID id,
        String code,
        String name,
        String description,
        NamedRef customer,
        NamedRef departureCountry,
        NamedRef custom,
        NamedRef accountingGroup,
        ExpenseDistributionCriteria expenseDistributionCriteria,
        AuditableDtoImpl auditable
) {

    public static ImportDocumentDto fromEntity(ImportDocument entity) {
        return new ImportDocumentDto(
                entity.getId(),
                entity.getCode(),
                entity.getName(),
                entity.getDescription(),
                entity.getCustomer() != null ? new NamedRef(entity.getCustomer().getId(), entity.getCustomer().getName()) : null,
                entity.getDepartureCountry() != null ? new NamedRef(entity.getDepartureCountry().getId(), entity.getDepartureCountry().getName()) : null,
                entity.getCustoms() != null ? new NamedRef(entity.getCustoms().getId(), entity.getCustoms().getName()) : null,
                entity.getAccountingGroup() != null ? new NamedRef(entity.getAccountingGroup().getId(), entity.getAccountingGroup().getName()) : null,
                entity.getExpenseDistributionCriteria() != null ? entity.getExpenseDistributionCriteria() : null,
                AuditableMapper.fromEntity(entity)
        );
    }
}

