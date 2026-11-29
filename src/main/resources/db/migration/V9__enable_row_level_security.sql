-- Supabase exposes tables of the public schema through its own REST "Data API".
-- Enabling row level security with no policies blocks that API completely.
-- The Spring Boot app connects as the table owner (the postgres role), which is not affected.
ALTER TABLE script_group      ENABLE ROW LEVEL SECURITY;
ALTER TABLE kannada_character ENABLE ROW LEVEL SECURITY;
ALTER TABLE example_word      ENABLE ROW LEVEL SECURITY;
