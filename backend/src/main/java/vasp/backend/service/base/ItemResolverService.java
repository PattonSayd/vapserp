package vasp.backend.service.base;

import vasp.backend.dto.common.NameIdCode;
import vasp.backend.enums.purchasing.ItemtypeEnum;

import java.util.UUID;

public interface ItemResolverService {
    NameIdCode resolve(ItemtypeEnum type, UUID itemId);
}