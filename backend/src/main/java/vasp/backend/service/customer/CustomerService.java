package vasp.backend.service.customer;

import com.github.fge.jsonpatch.JsonPatch;
import jakarta.persistence.EntityManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.JsonPatchRequest;
import vasp.backend.dto.customer.AdditionalDetailCreateDto;
import vasp.backend.dto.customer.AdditionalDetailDto;
import vasp.backend.dto.customer.address.AddressCreateDto;
import vasp.backend.dto.customer.address.AddressDto;
import vasp.backend.dto.customer.customer.CustomerCreateDto;
import vasp.backend.dto.customer.customer.CustomerDto;
import vasp.backend.dto.customer.customer.CustomerListDto;
import vasp.backend.dto.customer.storeBranch.StoreBranchCreateDto;
import vasp.backend.dto.customer.storeBranch.StoreBranchDto;
import vasp.backend.entities.Currency;
import vasp.backend.entities.area.Area;
import vasp.backend.entities.customer.*;
import vasp.backend.entities.employee.Employee;
import vasp.backend.entities.price.PriceType;
import vasp.backend.entities.tax.Tax;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.customer.CustomerRepository;
import vasp.backend.service.security.BaseService;
import vasp.backend.service.security.PrivilegeService;
import vasp.backend.service.security.UserService;
import vasp.backend.util.JsonNullableUtils;
import vasp.backend.validator.Validator;
import vasp.backend.validator.customer.CustomerUpdateDto;

import java.util.*;
import java.util.function.Supplier;


/**
 * The type Customer service.
 */
@Service
public class CustomerService extends BaseService<Customer, CustomerRepository> {

    private static final String businessOperation = ModuleItemEnum.CUSTOMER_DEFINITION_CARD.name();
    private final EntityManager entityManager;
    private final AddressService addressService;
    private final Validator<CustomerCreateDto> customerValidator;

    public CustomerService(CustomerRepository repository,
                           PrivilegeService privilegeService,
                           UserService userService,
                           EntityManager entityManager,
                           AddressService addressService,
                           Validator<CustomerCreateDto> customerValidator
    ) {
        super(repository, privilegeService, userService);
        this.entityManager = entityManager;
        this.addressService = addressService;
        this.customerValidator = customerValidator;
    }

    @Transactional(readOnly = true)
    public Page<CustomerListDto> getAll(Specification<Customer> searchSpecification, Pageable pageable) {
        return findAllSecuredPage(searchSpecification, pageable).map(CustomerListDto::fromEntity);
    }

    /**
     * 🔍 Retrieves a {@link CustomerDto} by its unique identifier in a secured, read-only context.
     *
     * <p>
     * This method fetches the {@link Customer} entity by its ID using {@code findByIdSecured()},
     * applies row-level or privilege-based access checks, and then maps the result
     * to a {@link CustomerDto} if found.
     * </p>
     *
     * @param id the unique identifier of the customer to retrieve
     * @return an {@link Optional} containing the corresponding {@link CustomerDto}
     *         if the customer exists and is accessible; otherwise, an empty {@link Optional}
     *
     * @see CustomerDto
     */
    @Transactional(readOnly = true)
    public Optional<CustomerDto> findDtoById(UUID id) {
        return findByIdSecured(id, null).map(CustomerDto::fromEntity);
    }

    public boolean existsByCode(String code) {
        return repository.existsByCode(code);
    }

    @Transactional
    public boolean delete(UUID id) {
        return deleteWithPrivilege(businessOperation, id);
    }

