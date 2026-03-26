package vasp.backend.controller.security.role;

import jakarta.validation.Valid;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.RoleDto;
import vasp.backend.dto.common.PaginationAndFilter;
import vasp.backend.dto.security.role.RoleCreateDto;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.security.RoleService;

import java.util.UUID;

@RestController
@RequestMapping("/api/admin/role")
public class RoleController {

    private final RoleService roleService;

    public RoleController(RoleService roleService) {
        this.roleService = roleService;
    }

    @PostMapping("/list")
    @BusinessOperation(ModuleItemEnum.ROLE_DEFINITION_CARD)
    public ResponseWrapper<Slice<RoleDto>> getAll(@Valid @RequestBody PaginationAndFilter request) {
        if (request == null) request = new PaginationAndFilter();
        //Paginate data
        var defaultSort = Sort.by(Sort.Order.asc("name").ignoreCase());
        //Pageable defining
        Pageable pageable = request.toPageable(null, defaultSort);

        return ResponseWrapper.success(roleService.getAll(null, pageable));
    }

    @GetMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.ROLE_DEFINITION_CARD)
    public ResponseWrapper<RoleDto> getById(@PathVariable UUID id) {
        return ResponseWrapper.success(roleService.findById(id));
    }

    @GetMapping("/modules")
    @BusinessOperation(ModuleItemEnum.ROLE_DEFINITION_CARD)
    public ResponseWrapper<RoleDto> getModules() {
        return ResponseWrapper.success(roleService.getModules());
    }

    @PostMapping()
    @BusinessOperation(ModuleItemEnum.ROLE_DEFINITION_CARD)
    public ResponseWrapper<RoleDto> create(@Valid @RequestBody RoleCreateDto dto) {
        //Return result
        return ResponseWrapper.success(roleService.create(dto));
    }

}


