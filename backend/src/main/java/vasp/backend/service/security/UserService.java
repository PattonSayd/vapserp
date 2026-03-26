package vasp.backend.service.security;

import io.micrometer.common.lang.Nullable;
import jakarta.persistence.EntityManager;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.openapitools.jackson.nullable.JsonNullable;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.security.user.UserCreateDto;
import vasp.backend.dto.security.user.UserDto;
import vasp.backend.dto.security.user.UserListDto;
import vasp.backend.dto.security.user.UserUpdateDto;
import vasp.backend.entities.*;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.security.Role;
import vasp.backend.entities.security.user.UserGroup;
import vasp.backend.entities.stock.Warehouse;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.security.UserRepository;
import vasp.backend.util.JsonNullableUtils;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.function.Consumer;

import static org.springframework.data.jpa.domain.Specification.where;

@Slf4j
@Service
@RequiredArgsConstructor
public class UserService {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final RoleService roleService;
    private final EntityManager entityManager;

    public Optional<User> findByUsername(String username) {
        return userRepository.findByUsername(username);
    }

    public List<User> findAllByRoleId(UUID roleId) {
        return userRepository.findAllByRoleId(roleId);
    }

    public User getById(UUID id) {
        return userRepository.findById(id).orElse(null);
    }
    /**
     * Creates a user if not exists. Returns the saved entity, or null if user already exists.
     */
    public User createIfNotExists(String username, String fullName, String rawPassword, Role role) {
        Optional<User> existing = findByUsername(username);
        if (existing.isPresent()) {
            log.info("User '{}' already exists; skipping creation", username);
            return null;
        }
        User user = new User();
        user.setUsername(username);
        user.setPassword(passwordEncoder.encode(rawPassword));
        user.setEmail(username + "@vaps.com");
        user.setFullName(fullName);
        user.setActive(true);
        user.setRole(role);
        return userRepository.save(user);
    }

    public UUID currentRoleId() {
        var auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null) return null;

        var  authority = auth.getAuthorities().stream()
                .filter(grantedAuthority ->
                        grantedAuthority.getAuthority().startsWith("ROLE_ID_"))
                .findFirst();

        if (authority.isEmpty()) return null;
        try {
            var roleIdStr = authority.get().getAuthority().replace("ROLE_ID_", "");
            return UUID.fromString(roleIdStr);
        } catch (IllegalArgumentException ex) {
            return null;
        }
    }

    public UUID currentUserId() {
        var auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null) return null;
        var username = auth.getName();
        return userRepository.findByUsername(username).map(User::getId).orElse(null);
    }

    public Slice<UserListDto> getAll(@Nullable Specification<User> extra, Pageable page){
        Specification<User> spec = where(extra);
        return userRepository.findAll(spec,page).map(UserListDto::fromEntity);
    }

    @Transactional(readOnly = true)
    public UserDto findById(UUID id){
        return userRepository.findById(id).map(UserDto::fromEntity).orElseThrow();
    }

    @Transactional
    public UserDto save(UserCreateDto dto) {
        //Dto-> Entity
        User usr = UserCreateDto.toEntity(dto);
        //Set table relations
        setRelations(dto, usr);
        //Hash password
        usr.setPassword(passwordEncoder.encode(dto.rawPassword()));
        //Set Full Name
        usr.setFullName(dto.fullName());
        //Save User
        userRepository.save(usr);
        //From Entity
        return UserDto.fromEntity(usr);
    }


    @Transactional
    public void update(UUID id,UserUpdateDto dto) {
        User user = userRepository.findById(id)
                .orElseThrow(() -> new NotFoundException("User not found: " + id));


        JsonNullableUtils.changeIfPresent(dto.docPrefix(), user::setDocPrefix);
        JsonNullableUtils.changeIfPresent(dto.fullName(), user::setFullName);
        JsonNullableUtils.changeIfPresent(dto.email(), user::setEmail);
        JsonNullableUtils.changeIfPresent(dto.isActive(), user::setActive);
        //Refs
        applyReferenceIfPresent(dto.defaultResponsibilityCenterId(),ResponsibilityCenter.class ,user::setResponsibilityCenter);
        applyReferenceIfPresent(dto.defaultWarehouseId(),Warehouse.class ,user::setWarehouse);
        applyReferenceIfPresent(dto.defaultCashAccountId(),CashAccount.class ,user::setCashAccount);
        applyReferenceIfPresent(dto.defaultBankId(), BankAccount.class ,user::setBankAccount);
        applyReferenceIfPresent(dto.defaultProjectId(),Project.class ,user::setProject);
        applyReferenceIfPresent(dto.defaultCustomerId(),Customer.class ,user::setCustomer);
        applyReferenceIfPresent(dto.defaultSupplierId(),Customer.class ,user::setSupplier);
        applyReferenceIfPresent(dto.userGroupId(),UserGroup.class ,user::setUserGroup);
        applyReferenceIfPresent(dto.roleId(),Role.class ,user::setRole);


        //Password
        JsonNullableUtils.changeIfPresent(dto.rawPassword(),
                rawPwd -> user.setPassword(passwordEncoder.encode(rawPwd)));
        //Save User
        userRepository.save(user);
    }

    private <V, E> void applyReferenceIfPresent(JsonNullable<V> idNullable, Class<E> type, Consumer<E> setter) {
        JsonNullableUtils.changeIfPresent(idNullable, id -> setter.accept(ref(type, (UUID) id)));
    }

    private void setRelations(UserCreateDto dto, User usr) {
        //Set Role
        usr.setRole(ref(Role.class, dto.roleId()));
        usr.setDocPrefix(dto.docPrefix());
        //Set Responsibility Center
        usr.setResponsibilityCenter(ref(ResponsibilityCenter.class, dto.defaultResponsibilityCenterId()));
        usr.setWarehouse(ref(Warehouse.class, dto.defaultWarehouseId()));
        usr.setCashAccount(ref(CashAccount.class, dto.defaultCashAccountId()));
        usr.setProject(ref(Project.class, dto.defaultProjectId()));
        usr.setCustomer(ref(Customer.class, dto.defaultCustomerId()));
        usr.setSupplier(ref(Customer.class, dto.defaultSupplierId()));
        usr.setUserGroup(ref(UserGroup.class,dto.userGroupId()));

    }

    private <E> E ref(Class<E> type, UUID id) {
        if (id == null) return null;
        return entityManager.getReference(type, id);
    }
}
