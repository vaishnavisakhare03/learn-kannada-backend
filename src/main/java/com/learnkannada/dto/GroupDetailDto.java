package com.learnkannada.dto;

import java.util.List;

public record GroupDetailDto(String slug, String nameEn, String nameKn, String description,
                             List<CharacterDto> characters) {}
