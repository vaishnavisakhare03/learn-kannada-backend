CREATE TABLE script_group (
    id            BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    slug          VARCHAR(50)  NOT NULL UNIQUE,
    name_en       VARCHAR(100) NOT NULL,
    name_kn       VARCHAR(100) NOT NULL,
    description   TEXT,
    display_order INT          NOT NULL
);

CREATE TABLE kannada_character (
    id                 BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    group_id           BIGINT       NOT NULL REFERENCES script_group (id),
    glyph              VARCHAR(10)  NOT NULL,
    romanization       VARCHAR(20)  NOT NULL,
    pronunciation_hint TEXT,
    mnemonic           TEXT,
    image_key          VARCHAR(255),          -- S3 key, nullable
    section            VARCHAR(100),          -- sub-grouping inside a group (e.g. 'Ka-varga')
    display_order      INT          NOT NULL,
    CONSTRAINT uq_char_group_glyph UNIQUE (group_id, glyph),
    CONSTRAINT uq_char_group_roman UNIQUE (group_id, romanization)
);
CREATE INDEX idx_character_group ON kannada_character (group_id, display_order);

CREATE TABLE example_word (
    id             BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    character_id   BIGINT       NOT NULL REFERENCES kannada_character (id) ON DELETE CASCADE,
    word_kn        VARCHAR(100) NOT NULL,
    transliteration VARCHAR(100) NOT NULL,
    meaning_en     VARCHAR(200) NOT NULL,
    image_key      VARCHAR(255)
);
CREATE INDEX idx_example_word_character ON example_word (character_id);

-- audio_key is intentionally absent: it arrives in a later migration (v2: audio).
