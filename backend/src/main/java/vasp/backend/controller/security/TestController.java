package vasp.backend.controller.security;

import io.swagger.v3.oas.annotations.media.Schema;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;
import vasp.backend.common.ResponseWrapper;
import vasp.backend.config.TenantContext;
import vasp.backend.dto.movement.saleWaybill.SaleWaybillDetailsCreateDto;
import vasp.backend.validator.movement.BaseValidator;

import java.math.BigDecimal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/test")
public class TestController {

    private final BaseValidator<?, SaleWaybillDetailsCreateDto> validator;

    public TestController(BaseValidator<?, SaleWaybillDetailsCreateDto> validator) {
        this.validator = validator;
    }

    @GetMapping("/tenant-info")
    public ResponseWrapper<Map<String, String>> getTenantInfo() {
        Map<String, String> info = new HashMap<>();
        info.put("currentTenant", TenantContext.getCurrentTenant());
        info.put("status", "Multi-tenant configuration is working");

        return ResponseWrapper.success(info);
    }

    @GetMapping("/health")
    public ResponseWrapper<String> health() {
        return ResponseWrapper.success("Application is running");
    }

    @GetMapping("/check-role")
    public String checkRole(Authentication authentication) {
        return "Authorities: " + authentication.getAuthorities();
    }

    @Schema(
            description = "Details of the sale waybill",
            example = """
                    {
                      "details": [
                        {
                          "lineNumber": 1,
                          "productId": "11111111-1111-1111-1111-111111111111",
                          "quantity": 11,
                          "unitPrice": 10,
                          "subTotal": 110,
                          "netAmount": 110,
                          "responsibilityCenterId": null,
                          "projectId": null,
                          "fromWarehouseId": "11111111-1111-1111-1111-111111111111",
                          "discountAmount": 0,
                          "promotionAmount": 0,
                          "giftAmount": 0,
                          "vatTypeId": null,
                          "vatAmount": 18.36,
                          "exciseTaxTypeId": null,
                          "exciseTaxAmount": 2,
                          "roadTaxAmount": 0,
                          "omvTaxTypeId": null,
                          "omvTaxAmount": 5,
                          "netWeight": null,
                          "priceTypeId": null,
                          "salesPersonId": null,
                          "lineDescription": null,
                          "batchId": null,
                          "serialNumbers": null,
                          "sizes": null,
                          "colors": null
                        }
                      ]
                    }
                    """
    )
    public record SaleWaybillTestRequest(
            List<SaleWaybillDetailsCreateDto> details
    ) {
    }

    @PostMapping("/tax-validation")
    public ResponseWrapper<?> validate(@RequestBody SaleWaybillTestRequest request) {
        validator.validateTaxTotals(
                request.details(),

                // extractors
                SaleWaybillDetailsCreateDto::quantity,
                SaleWaybillDetailsCreateDto::unitPrice,
                SaleWaybillDetailsCreateDto::discountAmount,
                SaleWaybillDetailsCreateDto::promotionAmount,
                SaleWaybillDetailsCreateDto::giftAmount,

                SaleWaybillDetailsCreateDto::vatTypeId,
                SaleWaybillDetailsCreateDto::vatAmount,

                SaleWaybillDetailsCreateDto::exciseTaxTypeId,
                SaleWaybillDetailsCreateDto::exciseTaxAmount,

                SaleWaybillDetailsCreateDto::productId,
                SaleWaybillDetailsCreateDto::roadTaxAmount,

                SaleWaybillDetailsCreateDto::subTotal,
                SaleWaybillDetailsCreateDto::netAmount,

                SaleWaybillDetailsCreateDto::omvTaxTypeId,
                SaleWaybillDetailsCreateDto::omvTaxAmount,

                // providers (TEST VALUES)
                vatId -> new BigDecimal("0.18"),
                exciseId -> new BigDecimal("0.02"),
                omvId -> new BigDecimal("0"),
                stockId -> new BigDecimal(String.valueOf(request.details().getFirst().roadTaxAmount().divide(request.details().getFirst().quantity())))
        );

        return ResponseWrapper.success(request, " All tax totals are valid.");
    }

}