    @Transactional
    public CustomerDto save(CustomerCreateDto customerCreateDto) {
        ///Validate
        customerValidator.validate(customerCreateDto);
        // DTO-> Entity
        Customer customer = CustomerCreateDto.toEntity(customerCreateDto);
        //Currency && Tax
        customer.setCurrency(safeRef(Currency.class, customerCreateDto::currencyId));
        customer.setOmvTaxType(safeRef(Tax.class, customerCreateDto::omvTaxTypeId));
        //branches
        if (customerCreateDto.branches() != null && !customerCreateDto.branches().isEmpty()) {
            createCustomerBranches(customerCreateDto.chainOfStores(), customerCreateDto.branches(), customer, customer);
        }
        //referenced fields
        customer.setRepresentative(safeRef(Employee.class, customerCreateDto::representativeId));
        customer.setMainGroup(safeRef(CustomerMainGroup.class, customerCreateDto::mainGroupId));
        customer.setSubGroup(safeRef(CustomerSubGroup.class, customerCreateDto::subGroupId));
        customer.setRegion(safeRef(Area.class, customerCreateDto::regionId));
        customer.setPriceType(safeRef(PriceType.class, customerCreateDto::priceTypeId));

        // Addresses
        if (customerCreateDto.addresses() != null && !customerCreateDto.addresses().isEmpty()) {
            createCustomerAddresses(customerCreateDto, customer);
        }
        // AdditionalDetails
        if (customerCreateDto.additionalDetails() != null && !customerCreateDto.additionalDetails().isEmpty()) {
            createCustomerAdditionalDetails(customerCreateDto, customer);
        }

        var saved = saveWithCreatePrivilege(businessOperation, customer);
        return CustomerDto.fromEntity(saved);
    }

    /**
     * 🧩 Creates and attaches additional details for a customer during creation.
     * This method converts each AdditionalDetailCreateDto inside the CustomerCreateDto
     * into a persisted entity (AdditionalDetail), linking it to both the Customer and
     * its optional StoreBranch reference.
     */
    private void createCustomerAdditionalDetails(CustomerCreateDto customerCreateDto, Customer customer) {
        // 🗂️ Initialize a new list to hold AdditionalDetail entities
        List<AdditionalDetail> additionalDetails = new ArrayList<>();
        // 🔁 Iterate through all additional details provided in the DTO
        for (var detail : customerCreateDto.additionalDetails()) {
            // 🏷️ Safely get a reference to the StoreBranch (if exists)
            var storeBranch = safeRef(StoreBranch.class, detail::storeBranchId);
            // 🧱 Convert the DTO → Entity and associate it with the Customer and StoreBranch
            additionalDetails.add(AdditionalDetailCreateDto.toEntity(detail, customer, storeBranch));
        }
        // 🔗 Attach the built list of details to the Customer entity
        customer.setAdditionalDetails(additionalDetails);
    }

    /**
     * 🏠 Builds and assigns a list of Address entities to the given Customer.
     * This method iterates through all address DTOs provided during customer creation,
     * converts them into Address entities, assigns sequential address numbers, and links
     * each one to its respective country, city, district, and store branch.
     *
     * @param customerCreateDto  the DTO containing address data for the customer
     * @param customer           the customer entity to which the addresses belong
     */
    private void createCustomerAddresses(CustomerCreateDto customerCreateDto, Customer customer) {
        // 🗂️ Prepare a container for Address entities
        List<Address> addresses = new ArrayList<>();
        // 🔢 Fetch the next available address number for this customer
        Integer nextNumber = addressService.getNextAddressNoByCustomerId(customer.getId());
        // 🔁 Loop through all address DTOs provided in the request
        for (var addr : customerCreateDto.addresses()) {
            // 🌍 Resolve area references safely (country, city, district)
            var country = safeRef(Area.class, addr::countryId);
            var city = safeRef(Area.class, addr::cityId);
            var district = safeRef(Area.class, addr::districtId);

            // 🏢 Resolve store branch reference (if present)
            var storeBranch = safeRef(StoreBranch.class, addr::storeBranchId);

            // 🧱 Convert DTO → Entity, linking to customer and resolved areas
            addresses.add(AddressCreateDto.toEntity(
                    addr,
                    country,
                    city,
                    district,
                    customer,
                    storeBranch,
                    nextNumber
            ));
            // ➕ Increment address number for the next address
            nextNumber++;
        }
        // 🔗 Attach the built list of addresses to the Customer entity
        customer.setAddresses(addresses);
    }

