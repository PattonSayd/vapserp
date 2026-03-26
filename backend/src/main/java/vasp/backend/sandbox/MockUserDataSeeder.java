package vasp.backend.sandbox;

import jakarta.persistence.EntityManager;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.FieldPermissionDto;
import vasp.backend.dto.RoleDto;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.security.role.RoleCreateDto;
import vasp.backend.entities.User;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.module.Module;
import vasp.backend.entities.security.Privilege;
import vasp.backend.entities.security.RecordScope;
import vasp.backend.entities.security.Role;
import vasp.backend.entities.security.TimeScope;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.enums.ModuleEnum;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.enums.ModuleType;
import vasp.backend.repositories.ModuleRepository;
import vasp.backend.repositories.WarehouseRepository;
import vasp.backend.repositories.customer.CustomerRepository;
import vasp.backend.repositories.security.PrivilegeRepository;
import vasp.backend.repositories.security.UserRepository;
import vasp.backend.service.security.FieldPermissionService;
import vasp.backend.service.security.RoleService;
import vasp.backend.service.security.UserService;

import java.util.*;


@Service
@RequiredArgsConstructor
@Slf4j
@Transactional
public class MockUserDataSeeder {

    private final RoleService roleService;
    private final UserService userService;
    private final PrivilegeRepository privilegeRepository;
    private final ModuleRepository moduleRepository;
    private final FieldPermissionService fieldPermissionService;
    private final EntityManager entityManager;
    private final UserRepository userRepository;
    private final CustomerRepository customerRepository;
    private final WarehouseRepository warehouseRepository;

    // Helper to upsert a Privilege row for a given role + document with per-action scopes
    private void upsertPrivilege(
            Role role,
            ModuleEnum moduleEnum,
            ModuleItemEnum documentEnum,
            RecordScope viewRS, TimeScope viewTS,
            RecordScope createRS, TimeScope createTS,
            RecordScope updateRS, TimeScope updateTS,
            RecordScope deleteRS, TimeScope deleteTS
    ) {
        // Ensure modules seeded
        var parentOpt = moduleRepository.findAll().stream()
                .filter(m -> m.getName().equals(moduleEnum.name()))
                .findFirst();
        if (parentOpt.isEmpty()) {
            throw new IllegalStateException("No modules found. Initialize modules first.");
        }
        var parent = moduleRepository.findAll().stream()
                .filter(m -> m.getName().equals(moduleEnum.name()))
                .findFirst()
                .orElse(null);

        if (parent == null) return;

        Module md = moduleRepository.findAllByParent_IdOrderByOrderNumberAsc(parent.getId()).stream()
                .filter(d -> d.getName().equals(documentEnum.name()))
                .findFirst()
                .orElse(null);
        if (md == null) return;

        boolean exists = privilegeRepository.existsByRole_IdAndModule_Id(role.getId(), md.getId());
        if (exists) return; // respect unique key; do not override if present

        Privilege p = new Privilege();
        p.setRole(role);
        p.setModule(md);
        p.setViewRecordScope(viewRS);
        p.setViewTimeScope(viewTS);
        p.setCreateRecordScope(createRS);
        p.setCreateTimeScope(createTS);
        p.setUpdateRecordScope(updateRS);
        p.setUpdateTimeScope(updateTS);
        p.setDeleteRecordScope(deleteRS);
        p.setDeleteTimeScope(deleteTS);
        privilegeRepository.save(p);
    }

    private Map<String, Object> createUserDefaults(Role userRole, User user) {
        Map<String, Object> result = new HashMap<>();
        log.info("Creating defaults for user: {} (role: {})", user.getUsername(), userRole.getName());

        ModuleEnum stockModule = ModuleEnum.STOCK_MANAGEMENT;
        ModuleItemEnum stockDocument = ModuleItemEnum.PRODUCT_DEFINITION_CARD;

        // Assign privileges according to the new model based on role name
        if (userRole.getName() != null && userRole.getName().trim().equalsIgnoreCase("DEPO")) {
            // DEPO: OWN_GROUP for VIEW/CREATE/UPDATE/DELETE, with ANY time (no time restriction)
            upsertPrivilege(
                    userRole, stockModule, stockDocument,
                    RecordScope.OWN_GROUP, TimeScope.ANY, // VIEW
                    RecordScope.OWN_GROUP, TimeScope.ANY, // CREATE
                    RecordScope.OWN_GROUP, TimeScope.ANY, // UPDATE
                    RecordScope.OWN_GROUP, TimeScope.ANY  // DELETE
            );
        } else if (userRole.getName() != null && userRole.getName().trim().equalsIgnoreCase("SATICI")) {
            // SATICI: TODAY_OWN_GROUP for all actions
            upsertPrivilege(
                    userRole, stockModule, stockDocument,
                    RecordScope.OWN_GROUP, TimeScope.TODAY, // VIEW
                    RecordScope.OWN_GROUP, TimeScope.TODAY, // CREATE
                    RecordScope.OWN_GROUP, TimeScope.TODAY, // UPDATE
                    RecordScope.OWN_GROUP, TimeScope.TODAY  // DELETE
            );
        }

        // No need to save role just to persist privileges; privileges were saved directly
        result.put("role", userRole.getName());
        result.put("user", user.getUsername());
        return result;
    }

