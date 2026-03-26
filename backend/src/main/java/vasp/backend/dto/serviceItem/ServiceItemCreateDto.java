package vasp.backend.dto.serviceItem;

import org.hibernate.validator.constraints.Length;
import vasp.backend.annotations.text.NotEmptyOrNull;
import vasp.backend.entities.productService.ServiceItem;

import java.util.UUID;

public record ServiceItemCreateDto(@Length(max=50)
                                   @NotEmptyOrNull
                                   String code,
                                   @Length(max=100)
                                   String name,
                                   @Length(max=200)
                                   String foreignName,
                                   UUID mainGroupId,
                                   UUID subGroupId,
                                   @NotEmptyOrNull
                                   UUID unitId,
                                   UUID accountId,
                                   @Length(max = 100)
                                   String taxCode,
                                   UUID taxId
                                   ){


    public static ServiceItem toEntity(ServiceItemCreateDto dto) {
      ServiceItem serviceItem = new ServiceItem();
      serviceItem.setCode(dto.code);
      serviceItem.setName(dto.name);
      serviceItem.setTaxCode(dto.taxCode);
      serviceItem.setForeignName(dto.foreignName);
      return serviceItem;
    }
}
