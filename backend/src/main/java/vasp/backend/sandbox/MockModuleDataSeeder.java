package vasp.backend.sandbox;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.entities.module.Module;
import vasp.backend.enums.*;
import vasp.backend.repositories.ModuleRepository;

import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
@Transactional
public class MockModuleDataSeeder {
    private final ModuleRepository moduleRepository;

    /**
     * Seeds the database with default modules and module items if they do not already exist.
     *
     * @return A map containing the outcome of the operation.
     */
    public Map<String, Object> seedDefaultModules() {

        Map<String, Object> outcome = new HashMap<>();
        var existing = moduleRepository.findAll();
        var existingNames = existing.stream().map(Module::getName).collect(Collectors.toSet());
        AtomicInteger order = new AtomicInteger(1);

        // Add top-level modules
        for (ModuleEnum moduleEnum : ModuleEnum.values()) {
            if (!existingNames.contains(moduleEnum.name())) {
                Module module = new Module();
                module.setParent(null);
                module.setOrderNumber(order.getAndIncrement());
                module.setName(moduleEnum.name());
                module.setDisplayName(moduleEnum.getDisplayName());
                module.setUrl("/" + moduleEnum.name().toLowerCase());
                module.setIcon(moduleEnum.name());
                module.setType(moduleEnum.getModuleType().name());
                module = moduleRepository.save(module);
                existing.add(module);
                existingNames.add(moduleEnum.name());
            }
        }

        // add items to modules
        for (ModuleItemEnum itemEnum : ModuleItemEnum.values()) {
            for (IModule parentModuleEnum : itemEnum.getParent()) {
                // parentModuleEnum = ModuleEnum
                Module parentModule = existing.stream()
                        .filter(m -> m.getName().equals(parentModuleEnum.toString()))
                        .findFirst()
                        .orElseThrow();


                ModuleGroupEnum groupEnum = switch (itemEnum.getModuleType()) {
                    case DEFINITION_CARD -> ModuleGroupEnum.DEFINITION_CARDS;
                    case DOCUMENT -> ModuleGroupEnum.DOCUMENTS;
                    case LEDGER -> ModuleGroupEnum.LEDGERS;
                    case REPORT -> ModuleGroupEnum.REPORTS;
                    case SETTINGS -> ModuleGroupEnum.SETTINGS;
                    case OPERATION -> ModuleGroupEnum.OPERATIONS;
                    default -> null;
                };

                Module groupModule = null;
                if (groupEnum != null) {
                    // search for existing group or create new one
                    groupModule = existing.stream()
                            .filter(m -> m.getName().equals(groupEnum.name()) && m.getParent() != null && m.getParent().getId().equals(parentModule.getId()))
                            .findFirst()
                            .orElseGet(() -> {
                                Module m = new Module();
                                m.setParent(parentModule);
                                m.setOrderNumber(order.getAndIncrement());
                                m.setName(groupEnum.name());
                                m.setDisplayName(groupEnum.getDisplayName());
                                m.setUrl(parentModule.getUrl() + "/" + groupEnum.name().toLowerCase());
                                m.setIcon(groupEnum.name());
                                m.setType(ModuleType.GROUP.name());
                                Module saved = moduleRepository.save(m);
                                existing.add(saved);
                                existingNames.add(saved.getName());
                                return saved;
                            });
                }

                // now add the item if not exists
                if (!existingNames.contains(itemEnum.name())) {
                    Module itemModule = new Module();
                    itemModule.setParent(groupModule != null ? groupModule : parentModule);
                    itemModule.setOrderNumber(order.getAndIncrement());
                    itemModule.setName(itemEnum.name());
                    itemModule.setDisplayName(itemEnum.getDisplayName());

                    String baseUrl = parentModule.getUrl();
                    if (groupModule != null) baseUrl += "/" + groupModule.getName().toLowerCase();
                    itemModule.setUrl(baseUrl + "/" + itemEnum.name().toLowerCase());

                    itemModule.setIcon(itemEnum.name());
                    itemModule.setType(itemEnum.getModuleType().name());
                    moduleRepository.save(itemModule);
                }
            }
        }

        outcome.put("success", true);
        return outcome;
    }
}
