package vasp.backend.entities;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.enums.CostingMethodEnum;

import java.math.BigDecimal;

/**
 * Application settings entity for tenant-specific configuration.
 * Each tenant has its own settings stored in their schema.
 */
@Entity
@Table(name = "app_settings")
@Getter
@Setter
public class AppSettings extends BaseEntity {

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "default_currency_id")
    private Currency defaultCurrency;

    @Column(name = "decimal_places", nullable = false)
    private Integer decimalPlaces = 2;

    @Column(nullable = false)
    private BigDecimal tax;

    @Column(name = "costing_method", nullable = false)
    private CostingMethodEnum costingMethod;

    @Column(name = "date_format", nullable = false)
    private String dateFormat;

    @Column(name = "industry", nullable = false)
    private String industry;

    private String country;
    private String city;
    private String region;
    private String address;
    private String brandColor;
}
