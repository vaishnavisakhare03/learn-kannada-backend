INSERT INTO script_group (slug, name_en, name_kn, description, display_order) VALUES
('vowels',     'Vowels',      'ಸ್ವರಗಳು',      'The 13 vowels (swaragalu) of Kannada.', 1),
('yogavahas',  'Yogavaahas',  'ಯೋಗವಾಹಗಳು',   'Two sounds that always attach to a vowel: anusvara and visarga.', 2),
('consonants', 'Consonants',  'ವ್ಯಂಜನಗಳು',   'The 34 consonants (vyanjanagalu), grouped by where they are produced in the mouth.', 3),
('kagunita',   'Kagunita',    'ಕಾಗುಣಿತ',      'Each consonant combined with every vowel. This is how Kannada is actually written.', 4);

-- Romanization scheme: vowels a, aa, i, ee, u, oo, ru, e, eh, ai, o, oh, au
INSERT INTO kannada_character (group_id, glyph, romanization, pronunciation_hint, section, display_order)
SELECT g.id, v.glyph, v.roman, v.hint, 'Swaragalu', v.ord
FROM script_group g
JOIN (VALUES
 ('ಅ', 'a',   'Short, like the "u" in "but" or the "a" in "about".', 1),
 ('ಆ', 'aa',  'Long, like the "a" in "father".', 2),
 ('ಇ', 'i',   'Short, like the "i" in "bit".', 3),
 ('ಈ', 'ee',  'Long, like the "ee" in "feet".', 4),
 ('ಉ', 'u',   'Short, like the "u" in "put".', 5),
 ('ಊ', 'oo',  'Long, like the "oo" in "moon".', 6),
 ('ಋ', 'ru',  'Vowel-like "ru", similar to "ri" in "rig" with a tapped r.', 7),
 ('ಎ', 'e',   'Short, like the "e" in "bed".', 8),
 ('ಏ', 'eh',  'Long "e", like "ay" in "day" but without the glide.', 9),
 ('ಐ', 'ai',  'Like the "ai" in "aisle".', 10),
 ('ಒ', 'o',   'Short "o", shorter than in "go".', 11),
 ('ಓ', 'oh',  'Long, like the "o" in "go".', 12),
 ('ಔ', 'au',  'Like the "ow" in "cow".', 13)
) AS v(glyph, roman, hint, ord) ON g.slug = 'vowels';

INSERT INTO kannada_character (group_id, glyph, romanization, pronunciation_hint, section, display_order)
SELECT g.id, v.glyph, v.roman, v.hint, 'Yogavaahas', v.ord
FROM script_group g
JOIN (VALUES
 ('ಅಂ', 'am',  'Anusvara: a nasal "m/n" sound after the vowel (a + m).', 1),
 ('ಅಃ', 'aha', 'Visarga: a soft breathy "h" echo after the vowel (a + ha).', 2)
) AS v(glyph, roman, hint, ord) ON g.slug = 'yogavahas';
