package vasp.backend.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class RapiController {

    @GetMapping("/doc")
    public String doc() {
        return "rapi.html";
    }

}
