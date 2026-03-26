package vasp.backend.enums;

import com.fasterxml.jackson.annotation.JsonFormat;

@JsonFormat(shape = JsonFormat.Shape.NUMBER)
public enum TaxTypeEnum {
    //Normal ƏDV
    VAT,
    //Aksiz vergisi
    EXCISE,
    // Ödəmə mənbəyindən tutulma vergisi (OMV)
    WITHHOLDING_TAX,
}