    private void createCustomerBranches(boolean customerCreateDto, List<StoreBranchCreateDto> customerCreateDto1, Customer customer, Customer customer1) {
        if (customerCreateDto && customerCreateDto1 != null) {
            List<StoreBranch> branches = new ArrayList<>();
            for (StoreBranchCreateDto branchDto : customerCreateDto1) {
                StoreBranch branch = StoreBranchCreateDto.toEntity(branchDto);
                branch.setRepresentative(branchDto.representativeId() != null ? safeRef(Employee.class, branchDto::representativeId) : null);
                branch.setCustomer(customer); // Set the back-reference
                branches.add(branch);
            }
            customer1.setBranches(branches);
        } else {
            customer1.setBranches(Collections.emptyList());
        }
    }
    /**
     * 🧩 Applies a JSON Patch to a Customer entity and updates it in the database.
     * This method:
     * 1️⃣ Loads the existing customer from the database.
     * 2️⃣ Applies a JSON Patch to its DTO representation.
     * 3️⃣ Validates and maps the patched DTO back to an entity.
     * 4️⃣ Updates all linked references (currency, tax type, groups, etc.).
     * 5️⃣ Updates or adds nested collections like branches, addresses, and additional details.
     * 6️⃣ Saves and returns the updated customer as a DTO.
     *
     * @param id     the unique ID of the customer to update
     * @param patch  the JSON Patch operations to apply
     * @return       the updated Customer DTO
     */

    @Transactional
    public CustomerDto updateWithCustomPatch(UUID id, CustomerUpdateDto customerUpdateDto) {
        // 🔍 1️⃣ Find existing customer or throw if not found
        Customer customer = repository.findById(id)
                .orElseThrow(() -> new NotFoundException("Customer not found: " + id));
        // ✏️ 2️⃣ Update simple fields
        JsonNullableUtils.changeIfPresent(customerUpdateDto.name(), customer::setName);
        // 🏠 3️⃣ Handle address patch requests
        List<JsonPatchRequest<AddressDto>> addressPatches = customerUpdateDto.addresses().orElse(List.of());

        mapAddresses(addressPatches,customer);
        // 💾 4️⃣ Save and return
        repository.save(customer);
        return CustomerDto.fromEntity(customer);
    }

    private void mapAddresses(List<JsonPatchRequest<AddressDto>> addressPatches,Customer customer){
        for (var patch : addressPatches) {
            var dto = patch.getValue();
            var operation = patch.getOperation();

            if (operation == JsonPatchRequest.Operation.REMOVE) {
                // 🗑️ Remove address by ID (safe)
                if (dto.id() != null) {
                    customer.getAddresses().removeIf(existing ->
                            existing.getId() != null && existing.getId().equals(dto.id())
                    );
                }
            } else {
                // ➕ Add or update
                var entity = AddressDto.toEntity(dto, null, null, null, customer, null, 0);
                customer.getAddresses().add(entity);
            }
        }
    }

    /**
     * 📋 Updates or adds customer additional details.
     * This method rebuilds the customer's list of {@link AdditionalDetail} entities
     * based on the patched DTO data. Each detail is linked to the corresponding
     * {@link StoreBranch} and associated with the provided {@link Customer}.
     *
     * @param entity          the target Customer entity being updated
     * @param patchedCustomer the patched Customer DTO containing updated details
     * @param customer        the existing Customer entity (used for linking)
     */
    private void updateOrAddCustomerAdditionalDetails(Customer entity, CustomerDto patchedCustomer, Customer customer) {
        // 🔁 Rebuild the list of AdditionalDetail entities from the patched DTO
        entity.setAdditionalDetails(
                patchedCustomer.additionalDetails().stream()
                        .map(detail -> {
                            // 🏷️ Safely reference the related StoreBranch (if provided)
                            var storeBranch = safeRef(StoreBranch.class, () -> detail.storeBranch().id());
                            // 🧱 Convert DTO → Entity, linking with the existing customer and store branch
                            return AdditionalDetailDto.toEntity(detail, customer, storeBranch);
                        })
                        .toList() // 🗂️ Collect the mapped entities into a list
        );
    }


