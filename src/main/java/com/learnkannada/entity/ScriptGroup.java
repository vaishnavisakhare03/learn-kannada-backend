package com.learnkannada.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "script_group")
public class ScriptGroup {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private String slug;
    private String nameEn;
    private String nameKn;
    private String description;
    private int displayOrder;

    protected ScriptGroup() {}

    public Long getId() { return id; }
    public String getSlug() { return slug; }
    public String getNameEn() { return nameEn; }
    public String getNameKn() { return nameKn; }
    public String getDescription() { return description; }
    public int getDisplayOrder() { return displayOrder; }
}
