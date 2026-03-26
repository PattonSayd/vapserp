package vasp.backend.controller.security.user;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.security.userGroup.UserGroupDto;
import vasp.backend.entities.security.user.UserGroup;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.SearchSpecification;
import vasp.backend.service.security.UserGroupService;
import vasp.backend.service.security.UserService;
import vasp.backend.validator.admin.user.UserValidator;

import java.util.UUID;

@RestController
@RequestMapping("/api/admin/user/group")
public class UserGroupController {

    private final UserGroupService userGroupService;
    private final SearchSpecification<UserGroup> filtersSpecification;
    private final UserValidator userValidator;

    public UserGroupController(UserService userService, UserGroupService userGroupService, SearchSpecification<UserGroup> filtersSpecification, UserValidator userValidator) {
        this.userGroupService = userGroupService;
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
    @BusinessOperation(ModuleItemEnum.USER_GROUP_DEFINITION_CARD)
    public ResponseWrapper<Slice<UserGroupDto>> getAll(@Valid @RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Filtering data
        var spec = filtersSpecification.getSearchSpecification(
                request.getSearchRequestDto(),
                request.getGlobalOperator()
        );
        //Paginate data
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(userGroupService.getAll(spec, pageable));
    }

    /**
     * Create a new User
     *
     * @param dto UserCreateDto object containing user creation details
     *
     * @return ResponseWrapper containing the created UserListDto
     */
    @PostMapping
    @BusinessOperation(ModuleItemEnum.USER_GROUP_DEFINITION_CARD)
    public ResponseWrapper<UserGroupDto> create(@Valid @RequestBody SingleStringRequestDTo dto) {
        /// Response
        return ResponseWrapper.success(userGroupService.save(dto));
    }

    @DeleteMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.USER_GROUP_DEFINITION_CARD)
    public ResponseWrapper<Boolean> delete(@PathVariable UUID id) {
        return ResponseWrapper.success(userGroupService.delete(id));
    }
}
