package vasp.backend.repositories.purchasing;

import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import vasp.backend.dto.movement.summary.SizeQuantitySummaryDto;
import vasp.backend.entities.purchasing.purchaseRequest.PurchaseRequest;
import vasp.backend.repositories.security.BaseRepository;

import java.util.List;
import java.util.UUID;

@Repository
public interface PurchaseRequestRepository extends BaseRepository<PurchaseRequest> {





}

