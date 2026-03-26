package vasp.backend.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.ModuleDto;
import vasp.backend.service.security.ModuleService;

import java.util.List;

@RestController
@RequiredArgsConstructor
public class ModuleController {

    private final ModuleService moduleService;

    @GetMapping("/api/modules")
    public ResponseWrapper<List<ModuleDto>> list() {
        List<ModuleDto> modules = moduleService.getModuleTree(false, false);
        return ResponseWrapper.success(modules, "Modules fetched");
    }

    @GetMapping("/api/admin/modules/all")
    public ResponseWrapper<List<ModuleDto>> all() {
        List<ModuleDto> modules = moduleService.getModuleTree(true, false);
        return ResponseWrapper.success(modules, "Modules fetched");
    }

    @GetMapping("/api/admin/modules/list-all-with-fields")
    public ResponseWrapper<List<ModuleDto>> listWithFields() {
        List<ModuleDto> modules = moduleService.getModuleTree(true, true);
        return ResponseWrapper.success(modules, "Modules fetched with fields");
    }
}
