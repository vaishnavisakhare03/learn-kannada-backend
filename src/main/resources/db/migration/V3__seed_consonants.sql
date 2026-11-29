-- Romanization: capital letters mark retroflex sounds (tongue curled back):
-- Ta Tha Da Dha Na La, and "shha" is the retroflex sh. Lowercase t/d/n are dental.
INSERT INTO kannada_character (group_id, glyph, romanization, pronunciation_hint, section, display_order)
SELECT g.id, v.glyph, v.roman, v.hint, v.section, v.ord
FROM script_group g
JOIN (VALUES
 ('ಕ','ka','Like "k" in "skate" (no puff of air).','Ka-varga · Velar',1),
 ('ಖ','kha','Aspirated "k", like "k" in "kite" with a strong puff.','Ka-varga · Velar',2),
 ('ಗ','ga','Like "g" in "go".','Ka-varga · Velar',3),
 ('ಘ','gha','Aspirated "g", a "g" with a breathy release.','Ka-varga · Velar',4),
 ('ಙ','nga','Like "ng" in "sing" (rarely starts a word).','Ka-varga · Velar',5),

 ('ಚ','cha','Like "ch" in "chair" (no puff).','Cha-varga · Palatal',6),
 ('ಛ','chha','Aspirated "ch" with a strong puff of air.','Cha-varga · Palatal',7),
 ('ಜ','ja','Like "j" in "jug".','Cha-varga · Palatal',8),
 ('ಝ','jha','Aspirated "j" with a breathy release.','Cha-varga · Palatal',9),
 ('ಞ','nya','Like "ny" in "canyon".','Cha-varga · Palatal',10),

 ('ಟ','Ta','Retroflex "t": curl your tongue tip back and touch the roof of your mouth.','Ta-varga · Retroflex',11),
 ('ಠ','Tha','Aspirated retroflex "t".','Ta-varga · Retroflex',12),
 ('ಡ','Da','Retroflex "d": tongue curled back.','Ta-varga · Retroflex',13),
 ('ಢ','Dha','Aspirated retroflex "d".','Ta-varga · Retroflex',14),
 ('ಣ','Na','Retroflex "n": tongue curled back.','Ta-varga · Retroflex',15),

 ('ತ','ta','Dental "t": tongue touches the back of the upper teeth; softer than English "t".','Tha-varga · Dental',16),
 ('ಥ','tha','Aspirated dental "t".','Tha-varga · Dental',17),
 ('ದ','da','Dental "d": tongue touches the back of the upper teeth.','Tha-varga · Dental',18),
 ('ಧ','dha','Aspirated dental "d".','Tha-varga · Dental',19),
 ('ನ','na','Dental "n": tongue touches the back of the upper teeth.','Tha-varga · Dental',20),

 ('ಪ','pa','Like "p" in "spin" (no puff).','Pa-varga · Labial',21),
 ('ಫ','pha','Aspirated "p", like "p" in "pin" with a strong puff.','Pa-varga · Labial',22),
 ('ಬ','ba','Like "b" in "bat".','Pa-varga · Labial',23),
 ('ಭ','bha','Aspirated "b" with a breathy release.','Pa-varga · Labial',24),
 ('ಮ','ma','Like "m" in "man".','Pa-varga · Labial',25),

 ('ಯ','ya','Like "y" in "yes".','Avargiya · Others',26),
 ('ರ','ra','A tapped or lightly rolled "r".','Avargiya · Others',27),
 ('ಲ','la','Like "l" in "lamp".','Avargiya · Others',28),
 ('ವ','va','Between English "v" and "w".','Avargiya · Others',29),
 ('ಶ','sha','Like "sh" in "shop".','Avargiya · Others',30),
 ('ಷ','shha','Retroflex "sh": tongue curled back, sounds close to "sh".','Avargiya · Others',31),
 ('ಸ','sa','Like "s" in "sun".','Avargiya · Others',32),
 ('ಹ','ha','Like "h" in "hat".','Avargiya · Others',33),
 ('ಳ','La','Retroflex "l": tongue curled back (a sound English lacks).','Avargiya · Others',34)
) AS v(glyph, roman, hint, section, ord) ON g.slug = 'consonants';
