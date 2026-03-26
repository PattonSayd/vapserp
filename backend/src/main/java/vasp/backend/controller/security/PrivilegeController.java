package vasp.backend.controller.security;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.security.PrivilegeDto;
import vasp.backend.entities.security.PrivilegeType;
import vasp.backend.service.security.PrivilegeService;

import java.util.List;
import java.util.UUID;
import java.util.Arrays;

@RestController
@RequestMapping("/api/privileges")
@RequiredArgsConstructor
public class PrivilegeController {

    private final PrivilegeService privilegeService;


    @GetMapping
    public ResponseWrapper<List<PrivilegeDto>> list() {
        return ResponseWrapper.success(privilegeService.findAll(), "Privileges fetched");
    }


    @GetMapping("/types")
    public ResponseWrapper<List<PrivilegeType>> types() {
        return ResponseWrapper.success(Arrays.asList(PrivilegeType.values()), "Privilege types fetched");
    }

    /*@GetMapping("/business-operations")
    public ResponseWrapper<List<String>> businessOperations() {
        List<String> ops = Arrays.stream(ModuleItemEnum.values())
                .flatMap(m -> Arrays.stream(m.getDocuments()).map(Enum::name))
                .collect(Collectors.toList());
        return ResponseWrapper.success(ops, "Business operations fetched");
    }

    @GetMapping("/module-operations")
    public ResponseWrapper<List<String>> moduleOperations() {
        List<String> ops = Arrays.stream(ModuleCatalog.ModuleEnum.values())
                .flatMap(m -> Arrays.stream(m.getDocuments()).map(Enum::name))
                .collect(Collectors.toList());
        return ResponseWrapper.success(ops, "Module operations fetched");
    }*/

    @DeleteMapping("/{id}")
    public ResponseWrapper<String> delete(@PathVariable UUID id) {
        boolean deleted = privilegeService.deleteById(id);
        return deleted
                ? ResponseWrapper.success("Privilege deleted")
                : ResponseWrapper.error("Privilege not found");
    }

}
