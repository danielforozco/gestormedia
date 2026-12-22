BEGIN;

-- ==========================================================================
-- 1. Listas de contenido para el usuario 'dan' (5 listas)
-- ==========================================================================
INSERT INTO content_list (id, name, description, creation_date, user_id)
SELECT gen_random_uuid(), l.name, l.description, NOW(), u.id
FROM (VALUES
    ('Favoritas de ciencia ficción', 'Series y películas que exploran viajes en el tiempo, realidades alternas y futuros distópicos.'),
    ('Imprescindibles del thriller', 'Historias cargadas de tensión, giros inesperados y personajes al límite.'),
    ('Maratón de fin de semana', 'Títulos perfectos para ver del tirón en un fin de semana largo.'),
    ('Joyas del drama', 'Narrativas intensas con actuaciones memorables y guiones brillantes.'),
    ('Para ver de noche', 'Títulos oscuros, misteriosos y envolventes ideales para ver con la luz apagada.')
) AS l(name, description)
JOIN auth_user u ON u.username = 'dan'
WHERE NOT EXISTS (
    SELECT 1 FROM content_list existing
    WHERE existing.name = l.name AND existing.user_id = u.id
);

-- ==========================================================================
-- 2. Listas de contenido para el usuario 'python' (5 listas)
-- ==========================================================================
INSERT INTO content_list (id, name, description, creation_date, user_id)
SELECT gen_random_uuid(), l.name, l.description, NOW(), u.id
FROM (VALUES
    ('Clásicos modernos', 'Obras que marcaron una época en la televisión y el cine contemporáneo.'),
    ('Crimen y poder', 'Imperios criminales, luchas familiares y ambición sin límites.'),
    ('Tecnología y hacking', 'Historias centradas en ciberseguridad, corporaciones y la mente humana.'),
    ('Mundos de fantasía', 'Reinos épicos, criaturas sobrenaturales y batallas legendarias.'),
    ('Basadas en hechos reales', 'Dramatizaciones impactantes inspiradas en eventos históricos.')
) AS l(name, description)
JOIN auth_user u ON u.username = 'python'
WHERE NOT EXISTS (
    SELECT 1 FROM content_list existing
    WHERE existing.name = l.name AND existing.user_id = u.id
);

-- ==========================================================================
-- 3. Vincular contenidos (series y películas) a las listas de 'dan'
--    Nota: Se omiten duplicados y solo se insertan títulos que existan en `content`
-- ==========================================================================
INSERT INTO content_list_contents (contentlist_id, content_id)
SELECT cl.id, c.id
FROM (VALUES
    -- Favoritas de ciencia ficción
    ('dan', 'Favoritas de ciencia ficción', 'Dark'),
    ('dan', 'Favoritas de ciencia ficción', 'Severance'),
    ('dan', 'Favoritas de ciencia ficción', 'Stranger Things'),
    -- Imprescindibles del thriller
    ('dan', 'Imprescindibles del thriller', 'Breaking Bad'),
    ('dan', 'Imprescindibles del thriller', 'Dark'),
    ('dan', 'Imprescindibles del thriller', 'Mr. Robot'),
    -- Maratón de fin de semana
    ('dan', 'Maratón de fin de semana', 'Chernobyl'),
    ('dan', 'Maratón de fin de semana', 'The Last of Us'),
    ('dan', 'Maratón de fin de semana', 'Stranger Things'),
    -- Joyas del drama
    ('dan', 'Joyas del drama', 'Succession'),
    ('dan', 'Joyas del drama', 'Breaking Bad'),
    ('dan', 'Joyas del drama', 'Chernobyl'),
    -- Para ver de noche
    ('dan', 'Para ver de noche', 'Dark'),
    ('dan', 'Para ver de noche', 'Stranger Things'),
    ('dan', 'Para ver de noche', 'Mr. Robot')
) AS m(username, list_name, content_title)
JOIN auth_user u ON u.username = m.username
JOIN content_list cl ON cl.name = m.list_name AND cl.user_id = u.id
JOIN content c ON c.title = m.content_title
WHERE NOT EXISTS (
    SELECT 1 FROM content_list_contents existing
    WHERE existing.contentlist_id = cl.id AND existing.content_id = c.id
);

-- ==========================================================================
-- 4. Vincular contenidos (series y películas) a las listas de 'python'
-- ==========================================================================
INSERT INTO content_list_contents (contentlist_id, content_id)
SELECT cl.id, c.id
FROM (VALUES
    -- Clásicos modernos
    ('python', 'Clásicos modernos', 'Breaking Bad'),
    ('python', 'Clásicos modernos', 'Juego de Tronos'),
    ('python', 'Clásicos modernos', 'Succession'),
    -- Crimen y poder
    ('python', 'Crimen y poder', 'Peaky Blinders'),
    ('python', 'Crimen y poder', 'Breaking Bad'),
    ('python', 'Crimen y poder', 'Succession'),
    -- Tecnología y hacking
    ('python', 'Tecnología y hacking', 'Mr. Robot'),
    ('python', 'Tecnología y hacking', 'Severance'),
    -- Mundos de fantasía
    ('python', 'Mundos de fantasía', 'Juego de Tronos'),
    ('python', 'Mundos de fantasía', 'Stranger Things'),
    ('python', 'Mundos de fantasía', 'The Last of Us'),
    -- Basadas en hechos reales
    ('python', 'Basadas en hechos reales', 'Chernobyl'),
    ('python', 'Basadas en hechos reales', 'Peaky Blinders')
) AS m(username, list_name, content_title)
JOIN auth_user u ON u.username = m.username
JOIN content_list cl ON cl.name = m.list_name AND cl.user_id = u.id
JOIN content c ON c.title = m.content_title
WHERE NOT EXISTS (
    SELECT 1 FROM content_list_contents existing
    WHERE existing.contentlist_id = cl.id AND existing.content_id = c.id
);

COMMIT;
