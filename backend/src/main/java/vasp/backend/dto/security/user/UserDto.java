package vasp.backend.dto.security.user;

import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.User;

import java.util.UUID;

public record UserDto(UUID id,
                      String docPrefix,
                      String username,
                      String fullName,
                      String email,
                      Boolean isActive,
                      NamedRef role,
                      NamedRef responsibilityCenter,
                      NamedRef bankAccount,
                      NamedRef cashAccount,
                      NamedRef userGroup,
                      NamedRef warehouse,
                      NamedRef project,
                      NamedRef customer,
                      NamedRef supplier) {

    public static UserDto fromEntity(User usr) {
        return new UserDto(usr.getId(),
                usr.getDocPrefix(),
                usr.getUsername(),
                usr.getFullName(),
                usr.getEmail(),
                usr.isActive(),
                usr.getRole() != null ? new NamedRef(usr.getRole().getId(), usr.getRole().getName()) : null,
                usr.getResponsibilityCenter() != null ? new NamedRef(usr.getResponsibilityCenter().getId(), usr.getResponsibilityCenter().getName()) : null,
                usr.getBankAccount() != null ? new NamedRef(usr.getBankAccount().getId(), usr.getBankAccount().getName()) : null,
                usr.getCashAccount() != null ? new NamedRef(usr.getCashAccount().getId(), usr.getCashAccount().getName()) : null,
                usr.getUserGroup() != null ? new NamedRef(usr.getUserGroup().getId(), usr.getUserGroup().getName()) : null,
                usr.getWarehouse() != null ? new NamedRef(usr.getWarehouse().getId(), usr.getWarehouse().getName()) : null,
                usr.getProject() != null ? new NamedRef(usr.getProject().getId(), usr.getProject().getName()) : null,
                usr.getCustomer() != null ? new NamedRef(usr.getCustomer().getId(), usr.getCustomer().getName()) : null,
                usr.getSupplier() != null ? new NamedRef(usr.getSupplier().getId(), usr.getSupplier().getName()) : null
        );
    }
}
