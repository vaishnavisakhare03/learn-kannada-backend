package com.learnkannada.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "kannada_character")
public class KannadaCharacter {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "group_id")
    private ScriptGroup group;

    private String glyph;
    private String romanization;
    private String pronunciationHint;
    private String mnemonic;
    private String imageKey;
    private String section;
    private int displayOrder;

    protected KannadaCharacter() {}

    public Long getId() { return id; }
    public ScriptGroup getGroup() { return group; }
    public String getGlyph() { return glyph; }
    public String getRomanization() { return romanization; }
    public String getPronunciationHint() { return pronunciationHint; }
    public String getMnemonic() { return mnemonic; }
    public String getImageKey() { return imageKey; }
    public String getSection() { return section; }
    public int getDisplayOrder() { return displayOrder; }
}
