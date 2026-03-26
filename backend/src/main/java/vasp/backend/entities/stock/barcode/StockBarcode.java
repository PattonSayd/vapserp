package vasp.backend.entities.stock.barcode;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.stock.Stock;
import vasp.backend.entities.stock.Unit;
import vasp.backend.entities.stock.color.Color;
import vasp.backend.entities.stock.size.Size;
import vasp.backend.enums.BarcodeTypes;

@Entity
@Table(name = "stock_barcodes")
@Getter
@Setter
public class StockBarcode extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "stock_id",nullable = false)
    private Stock stock;

    @Column(name = "barcode",nullable = false,length = 100,unique = true)
    private String  barcode;

    @Enumerated(EnumType.ORDINAL)
    @Column(name = "type",nullable = false,columnDefinition = "int default 0")
    private BarcodeTypes barcodeType;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "unit_id")
    private Unit unit;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "size_id")
    private Size size;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "color_id")
    private Color color;


}
