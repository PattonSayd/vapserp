package vasp.backend.entities.stock;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import lombok.Getter;
import lombok.Setter;
import org.hibernate.annotations.DynamicUpdate;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.customer.Customer;
import vasp.backend.entities.stock.barcode.StockBarcode;
import vasp.backend.entities.stock.color.ColorGroup;
import vasp.backend.entities.stock.serialNumber.SerialNumber;
import vasp.backend.entities.stock.size.SizeGroup;
import vasp.backend.entities.tax.Tax;
import vasp.backend.enums.stock.ProductType;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;


@Entity
@Table(name = "stocks",
        indexes = {
                @Index(name = "idx_stock_code", columnList = "code"),
                @Index(name = "idx_stock_short_name", columnList = "shortName"),
                @Index(name = "idx_stock_name", columnList = "name"),
                @Index(name = "idx_stock_foreign_name", columnList = "foreignName"),
                @Index(name = "idx_stock_type", columnList = "type")
        })
@Getter
@Setter
@DynamicUpdate
public class Stock extends BaseEntity {


    @Column(nullable = false, length = 50, unique = true)
    private String code;

    @Column(nullable = false, length = 200)
    @NotBlank
    private String name;

    @Column(length = 50)
    private String shortName;

    @Column(length = 200)
    private String foreignName;

    @Column(nullable = false, name = "type")
    @Enumerated(EnumType.ORDINAL)
    private ProductType type = ProductType.INVOICE_PRODUCT;

    @ManyToOne(fetch = FetchType.LAZY, cascade = CascadeType.DETACH)
    @JoinColumn(name = "main_group_id")
    private StockMainGroup mainGroup;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "sub_group_id")
    private StockSubGroup subGroup;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "manufacturer_id")
    private Manufacturer manufacturer;

    @Column(nullable = false, columnDefinition = "BOOLEAN DEFAULT TRUE")
    private boolean canBelowZero;

    @Column(nullable = false, columnDefinition = "BOOLEAN DEFAULT FALSE")
    private boolean weightProduct;

    @Column(name = "tax_number")
    private UUID eTaxId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "tax_id")
    private Tax tax;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "excise_tax_id")
    private Tax exciseTax;
    
    @Column(name = "road_tax")
    private BigDecimal roadTax;

    @Column(nullable = false, columnDefinition = "BOOLEAN DEFAULT FALSE")
    private boolean serialNumberTracking;

    @Column(nullable = false, columnDefinition = "BOOLEAN DEFAULT FALSE")
    private boolean trackingPartialNumber;

    @Column(nullable = false, columnDefinition = "BOOLEAN DEFAULT FALSE")
    private boolean trackingByColor;

    @Column(nullable = false, columnDefinition = "BOOLEAN DEFAULT TRUE")
    private boolean availableForOrder;

    @Column(nullable = false, columnDefinition = "BOOLEAN DEFAULT TRUE")
    private boolean availableForSale;

    @Column(nullable = false, columnDefinition = "BOOLEAN DEFAULT TRUE")
    private boolean availableForPurchase;

    @Column(nullable = false, columnDefinition = "BOOLEAN DEFAULT TRUE")
    private boolean availableForReturn;

    @Column(nullable = false, name = "tracking_by_size", columnDefinition = "BOOLEAN DEFAULT FALSE")
    private boolean trackingBySize;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "color_group_id")
    private ColorGroup colorGroup;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "size_group_id")
    private SizeGroup sizeGroup;

    @OneToMany(mappedBy = "stock", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<StockUnit> units = new ArrayList<>();

    @OneToMany(mappedBy = "stock", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<StockBarcode> barcodes = new ArrayList<>();

    @OneToMany(mappedBy = "stock", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<StockWarehouse> warehouses = new ArrayList<>();

    @OneToMany(mappedBy = "stock", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<StockPrice> prices = new ArrayList<>();

    @OneToMany(mappedBy = "stock", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<StockImage> images = new ArrayList<>();

    @OneToMany(mappedBy = "stock", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.LAZY)
    private List<SerialNumber> serialNumbers = new ArrayList<>();


    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "category_id")
    private StockCategory category;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "brand_id")
    private StockBrand brand;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "supplier_id")
    private Customer supplier;

    @Column(name = "use_expired_date", nullable = false, columnDefinition = "BOOLEAN DEFAULT FALSE")
    private boolean useExpiredDate;

    @Column(name = "margin")
    private BigDecimal margin;

    @Column(name = "min_level")
    private Long minLevel;

    @Column(name = "max_level")
    private Long maxLevel;

    @Column(nullable = false, name = "tracking_by_warehouse", columnDefinition = "BOOLEAN DEFAULT FALSE")
    private boolean trackingByWarehouse;

    @Column(name = "is_disabled", nullable = false, columnDefinition = "BOOLEAN DEFAULT FALSE")
    private boolean isDisabled;

    @Column(name = "is_odd_only", nullable = false, columnDefinition = "BOOLEAN DEFAULT FALSE")
    private boolean oddOnly;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "shelf_id")
    private Shelf shelf;
}
