package vasp.backend.core.module;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import vasp.backend.dto.ModuleDto;
import vasp.backend.entities.module.Module;
import vasp.backend.enums.ModuleType;
import vasp.backend.repositories.ModuleRepository;
import vasp.backend.service.security.ModuleService;

import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class ModuleServiceTest {

    @Mock
    private ModuleRepository repository;

    @InjectMocks
    private ModuleService service;

    @Test
    void testFindAllOrderedByOrderNumberAsc() {
        // arrange
        List<Module> modules = new ArrayList<>();
        Module module1 = new Module();
        module1.setId(UUID.randomUUID());
        module1.setOrderNumber(1);
        module1.setName("Module 1");
        module1.setUrl("/");
        module1.setIcon("icon");
        module1.setType(ModuleType.DOCUMENT.name());
        modules.add(module1);
        Module module2 = new Module();
        module2.setId(UUID.randomUUID());
        module2.setOrderNumber(2);
        module2.setName("Module 2");
        module2.setUrl("/module2");
        module2.setIcon("icon2");
        module2.setType(ModuleType.MODULE.name());
        modules.add(module2);

        when(repository.findAllByOrderByOrderNumberAsc()).thenReturn(modules);
        // act
        List<Module> result = service.findAllOrderedByOrderNumberAsc();
        // assert
        assertEquals(2, result.size());
        assertEquals(module1, result.get(0));
        assertEquals(module2, result.get(1));
    }

/*    @Test
    void testBuildModuleTree() {
        UUID parentId = UUID.randomUUID();
        UUID childId = UUID.randomUUID();

        Module parent = new Module();
        parent.setId(parentId);
        parent.setOrderNumber(1);
        parent.setName("Parent");
        parent.setUrl("/");
        parent.setIcon("icon");
        parent.setType("MODULE");
        parent.setParent(null);

        Module child = new Module();
        child.setId(childId);
        child.setOrderNumber(1);
        child.setName("Child");
        child.setUrl("/child");
        child.setIcon("icon");
        child.setType("DOCUMENT");
        child.setParent(parent);

        List<Module> flatList = List.of(parent, child);
        List<ModuleDto> tree = service.buildModuleTree(flatList, true, false);

        assertEquals(1, tree.size());
        assertEquals(1, tree.getFirst().getSubmenus().size());
    }*/

    @Test
    void testConvertToDTO() {
        Module module = new Module();
        module.setId(UUID.randomUUID());
        module.setOrderNumber(1);
        module.setName("Module 1");
        module.setUrl("/");
        module.setIcon("icon");
        module.setType("DOCUMENT");


        var moduleDto = ModuleDto.fromEntity(module);

        assertNotNull(moduleDto);
        assertEquals(module.getId(), moduleDto.getId());
        assertEquals(module.getOrderNumber(), moduleDto.getOrderNumber());
        assertEquals(module.getName(), moduleDto.getName());
        assertEquals(module.getUrl(), moduleDto.getUrl());
        assertEquals(module.getIcon(), moduleDto.getIcon());
        assertEquals(module.getType(), moduleDto.getType().toString());
    }
}
