-- Titulo y descripcion en ingles para eventos (el toggle EN/ES de la pagina publica).
-- `title`/`description` quedan como version en espanol; si falta la version en ingles
-- la pagina muestra la de espanol. Idempotente.
ALTER TABLE church_events ADD COLUMN IF NOT EXISTS title_en text;
ALTER TABLE church_events ADD COLUMN IF NOT EXISTS description_en text;