    /**
     * 🏠 Updates or adds customer address records.
     * This method rebuilds the list of {@link Address} entities for a given customer
     * using the patched DTO data. Each address is assigned a sequential address number
     * and linked to its respective {@link Area} (country, city, district) and
     * {@link StoreBranch}.
     *
     * @param patchedCustomer the patched Customer DTO containing updated address data
     * @param customer        the existing Customer entity (used for references)
     * @param entity          the target Customer entity being updated
     */
    private void updateOrAddAddresses(CustomerDto patchedCustomer, Customer customer, Customer entity) {
        // 🗂️ 1️⃣ Prepare a container for Address entities
        List<Address> addresses = new ArrayList<>();
        // 🔢 2️⃣ Get the next available address number for the customer
        Integer nextNumber = addressService.getNextAddressNoByCustomerId(customer.getId());
        // 🔁 3️⃣ Iterate through all patched addresses from the DTO
        for (var addr : patchedCustomer.addresses()) {
            // 🌍 4️⃣ Safely resolve area references
            Area country = safeRef(Area.class, () -> addr.country().id());
            Area city = safeRef(Area.class, () -> addr.city().id());
            Area district = safeRef(Area.class, () -> addr.district().id());
            // 🏢 5️⃣ Resolve store branch reference (if provided)
            StoreBranch storeBranch = safeRef(StoreBranch.class, () -> addr.storeBranch().id());

            // 🧱 6️⃣ Convert AddressDto → Address entity and link references
            addresses.add(AddressDto.toEntity(
                    addr,
                    country,
                    city,
                    district,
                    customer,
                    storeBranch,
                    nextNumber
            ));
            // ➕ 7️⃣ Increment the address number for the next address
            nextNumber++;
        }
        // 🔗 8️⃣ Attach the rebuilt list to the customer entity
        entity.setAddresses(addresses);
    }


    /**
     * 🏢 Updates or adds customer branch records.
     * This method rebuilds the list of {@link StoreBranch} entities associated
     * with the given customer. Each branch is re-linked to its representative (if any)
     * and back-referenced to the main {@link Customer} entity.
     *
     * If the patch does not include branch data, the customer's branches are cleared.
     *
     * @param isPatched        whether the incoming patch includes branch data
     * @param patchedCustomer  the list of patched branch DTOs from the customer
     * @param customer         the existing Customer entity (used for linking)
     * @param entity           the target Customer entity being updated
     */
    private void updateOrAddCustomerBranches(boolean isPatched, List<StoreBranchDto> patchedCustomer, Customer customer, Customer entity) {
        // 🧩 1️⃣ Proceed only if the patch contains branch data
        if (isPatched && patchedCustomer != null) {
            // 🗂️ 2️⃣ Initialize a list to collect updated branch entities
            List<StoreBranch> branches = new ArrayList<>();
            // 🔁 3️⃣ Iterate through each StoreBranchDto from the patched data
            for (StoreBranchDto branchDto : patchedCustomer) {
                // 🏗️ 4️⃣ Build a new StoreBranch entity
                StoreBranch branch = new StoreBranch();
                branch.setId(branchDto.id());
                branch.setCode(branchDto.code());
                branch.setName(branchDto.name());
                branch.setTin(branchDto.tin());
                // 👤 5️⃣ Resolve and assign representative (if provided)
                branch.setRepresentative(
                        branchDto.representative() != null
                                ? safeRef(Employee.class, () -> branchDto.representative().id())
                                : null
                );
                // 🔗 6️⃣ Set back-reference to the parent Customer
                branch.setCustomer(customer);

                // ➕ 7️⃣ Add the built branch to the collection
                branches.add(branch);
            }
            // 📦 8️⃣ Attach the final list of branches to the Customer entity
            entity.setBranches(branches);

        } else {
            // 🧹 9️⃣ If no patch data, clear branches
            entity.setBranches(Collections.emptyList());
        }
    }

    public <E> E safeRef(Class<E> type, Supplier<UUID> idSupplier) {
        if (idSupplier == null) return null;
        try {
            UUID id = idSupplier.get();
            return id != null ? entityManager.getReference(type, id) : null;
        } catch (Exception e) {
            return null;
        }
    }

    @Override
    protected String businessOperation() {
        return businessOperation;
    }

    public boolean existsById(UUID uuid) {
        return repository.existsById(uuid);
    }
}
