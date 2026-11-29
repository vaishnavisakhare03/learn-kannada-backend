package com.learnkannada.service;

import com.learnkannada.config.MediaUrlResolver;
import com.learnkannada.dto.*;
import com.learnkannada.entity.ExampleWord;
import com.learnkannada.entity.KannadaCharacter;
import com.learnkannada.entity.ScriptGroup;
import com.learnkannada.exception.ResourceNotFoundException;
import com.learnkannada.repository.ExampleWordRepository;
import com.learnkannada.repository.KannadaCharacterRepository;
import com.learnkannada.repository.ScriptGroupRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional(readOnly = true)
public class ContentService {

    private final ScriptGroupRepository groups;
    private final KannadaCharacterRepository characters;
    private final ExampleWordRepository words;
    private final MediaUrlResolver media;

    public ContentService(ScriptGroupRepository groups, KannadaCharacterRepository characters,
                          ExampleWordRepository words, MediaUrlResolver media) {
        this.groups = groups;
        this.characters = characters;
        this.words = words;
        this.media = media;
    }

    public List<GroupSummaryDto> listGroups() {
        // Only 4 groups, so one count query per group is fine for now.
        return groups.findAllByOrderByDisplayOrderAsc().stream()
                .map(g -> new GroupSummaryDto(g.getSlug(), g.getNameEn(), g.getNameKn(),
                        g.getDescription(), characters.countByGroupId(g.getId())))
                .toList();
    }

    public GroupDetailDto getGroup(String slug) {
        ScriptGroup g = groups.findBySlug(slug)
                .orElseThrow(() -> new ResourceNotFoundException("Group not found: " + slug));
        List<CharacterDto> chars = characters.findByGroupId(g.getId()).stream().map(this::toDto).toList();
        return new GroupDetailDto(g.getSlug(), g.getNameEn(), g.getNameKn(), g.getDescription(), chars);
    }

    public CharacterDetailDto getCharacter(Long id) {
        KannadaCharacter c = characters.findWithGroupById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Character not found: " + id));
        List<ExampleWordDto> examples = words.findByCharacterIdOrderById(id).stream().map(this::toDto).toList();
        return new CharacterDetailDto(toDto(c), examples);
    }

    /** Used by the quiz: one call returns every character for the chosen groups. */
    public List<CharacterDto> getCharactersForGroups(List<String> slugs) {
        return characters.findByGroupSlugs(slugs).stream().map(this::toDto).toList();
    }

    private CharacterDto toDto(KannadaCharacter c) {
        return new CharacterDto(c.getId(), c.getGlyph(), c.getRomanization(), c.getPronunciationHint(),
                c.getMnemonic(), media.resolve(c.getImageKey()), c.getSection(), c.getGroup().getSlug());
    }

    private ExampleWordDto toDto(ExampleWord w) {
        return new ExampleWordDto(w.getWordKn(), w.getTransliteration(), w.getMeaningEn(),
                media.resolve(w.getImageKey()));
    }
}
