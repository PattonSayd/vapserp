package vasp.backend.validator.admin.user;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import vasp.backend.dto.security.user.UserCreateDto;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.service.CashAccountService;
import vasp.backend.service.ProjectService;
import vasp.backend.service.WarehouseService;
import vasp.backend.service.customer.CustomerService;
import vasp.backend.service.security.RoleService;
import vasp.backend.service.security.UserGroupService;
import vasp.backend.service.security.UserService;

@Slf4j
@Component
public class UserValidatorImpl implements UserValidator {

    private final UserService userService;
    private final RoleService roleService;
    private final UserGroupService userGroupService;
    private final ProjectService projectService;
    private final CashAccountService cashAccountService;
    private final CustomerService customerService;
    private final WarehouseService warehouseService;

    public UserValidatorImpl(UserService userService,
                             RoleService roleService,
                             UserGroupService userGroupService,
                             ProjectService projectService,
                             CashAccountService cashAccountService, CustomerService customerService, WarehouseService warehouseService) {
        this.userService = userService;
        this.roleService = roleService;
        this.userGroupService = userGroupService;
        this.projectService = projectService;
        this.cashAccountService = cashAccountService;
        this.customerService = customerService;
        this.warehouseService = warehouseService;
    }

    @Override
    public void validate(UserCreateDto incoming) {
        // Username must be unique
        if(userService.findByUsername(incoming.username()).isPresent()) {
            log.error("User With name '{}' ", incoming.username());
            throw new AlreadyExistsException("User With name'" + incoming.username() + "' already exists");
        }

        // Role must exist
        if(incoming.roleId() != null && !roleService.existsById(incoming.roleId())){
            log.error("User Role  with id '{}' not found", incoming.roleId());
            throw new NotFoundException("Role with ID'" + incoming.roleId() + "' not found");
        }

        // If User Group is provided, it must exist
        if(incoming.userGroupId() != null && !userGroupService.existsById(incoming.userGroupId())){
            log.error("User Group  with id '{}' not found", incoming.roleId());
            throw new NotFoundException("User Group with ID'" + incoming.roleId() + "' not found");
        }

        // If Default Project is provided, it must exist
        if(incoming.defaultProjectId() != null && !projectService.existsById(incoming.defaultProjectId())){
            log.error("Project with id '{}' not found", incoming.roleId());
            throw new NotFoundException("Project with ID'" + incoming.roleId() + "' not found");
        }

        // If Default Cash Box is provided, it must exist
        if(incoming.defaultCashAccountId() != null && !cashAccountService.existsById(incoming.defaultCashAccountId())){
            log.error("CashAccount with id '{}' not found", incoming.roleId());
            throw new NotFoundException("CashAccount with ID'" + incoming.roleId() + "' not found");
        }
        // If Default Customer is provided, it must exist
        if(incoming.defaultCustomerId() != null && !customerService.existsById(incoming.defaultCustomerId())){
            log.error("Customer with id '{}' not found", incoming.defaultCustomerId());
            throw new NotFoundException("Customer with ID'" + incoming.defaultCustomerId() + "' not found");
        }

        // If Default Supplier is provided, it must exist
        if(incoming.defaultSupplierId() != null && !customerService.existsById(incoming.defaultSupplierId())){
            log.error("Supplier with id '{}' not found", incoming.defaultSupplierId());
            throw new NotFoundException("Supplier with ID'" + incoming.defaultSupplierId() + "' not found");
        }

        // If Default Warehouse is provided, it must exist
        if(incoming.defaultWarehouseId() != null && !warehouseService.existsById(incoming.defaultWarehouseId())){
            log.error("Warehouse with id '{}' not found", incoming.defaultWarehouseId());
            throw new NotFoundException("Warehouse with ID'" + incoming.defaultWarehouseId() + "' not found");
        }

    }
}
