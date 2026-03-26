package vasp.backend.entities.stock.serialNumber;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import vasp.backend.entities.BaseEntity;
import vasp.backend.entities.stock.Stock;

@Getter
@Setter
@Entity
@Table(name = "serial_numbers")
public class SerialNumber extends BaseEntity {

    @Column(length = 40,nullable = false,unique = true)
    private String serial;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "stock_id")
    private Stock stock;
}
