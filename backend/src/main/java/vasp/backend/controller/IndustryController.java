package vasp.backend.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.enums.IndustryEnum;

import java.util.Arrays;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/industries")
public class IndustryController {
    @GetMapping()
    public ResponseWrapper<List<Map<String, String>>> list() {

        var industries = IndustryEnum.values();
        var list = Arrays.stream(industries).map(industryEnum ->
                Map.of(
                        "name", industryEnum.name(),
                        "displayName", industryEnum.getDisplayName()
                )
        ).toList();

        return ResponseWrapper.success(list);
    }
}
