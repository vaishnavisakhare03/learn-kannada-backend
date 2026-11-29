package com.learnkannada.controller;

import com.learnkannada.dto.*;
import com.learnkannada.service.ContentService;
import org.springframework.http.CacheControl;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.Duration;
import java.util.List;

@RestController
@RequestMapping("/api/v1")
public class ContentController {

    private static final CacheControl CACHE = CacheControl.maxAge(Duration.ofHours(1)).cachePublic();

    private final ContentService service;

    public ContentController(ContentService service) {
        this.service = service;
    }

    @GetMapping("/groups")
    public ResponseEntity<List<GroupSummaryDto>> groups() {
        return ResponseEntity.ok().cacheControl(CACHE).body(service.listGroups());
    }

    @GetMapping("/groups/{slug}")
    public ResponseEntity<GroupDetailDto> group(@PathVariable String slug) {
        return ResponseEntity.ok().cacheControl(CACHE).body(service.getGroup(slug));
    }

    @GetMapping("/characters/{id}")
    public ResponseEntity<CharacterDetailDto> character(@PathVariable Long id) {
        return ResponseEntity.ok().cacheControl(CACHE).body(service.getCharacter(id));
    }

    /** e.g. /api/v1/characters?groups=vowels,consonants */
    @GetMapping("/characters")
    public ResponseEntity<List<CharacterDto>> characters(@RequestParam List<String> groups) {
        return ResponseEntity.ok().cacheControl(CACHE).body(service.getCharactersForGroups(groups));
    }
}
