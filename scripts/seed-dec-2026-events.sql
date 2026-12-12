-- Eventos de diciembre 2026 / enero 2027 (pedido recibido el 2026-12-12):
--   * One Church, Two Voices: dom 13/12 y dom 10/01 (ingles 2-3:20pm, espanol 3:30-5pm)
--   * Community Christmas Party con Yokine Baptist: sab 19/12 4-7pm, 50 Frape Ave Yokine
--   * Christmas Service: dom 20/12 3pm (el pedido decia "Saturday 20", pero el 20/12/2026
--     es domingo y 3pm es el horario del culto dominical)
--   * NYE Service: jue 31/12 9pm
-- Eventos de toda la iglesia: sin ministry_id.
-- Idempotente: el INSERT guarda por title + event_date.
-- OJO: se cargo con titulos en ingles; despues scripts/seed-event-translations.sql
-- los paso a espanol (title) + ingles (title_en). Si se re-ejecuta, correr despues
-- ese script y borrar los duplicados con titulo en ingles.

INSERT INTO church_events (
  title, description, event_date, start_time, end_time, location,
  event_type, status, recurring
)
SELECT
  v.title, v.description, v.event_date::date, v.start_time, v.end_time,
  v.location, v.event_type, 'published', false
FROM (VALUES
  ('One Church, Two Voices',
   'Un domingo especial con dos cultos: servicio en inglés de 2:00 a 3:20 PM y servicio en español de 3:30 a 5:00 PM. / English service 2:00–3:20 PM, Spanish service 3:30–5:00 PM.',
   '2026-12-13', '14:00', '17:00', '73 Nollamara Ave, Nollamara WA 6061', 'special'),
  ('Community Christmas Party',
   'Fiesta de Navidad comunitaria junto a Yokine Baptist Church. ¡Trae a tu familia y amigos! / Community Christmas party with Yokine Baptist Church.',
   '2026-12-19', '16:00', '19:00', '50 Frape Ave, Yokine WA 6060', 'community'),
  ('Christmas Service',
   'Culto de Navidad. Celebremos juntos el nacimiento de Jesús. / Christmas service.',
   '2026-12-20', '15:00', NULL, '73 Nollamara Ave, Nollamara WA 6061', 'special'),
  ('New Year''s Eve Service',
   'Culto de fin de año para despedir el 2026 y recibir el 2027 en la presencia de Dios. / New Year''s Eve service.',
   '2026-12-31', '21:00', NULL, '73 Nollamara Ave, Nollamara WA 6061', 'special'),
  ('One Church, Two Voices',
   'Un domingo especial con dos cultos: servicio en inglés de 2:00 a 3:20 PM y servicio en español de 3:30 a 5:00 PM. / English service 2:00–3:20 PM, Spanish service 3:30–5:00 PM.',
   '2027-01-10', '14:00', '17:00', '73 Nollamara Ave, Nollamara WA 6061', 'special')
) AS v(title, description, event_date, start_time, end_time, location, event_type)
WHERE NOT EXISTS (
  SELECT 1 FROM church_events e
  WHERE e.title = v.title AND e.event_date = v.event_date::date
);
