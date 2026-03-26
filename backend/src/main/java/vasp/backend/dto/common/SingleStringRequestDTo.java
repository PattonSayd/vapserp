package vasp.backend.dto.common;

import vasp.backend.annotations.text.NotEmptyOrNull;

public record SingleStringRequestDTo (@NotEmptyOrNull String name){
}
