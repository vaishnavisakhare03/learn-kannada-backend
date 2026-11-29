-- Generates all 34 x 13 = 442 consonant+vowel combinations from the consonants group.
-- glyph        = consonant glyph + vowel sign (U+0CBE ...). The inherent vowel "a" has no sign.
-- romanization = consonant stem (without final "a") + vowel romanization.
-- section      = the consonant glyph, so the UI can render one row per consonant.
-- Note: the "a" column duplicates the base consonant glyph (e.g. ಕ). The quiz should dedupe by glyph.
INSERT INTO kannada_character (group_id, glyph, romanization, section, display_order)
SELECT kg.id,
       c.glyph || v.sign,
       CASE WHEN v.roman = 'a' THEN c.romanization
            ELSE regexp_replace(c.romanization, 'a$', '') || v.roman END,
       c.glyph,
       (c.display_order - 1) * 13 + v.ord
FROM kannada_character c
JOIN script_group cg ON cg.id = c.group_id AND cg.slug = 'consonants'
CROSS JOIN (VALUES
 (1,  'a',  ''),
 (2,  'aa', U&'\0CBE'),
 (3,  'i',  U&'\0CBF'),
 (4,  'ee', U&'\0CC0'),
 (5,  'u',  U&'\0CC1'),
 (6,  'oo', U&'\0CC2'),
 (7,  'ru', U&'\0CC3'),
 (8,  'e',  U&'\0CC6'),
 (9,  'eh', U&'\0CC7'),
 (10, 'ai', U&'\0CC8'),
 (11, 'o',  U&'\0CCA'),
 (12, 'oh', U&'\0CCB'),
 (13, 'au', U&'\0CCC')
) AS v(ord, roman, sign)
CROSS JOIN script_group kg
WHERE kg.slug = 'kagunita';
