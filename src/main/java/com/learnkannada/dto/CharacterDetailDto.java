package com.learnkannada.dto;

import java.util.List;

public record CharacterDetailDto(CharacterDto character, List<ExampleWordDto> exampleWords) {}
