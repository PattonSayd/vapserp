package vasp.backend.controller.security;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.FieldPermissionDto;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.security.FieldPermissionService;

import java.util.List;

@RestController
@RequestMapping("/api/admin/fieldpermission")
@RequiredArgsConstructor
public class FieldPermissionController {

    private final FieldPermissionService fieldPermissionService;

    @GetMapping
    public ResponseWrapper<List<FieldPermissionDto>> list() {
        return ResponseWrapper.success(fieldPermissionService.getAll(), "Fields fetched");
    }

    @PostMapping
    public ResponseWrapper<List<FieldPermissionDto>> add(@Valid @RequestBody List<FieldPermissionDto> dtos) {
        return ResponseWrapper.success(fieldPermissionService.createOrUpdatePermissions(dtos), "Fields fetched");
    }

}
