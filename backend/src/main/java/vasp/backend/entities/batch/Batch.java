package vasp.backend.entities.batch;


import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.stock.Stock;

import java.math.BigDecimal;
import java.time.LocalDate;

@Entity
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Table(name = "batches")
public class Batch extends BaseEntity {

    @Column(name = "btch_code", nullable = false,length = 50,unique = true)
    private String code;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "btch_stock_id", nullable = false)
    private Stock stock;

    @Column(name = "btch_manufacturer_date")
    private LocalDate manufacturerDate;

    @Column(name = "btch_expire_date")
    private LocalDate expireDate;

    @Column(name = "btch_description")
    private String description;

    @Column(name = "btch_gross_weight",precision = 18, scale = 3)
    private BigDecimal grossWeight;

    @Column(name = "btch_net_weight",precision = 18, scale = 3)
    private BigDecimal netWeight;

    @Column(name = "btch_width",precision = 12, scale = 3)
    private BigDecimal width;

    @Column(name = "btch_length",precision = 12, scale = 3)
    private BigDecimal length;

    @Column(name = "btch_height",precision = 12, scale = 3)
    private BigDecimal height;

    @Column(name = "btch_specific_gravity",precision = 12, scale = 6)
    private BigDecimal gravity;

    @Column(name = "btch_custom_code1",length = 100)
    private String customCode1;

    @Column(name = "btch_custom_code2",length = 100)
    private String customCode2;

    @Column(name = "btch_custom_code3",length = 100)
    private String customCode3;

    @Column(name = "btch_custom_code4",length = 100)
    private String customCode4;

    @Column(name = "btch_custom_code5",length = 100)
    private String customCode5;

    @Column(name = "btch_custom_code6",length = 100)
    private String customCode6;

    @Column(name = "btch_custom_code7",length = 100)
    private String customCode7;

    @Column(name = "btch_custom_code8",length = 100)
    private String customCode8;

    @Column(name = "btch_custom_code9",length = 100)
    private String customCode9;

    @Column(name = "btch_custom_code10",length = 100)
    private String customCode10;
}