    /**
     * Creates roles/users and assigns example field permissions and privileges.
     */
    public Map<String, Object> initializeDefaultPermissionsForExistingUsers() {
        Map<String, Object> outcome = new HashMap<>();
        // Ensure modules are present
        var parentOpt = moduleRepository.findAll().stream().findFirst();
        if (parentOpt.isEmpty()) {
            throw new IllegalStateException("No modules found. Initialize modules first.");
        }

        Role depoRole = createRole("DEPO");
        Role adminRole = createRole("ADMIN");
        Role cashierRole = createRole("CASHIER");

        User admin = userService.createIfNotExists("admin", "hetzner admin", "password", adminRole);
        User depo = userService.createIfNotExists("depo", "depo user", "password", depoRole);
        User satici = userService.createIfNotExists("cashier", "cashier user", "password", cashierRole);


        Optional<User> adminOpt = userService.findByUsername("admin");
        Optional<User> depoOpt = userService.findByUsername("depo");
        Optional<User> cashierOpt = userService.findByUsername("cashier");

        adminOpt.ifPresent(d -> outcome.put("adminDefaults", createUserDefaults(d.getRole(), d)));
        depoOpt.ifPresent(d -> outcome.put("depoDefaults", createUserDefaults(d.getRole(), d)));
        cashierOpt.ifPresent(s -> outcome.put("saticiDefaults", createUserDefaults(s.getRole(), s)));

        if (depoOpt.isEmpty() && cashierOpt.isEmpty()) {
            throw new IllegalStateException("No users could be created or found for default assignment.");
        }

        InitializeDefaultFieldPermissionsForExistingUsers(depo, depoRole);
        InitializeDefaultModulePermissionsForExistingUsers(satici, cashierRole);

        outcome.put("success", true);
        return outcome;
    }

    private Role createRole(String roleName) {
        if (roleName == null) return null;
        var existing = roleService.checkIfExists(new SingleStringRequestDTo(roleName));
        if (existing.isPresent()) {
            log.info("Role '{}' already exists; skipping creation", roleName);
            return existing.get();
        }
        return RoleDto.toEntity(roleService.create(new RoleCreateDto(null, roleName, List.of())));
    }

    private void InitializeDefaultFieldPermissionsForExistingUsers(User user, Role role) {
        if (user == null || role == null) return;
        if (role.getName() == null) return;

        String moduleName = "PRODUCT_DEFINITION_CARD";
        List<String> hiddenFields = List.of("foreignName",
                "mainGroup",
                "subGroup",
                "group",
                "stockType",
                "canBelowZero",
                "weightProduct",
                "serialNumberTracking",
                "trackingPartialNumber",
                "trackingByColor",
                "availableForOrder",
                "availableForSale",
                "availableForPurchase",
                "availableForReturn",
                "manufacturer",
                "typeName"
        );

        List<FieldPermissionDto> dtos = new ArrayList<>();

        for (String fieldName : hiddenFields) {
            FieldPermissionDto fieldPermissionDto = new FieldPermissionDto(
                    moduleName,
                    fieldName,
                    false,
                    false,
                    role.getId()
            );
            dtos.add(fieldPermissionDto);
        }
        var res = fieldPermissionService.createOrUpdatePermissions(dtos);
        if (res == null) {
            log.warn("Failed to create field permission in module: {} for role: {}", moduleName, role.getName());
            throw new IllegalStateException("Failed to create field permission in module: " + moduleName);
        }

    }

    private void InitializeDefaultModulePermissionsForExistingUsers(User user, Role role) {
        if (user == null || role == null) return;
        if (role.getName() == null) return;

        var typeList = Set.of(
                ModuleType.DEFINITION_CARD.name(),
                ModuleType.DOCUMENT.name(),
                ModuleType.LEDGER.name(),
                ModuleType.OPERATION.name(),
                ModuleType.REPORT.name()
        );
        List<Module> restrictedModules = moduleRepository.findAllByTypeIsIn(typeList);

        restrictedModules.remove(moduleRepository.findByName("SALE_OFFER"));
        restrictedModules.remove(moduleRepository.findByName("SALE_INVOICE"));
        restrictedModules.remove(moduleRepository.findByName("SALE_RETURN_INVOICE"));
        restrictedModules.remove(moduleRepository.findByName("CASH_PAYMENT"));


        List<Privilege> privilegeList = new ArrayList<>();
        for (Module module : restrictedModules) {
            Privilege p = new Privilege();
            p.setRole(role);
            p.setModule(module);
            p.setViewRecordScope(RecordScope.NONE);
            p.setViewTimeScope(TimeScope.ANY);
            p.setCreateRecordScope(RecordScope.NONE);
            p.setCreateTimeScope(TimeScope.ANY);
            p.setUpdateRecordScope(RecordScope.NONE);
            p.setUpdateTimeScope(TimeScope.ANY);
            p.setDeleteRecordScope(RecordScope.NONE);
            p.setDeleteTimeScope(TimeScope.ANY);
            privilegeList.add(p);
        }
        privilegeRepository.saveAll(privilegeList);
    }

    public void seedUserDefaults(){

        Optional<User> adminOpt = userService.findByUsername("admin");

        if(adminOpt.isPresent()){
            User user = adminOpt.get();

            var randomWarehouse = warehouseRepository.findAll().stream()
                    .findFirst()
                    .orElse(null);

            var randomCustomer = customerRepository.findAll().stream()
                    .findFirst()
                    .orElse(null);


            user.setWarehouse(ref(Warehouse.class, randomWarehouse != null ? randomWarehouse.getId() : null));
            user.setCustomer(ref(Customer.class, randomCustomer != null ? randomCustomer.getId() : null));

            userRepository.save(user);
        }
    }
    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }
}

