package vasp.backend.service.security;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Slice;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vasp.backend.dto.common.SingleStringRequestDTo;
import vasp.backend.dto.security.userGroup.UserGroupDto;
import vasp.backend.dto.stock.mainGroup.StockMainGroupDto;
import vasp.backend.entities.User;
import vasp.backend.entities.security.user.UserGroup;
import vasp.backend.entities.stock.StockMainGroup;
import vasp.backend.exceptions.AlreadyExistsException;
import vasp.backend.exceptions.NotFoundException;
import vasp.backend.repositories.security.UserGroupRepository;

import java.util.Optional;
import java.util.UUID;

import static org.springframework.data.jpa.domain.Specification.where;

@Slf4j
@Service
@RequiredArgsConstructor
public class UserGroupService {

    private final UserGroupRepository userGroupRepository;



    @Transactional(readOnly = true)
    public Slice<UserGroupDto> getAll(Specification<UserGroup> searchSpecification, Pageable page) {
        Specification<UserGroup> spec = where(searchSpecification);
        // The Hibernate Filter will automatically handle record and time scope privileges.
        return userGroupRepository.findAll(spec,page).map(UserGroupDto::fromEntity);
    }

    /**
     * Creates a User Group if not exists. Returns the saved entity, or throws AlreadyExistsException if User Group already exists.
     */
    public UserGroupDto save(SingleStringRequestDTo singleStringRequestDTo){

        if(userGroupRepository.existsByName((singleStringRequestDTo.name()))){
            throw new AlreadyExistsException("User Group with name " + singleStringRequestDTo.name() + " already exists");
        }

        var entity = userGroupRepository.save(UserGroupDto.toEntity(singleStringRequestDTo.name()));
        //Entity->Dto
        return UserGroupDto.fromEntity(entity);
    }

    public Boolean delete(UUID id) {
       UserGroup userGroup =  userGroupRepository.findById(id).orElseThrow(() ->
                new NotFoundException("User Group with id " + id + " not found"));

        userGroupRepository.delete(userGroup);
        return true;
    }


    public boolean existsById(UUID uuid) {
        return userGroupRepository.existsById(uuid);
    }
}
