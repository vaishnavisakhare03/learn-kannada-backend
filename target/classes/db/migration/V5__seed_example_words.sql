INSERT INTO example_word (character_id, word_kn, transliteration, meaning_en)
SELECT c.id, v.word, v.translit, v.meaning
FROM (VALUES
 ('ಅ','ಅಮ್ಮ','amma','mother'),
 ('ಆ','ಆನೆ','aane','elephant'),
 ('ಇ','ಇಲಿ','ili','mouse'),
 ('ಉ','ಉಪ್ಪು','uppu','salt'),
 ('ಊ','ಊಟ','ooTa','meal'),
 ('ಋ','ಋಷಿ','rushi','sage'),
 ('ಎ','ಎಲೆ','ele','leaf'),
 ('ಏ','ಏಣಿ','eNi','ladder'),
 ('ಐ','ಐದು','aidu','five'),
 ('ಒ','ಒಂಟೆ','onTe','camel'),
 ('ಓ','ಓಡು','oDu','run'),
 ('ಔ','ಔಷಧ','aushadha','medicine'),
 ('ಕ','ಕಮಲ','kamala','lotus'),
 ('ಗ','ಗಿಡ','giDa','plant'),
 ('ಚ','ಚಂದ್ರ','chandra','moon'),
 ('ಜ','ಜಲ','jala','water'),
 ('ತ','ತಲೆ','tale','head'),
 ('ದ','ದಾರಿ','daari','road'),
 ('ನ','ನದಿ','nadi','river'),
 ('ಪ','ಪುಸ್ತಕ','pustaka','book'),
 ('ಬ','ಬಾಳೆ','baaLe','banana'),
 ('ಮ','ಮನೆ','mane','house'),
 ('ಹ','ಹಣ','haNa','money')
) AS v(glyph, word, translit, meaning)
JOIN kannada_character c ON c.glyph = v.glyph
JOIN script_group g ON g.id = c.group_id AND g.slug IN ('vowels', 'consonants');
