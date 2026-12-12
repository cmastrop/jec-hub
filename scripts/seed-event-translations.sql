-- Traducciones de eventos (2026-12-12), tras la migracion
-- 20261212000000_event_english_fields.sql.
-- Convencion: title/description = espanol, title_en/description_en = ingles.
-- Los eventos de diciembre se cargaron con el titulo en ingles y la descripcion
-- bilingue "ES / EN": aca se separan. Idempotente (guarda por fecha).

UPDATE church_events e SET
  title = v.title_es,
  title_en = v.title_en,
  description = v.desc_es,
  description_en = v.desc_en,
  updated_at = now()
FROM (VALUES
  ('2026-12-13'::date, 'Una Iglesia, Dos Voces', 'One Church, Two Voices',
   'Un domingo especial con dos cultos: servicio en inglés de 2:00 a 3:20 PM y servicio en español de 3:30 a 5:00 PM.',
   'A special Sunday with two services: English service 2:00–3:20 PM and Spanish service 3:30–5:00 PM.'),
  ('2027-01-10'::date, 'Una Iglesia, Dos Voces', 'One Church, Two Voices',
   'Un domingo especial con dos cultos: servicio en inglés de 2:00 a 3:20 PM y servicio en español de 3:30 a 5:00 PM.',
   'A special Sunday with two services: English service 2:00–3:20 PM and Spanish service 3:30–5:00 PM.'),
  ('2026-12-19'::date, 'Fiesta de Navidad Comunitaria', 'Community Christmas Party',
   'Fiesta de Navidad comunitaria junto a Yokine Baptist Church. ¡Trae a tu familia y amigos!',
   'Community Christmas party together with Yokine Baptist Church. Bring your family and friends!'),
  ('2026-12-20'::date, 'Culto de Navidad', 'Christmas Service',
   'Culto de Navidad. Celebremos juntos el nacimiento de Jesús.',
   'Christmas service. Let''s celebrate the birth of Jesus together.'),
  ('2026-12-31'::date, 'Culto de Fin de Año', 'New Year''s Eve Service',
   'Culto de fin de año para despedir el 2026 y recibir el 2027 en la presencia de Dios.',
   'New Year''s Eve service to farewell 2026 and welcome 2027 in God''s presence.'),
  ('2027-02-05'::date, 'Campamento 2027', 'Church Camp 2027',
   'Campamento de la iglesia del viernes 5 al domingo 7 de febrero de 2027. Confirma tu asistencia y paga tu entrada antes del lunes 11 de enero de 2027 (se puede pagar en cuotas, guarda los recibos).',
   'Church camp from Friday 5 to Sunday 7 February 2027. Confirm your attendance and pay your ticket before Monday 11 January 2027 (you can pay in instalments, keep your receipts).'),
  ('2026-10-24'::date, 'Día de Picnic de Aniversario — Kings Park', 'Anniversary Picnic Day — Kings Park',
   'Picnic de aniversario en Kings Park. ¡Trae tu comida y a tu familia!',
   'Anniversary picnic at Kings Park. Bring your food and your family!'),
  ('2026-10-25'::date, 'Celebración de Aniversario', 'Anniversary Celebration',
   'Celebración de aniversario de la iglesia Jesús Es El Camino.',
   'Anniversary celebration of Jesus Is The Way church.')
) AS v(event_date, title_es, title_en, desc_es, desc_en)
WHERE e.event_date = v.event_date AND e.recurring = false;

-- Eventos viejos que ya estaban en espanol: solo se agrega la version en ingles.
UPDATE church_events SET title_en = 'Men''s & Women''s Ministry Gathering',
  description_en = 'Joint gathering of the men''s and women''s ministries.'
WHERE title = 'Reunion Ministerio de Hombres y Mujeres';
UPDATE church_events SET title_en = 'Good Friday Service', description_en = 'Special Good Friday service.',
  description = 'Servicio especial de Viernes Santo.'
WHERE title = 'Servicio de Viernes Santo';
UPDATE church_events SET title_en = 'Easter Sunday Service', description_en = 'Special Easter Sunday service.',
  description = 'Servicio especial de Domingo de Pascua.'
WHERE title = 'Servicio de Domingo de Pascua';
UPDATE church_events SET title_en = 'Youth Group — Movie Night', description_en = 'Movie night with the youth group.'
WHERE title = 'Grupo de Jóvenes — Movie Night';
UPDATE church_events SET title_en = 'Youth Group — Worship Night', description_en = 'Worship night with the youth group.'
WHERE title = 'Grupo de Jóvenes — Worship Night';
UPDATE church_events SET title_en = 'Zoe Zone — Youth Group', description_en = 'Zoe Zone youth ministry gathering.'
WHERE title = 'Zoe Zone — Grupo de Jóvenes';
