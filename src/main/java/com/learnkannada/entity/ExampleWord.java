package com.learnkannada.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "example_word")
public class ExampleWord {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private Long characterId;
    private String wordKn;
    private String transliteration;
    private String meaningEn;
    private String imageKey;

    protected ExampleWord() {}

    public Long getId() { return id; }
    public Long getCharacterId() { return characterId; }
    public String getWordKn() { return wordKn; }
    public String getTransliteration() { return transliteration; }
    public String getMeaningEn() { return meaningEn; }
    public String getImageKey() { return imageKey; }
}
