package com.learnkannada.dto;

public record CharacterDto(Long id, String glyph, String romanization, String pronunciationHint,
                           String mnemonic, String imageUrl, String section, String groupSlug) {}
