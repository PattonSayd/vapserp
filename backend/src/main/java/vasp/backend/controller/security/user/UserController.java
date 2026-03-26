package vasp.backend.controller.security.user;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.security.user.UserCreateDto;
import vasp.backend.dto.security.user.UserDto;
import vasp.backend.dto.security.user.UserListDto;
import vasp.backend.dto.security.user.UserUpdateDto;
import vasp.backend.entities.User;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.security.UserService;
import vasp.backend.validator.admin.user.UserValidator;

import java.util.UUID;

@RestController
@RequestMapping("/api/admin/user")
public class UserController {

    private final UserService userService;
    private final SearchSpecification<User> filtersSpecification;
    private final UserValidator userValidator;

    public UserController(UserService userService, SearchSpecification<User> filtersSpecification, UserValidator userValidator) {
        this.userService = userService;
        this.filtersSpecification = filtersSpecification;
        this.userValidator = userValidator;
    }

    /**
     * Get All Users with Pagination and Filtering
     *
     * @param request PaginationAndFilter object containing pagination and filtering details
     *
     * @return ResponseWrapper containing a Slice of UserListDto
     */
    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.USER_DEFINITION_CARD)
    public ResponseWrapper<Slice<UserListDto>> getAll(@Valid @RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var defaultSort = Sort.by(Sort.Order.asc("username").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(userService.getAll(spec, pageable));
    }

    /**
     * Create a new User
     *
     * @param dto UserCreateDto object containing user creation details
     *
     * @return ResponseWrapper containing the created UserListDto
     */
    @PostMapping
    @BusinessOperation(ModuleItemEnum.USER_DEFINITION_CARD)
    public ResponseWrapper<UserDto> create(@Valid @RequestBody UserCreateDto dto) {
        /// Validate
        userValidator.validate(dto);
        /// Response
        return ResponseWrapper.success(userService.save(dto));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.USER_DEFINITION_CARD)
    public ResponseWrapper<UserDto> getById(@PathVariable UUID id) {
        return ResponseWrapper.success(userService.findById(id));
    }

    @PatchMapping("/{id}")
    public ResponseWrapper<String> update(@PathVariable UUID id, @RequestBody  UserUpdateDto dto) {
        //update user
        userService.update(id,dto);
        //fetch updated user
        return ResponseWrapper.success("User updated successfully");
    }
}
