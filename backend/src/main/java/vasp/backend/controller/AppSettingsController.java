package vasp.backend.controller;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import vasp.backend.annotations.BusinessOperation;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.dto.appsettings.AppSettingsCreateDto;
import vasp.backend.dto.appsettings.AppSettingsDto;
import vasp.backend.dto.appsettings.AppSettingsUpdateDto;
import vasp.backend.enums.ModuleItemEnum;
import vasp.backend.service.settingsService.AppSettingsService;

import java.util.UUID;

@RestController
@RequestMapping("/api/app-settings")
@RequiredArgsConstructor
public class AppSettingsController {

    private final AppSettingsService appSettingsService;

    @GetMapping
    @BusinessOperation(ModuleItemEnum.ORGANIZATION_PARAMETERS)
    public ResponseWrapper<AppSettingsDto> getSettings() {
        return appSettingsService.getSettings()
                .map(ResponseWrapper::success)
                .orElseGet(() -> ResponseWrapper.error("App settings not found. Please create settings first."));
    }

    @PostMapping
    @BusinessOperation(ModuleItemEnum.ORGANIZATION_PARAMETERS)
    public ResponseWrapper<AppSettingsDto> createSettings(@Valid @RequestBody AppSettingsCreateDto createDto) {
        try {
            AppSettingsDto created = appSettingsService.createSettings(createDto);
            return ResponseWrapper.success(created, "App settings created successfully");
        } catch (IllegalStateException e) {
            return ResponseWrapper.error(e.getMessage());
        }
    }


    @PatchMapping("/{id}")
    @BusinessOperation(ModuleItemEnum.ORGANIZATION_PARAMETERS)
    public ResponseWrapper<AppSettingsDto> updateSettings(
            @PathVariable UUID id,
            @Valid @RequestBody AppSettingsUpdateDto updateDto) {
        AppSettingsDto updated = appSettingsService.updateSettings(id, updateDto);
        return ResponseWrapper.success(updated, "App settings updated successfully");
    }
}
