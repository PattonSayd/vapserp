package vasp.backend.dto;

import vasp.backend.dto.common.NamedRef;
import vasp.backend.entities.User;

public record UserDefault(String docPrefix,
                          String username,
                          String fullName,
                          String email,
                          boolean active,
                          NamedRef role,
                          NamedRef group,
                          NamedRef warehouse,
                          NamedRef bankAccount,
                          NamedRef cashAccount,
                          NamedRef project,
                          NamedRef customer,
                          NamedRef supplier,
                          NamedRef responsibilityCenter) {


    public static UserDefault  fromEntity(User user){
        return new UserDefault(
                user.getDocPrefix(),
                user.getUsername(),
                user.getFullName(),
                user.getEmail(),
                user.isActive(),
                user.getRole() != null  ? new NamedRef(user.getRole().getId(),user.getRole().getName()) : null,
                user.getUserGroup() != null  ? new NamedRef(user.getUserGroup().getId(),user.getUserGroup().getName()) : null,
                user.getWarehouse() != null  ? new NamedRef(user.getWarehouse().getId(),user.getWarehouse().getName()) : null,
                user.getBankAccount() != null  ? new NamedRef(user.getBankAccount().getId(),user.getBankAccount().getName()) : null,
                user.getCashAccount() != null  ? new NamedRef(user.getCashAccount().getId(),user.getCashAccount().getName()) : null,
                user.getProject() != null  ? new NamedRef(user.getProject().getId(),user.getProject().getName()) : null,
                user.getCustomer() != null  ? new NamedRef(user.getCustomer().getId(),user.getCustomer().getName()) : null,
                user.getSupplier() != null  ? new NamedRef(user.getSupplier().getId(),user.getSupplier().getName()) : null,
                user.getResponsibilityCenter() != null  ? new NamedRef(user.getResponsibilityCenter().getId(),user.getResponsibilityCenter().getName()) : null
        );
    }
}
