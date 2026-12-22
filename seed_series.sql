BEGIN;

-- ==========================================================================
-- 1. Géneros (genre) - evita duplicados si ya existen
-- ==========================================================================
INSERT INTO genre (id, name)
SELECT gen_random_uuid(), g.name
FROM (VALUES
    ('Ciencia ficción'),
    ('Drama'),
    ('Aventura'),
    ('Crimen'),
    ('Thriller'),
    ('Animación'),
    ('Fantasía'),
    ('Acción'),
    ('Comedia'),
    ('Misterio'),
    ('Historia'),
    ('Terror')
) AS g(name)
WHERE NOT EXISTS (SELECT 1 FROM genre existing WHERE existing.name = g.name);

-- ==========================================================================
-- 2. Actores (actor) - evita duplicados si ya existen
-- ==========================================================================
INSERT INTO actor (id, name, birth_date, nationality)
SELECT gen_random_uuid(), a.name, a.birth_date::date, a.nationality
FROM (VALUES
    ('Bryan Cranston', '1956-03-07', 'Estadounidense'),
    ('Aaron Paul', '1979-08-27', 'Estadounidense'),
    ('Louis Hofmann', '1997-06-03', 'Alemana'),
    ('Lisa Vicari', '1997-02-11', 'Alemana'),
    ('Adam Scott', '1973-04-03', 'Estadounidense'),
    ('Britt Lower', '1985-08-02', 'Estadounidense'),
    ('Jeremy Strong', '1978-12-25', 'Estadounidense'),
    ('Brian Cox', '1946-06-01', 'Británica'),
    ('Jared Harris', '1961-08-24', 'Británica'),
    ('Stellan Skarsgård', '1951-06-13', 'Sueca'),
    ('Pedro Pascal', '1975-04-02', 'Chilena'),
    ('Bella Ramsey', '2003-09-25', 'Británica'),
    ('Cillian Murphy', '1976-05-25', 'Irlandesa'),
    ('Paul Anderson', '1978-02-12', 'Británica'),
    ('Rami Malek', '1981-05-12', 'Estadounidense'),
    ('Christian Slater', '1969-08-18', 'Estadounidense'),
    ('Winona Ryder', '1971-10-29', 'Estadounidense'),
    ('Millie Bobby Brown', '2004-02-19', 'Británica'),
    ('Emilia Clarke', '1986-10-23', 'Británica'),
    ('Peter Dinklage', '1969-06-11', 'Estadounidense')
) AS a(name, birth_date, nationality)
WHERE NOT EXISTS (SELECT 1 FROM actor existing WHERE existing.name = a.name);

-- ==========================================================================
-- 3. Insertar 10 Series (content)
-- ==========================================================================
INSERT INTO content (id, title, description, release_date, duration, type) VALUES
    (
        gen_random_uuid(),
        'Breaking Bad',
        'Un profesor de química diagnosticado con cáncer de pulmón inoperable comienza a fabricar y vender metanfetamina para asegurar el futuro económico de su familia.',
        '2008-01-20',
        47,
        'series'
    ),
    (
        gen_random_uuid(),
        'Dark',
        'La desaparición de dos niños en un pueblo alemán expone las dobles vidas y las relaciones fracturadas entre cuatro familias a través de múltiples líneas temporales.',
        '2017-12-01',
        55,
        'series'
    ),
    (
        gen_random_uuid(),
        'Severance',
        'Mark lidera un equipo de empleados cuyas memorias han sido divididas quirúrgicamente entre su vida laboral y su vida personal.',
        '2022-02-18',
        50,
        'series'
    ),
    (
        gen_random_uuid(),
        'Succession',
        'La disfuncional familia Roy lucha por el control del conglomerado mediático internacional que dirige su patriarca, Logan Roy.',
        '2018-06-03',
        60,
        'series'
    ),
    (
        gen_random_uuid(),
        'Chernobyl',
        'En abril de 1986, una explosión en la central nuclear de Chernóbil se convierte en una de las peores catástrofes provocadas por el hombre.',
        '2019-05-06',
        62,
        'series'
    ),
    (
        gen_random_uuid(),
        'The Last of Us',
        'Veinte años después de la destrucción de la civilización moderna, un superviviente es contratado para escoltar a una niña fuera de una zona de cuarentena.',
        '2023-01-15',
        55,
        'series'
    ),
    (
        gen_random_uuid(),
        'Peaky Blinders',
        'Una banda de gánsteres liderada por el ambicioso Tommy Shelby controla las apuestas ilegales y el crimen en el Birmingham posterior a la Primera Guerra Mundial.',
        '2013-09-12',
        58,
        'series'
    ),
    (
        gen_random_uuid(),
        'Mr. Robot',
        'Elliot, un joven programador que trabaja como ingeniero de ciberseguridad de día y hacker vigilante de noche, es reclutado por un grupo anarquista.',
        '2015-06-24',
        49,
        'series'
    ),
    (
        gen_random_uuid(),
        'Stranger Things',
        'Cuando un niño desaparece en un pequeño pueblo en los años 80, sus amigos descubren experimentos secretos, fuerzas sobrenaturales y a una extraña niña.',
        '2016-07-15',
        51,
        'series'
    ),
    (
        gen_random_uuid(),
        'Juego de Tronos',
        'Nueve familias nobles luchan por el control de las míticas tierras de Poniente, mientras un antiguo enemigo regresa tras permanecer dormido durante milenios.',
        '2011-04-17',
        57,
        'series'
    );

-- ==========================================================================
-- 4. Relacionar Series con Géneros (content_genres)
-- ==========================================================================
INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Drama', 'Crimen', 'Thriller') WHERE c.title = 'Breaking Bad' AND c.type = 'series';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Ciencia ficción', 'Misterio', 'Thriller') WHERE c.title = 'Dark' AND c.type = 'series';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Ciencia ficción', 'Drama', 'Thriller') WHERE c.title = 'Severance' AND c.type = 'series';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Drama', 'Comedia') WHERE c.title = 'Succession' AND c.type = 'series';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Drama', 'Historia') WHERE c.title = 'Chernobyl' AND c.type = 'series';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Drama', 'Acción', 'Aventura') WHERE c.title = 'The Last of Us' AND c.type = 'series';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Crimen', 'Drama', 'Historia') WHERE c.title = 'Peaky Blinders' AND c.type = 'series';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Drama', 'Thriller', 'Crimen') WHERE c.title = 'Mr. Robot' AND c.type = 'series';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Ciencia ficción', 'Fantasía', 'Terror') WHERE c.title = 'Stranger Things' AND c.type = 'series';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Fantasía', 'Drama', 'Aventura') WHERE c.title = 'Juego de Tronos' AND c.type = 'series';

-- ==========================================================================
-- 5. Relacionar Series con Actores (content_actors)
-- ==========================================================================
INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Bryan Cranston', 'Aaron Paul') WHERE c.title = 'Breaking Bad' AND c.type = 'series';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Louis Hofmann', 'Lisa Vicari') WHERE c.title = 'Dark' AND c.type = 'series';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Adam Scott', 'Britt Lower') WHERE c.title = 'Severance' AND c.type = 'series';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Jeremy Strong', 'Brian Cox') WHERE c.title = 'Succession' AND c.type = 'series';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Jared Harris', 'Stellan Skarsgård') WHERE c.title = 'Chernobyl' AND c.type = 'series';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Pedro Pascal', 'Bella Ramsey') WHERE c.title = 'The Last of Us' AND c.type = 'series';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Cillian Murphy', 'Paul Anderson') WHERE c.title = 'Peaky Blinders' AND c.type = 'series';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Rami Malek', 'Christian Slater') WHERE c.title = 'Mr. Robot' AND c.type = 'series';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Winona Ryder', 'Millie Bobby Brown') WHERE c.title = 'Stranger Things' AND c.type = 'series';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Emilia Clarke', 'Peter Dinklage') WHERE c.title = 'Juego de Tronos' AND c.type = 'series';

-- ==========================================================================
-- 6. Insertar Temporadas (season) - 2 temporadas por serie (1 para miniserie)
-- ==========================================================================
INSERT INTO season (id, content_id, title, description, release_date, duration, season_number)
SELECT gen_random_uuid(), c.id, s.title, s.description, s.release_date::date, s.duration, s.season_number
FROM (VALUES
    -- Breaking Bad
    ('Breaking Bad', 'Temporada 1', 'Walter White entra en el negocio de la metanfetamina junto a su exalumno Jesse Pinkman.', '2008-01-20', 330, 1),
    ('Breaking Bad', 'Temporada 2', 'La ambición de Walter y Jesse aumenta mientras surgen nuevos peligros en Albuquerque.', '2009-03-08', 611, 2),
    -- Dark
    ('Dark', 'Ciclo 1', 'Las desapariciones en Winden despiertan secretos oscuros de 1986 y 1953.', '2017-12-01', 510, 1),
    ('Dark', 'Ciclo 2', 'Los supervivientes intentan evitar el apocalipsis mientras descubren el papel de Sic Mundus.', '2019-06-21', 440, 2),
    -- Severance
    ('Severance', 'Temporada 1', 'Mark y su equipo en Macrodata Refinement comienzan a cuestionar el propósito de Lumon.', '2022-02-18', 450, 1),
    ('Severance', 'Temporada 2', 'Tras la contingencia de horas extras, el equipo enfrenta las consecuencias dentro y fuera.', '2025-01-17', 500, 2),
    -- Succession
    ('Succession', 'Temporada 1', 'La salud de Logan Roy desata una feroz batalla entre sus hijos por el futuro de Waystar Royco.', '2018-06-03', 600, 1),
    ('Succession', 'Temporada 2', 'Los Roy intentan mantener el control de la empresa ante una oferta de adquisición hostil.', '2019-08-11', 610, 2),
    -- Chernobyl
    ('Chernobyl', 'Miniserie', 'Relato completo del desastre nuclear de 1986 y el sacrificio de quienes evitaron un mal mayor.', '2019-05-06', 325, 1),
    -- The Last of Us
    ('The Last of Us', 'Temporada 1', 'Joel y Ellie emprenden un peligroso viaje a través de unos Estados Unidos devastados.', '2023-01-15', 520, 1),
    ('The Last of Us', 'Temporada 2', 'Cinco años después, Joel y Ellie se enfrentan a nuevos conflictos y a un mundo aún más peligroso.', '2025-04-13', 420, 2),
    -- Peaky Blinders
    ('Peaky Blinders', 'Temporada 1', 'Tommy Shelby se apodera de un cargamento de armas y llama la atención del inspector Campbell.', '2013-09-12', 345, 1),
    ('Peaky Blinders', 'Temporada 2', 'Los Peaky Blinders expanden su imperio criminal desde Birmingham hasta Londres.', '2014-10-02', 350, 2),
    -- Mr. Robot
    ('Mr. Robot', 'Temporada 1', 'Elliot es reclutado por fsociety para derribar a la corporación E Corp.', '2015-06-24', 490, 1),
    ('Mr. Robot', 'Temporada 2', 'Tras el ataque del 5/9, Elliot lucha por recuperar el control de su mente.', '2016-07-13', 600, 2),
    -- Stranger Things
    ('Stranger Things', 'Temporada 1', 'La desaparición de Will Byers revela la existencia del Mundo del Revés en Hawkins.', '2016-07-15', 400, 1),
    ('Stranger Things', 'Temporada 2', 'Un año después, una nueva amenaza acecha a Will y al pueblo de Hawkins.', '2017-10-27', 460, 2),
    -- Juego de Tronos
    ('Juego de Tronos', 'Temporada 1', 'Ned Stark viaja a Desembarco del Rey mientras en el norte y al otro lado del mar crecen las amenazas.', '2011-04-17', 560, 1),
    ('Juego de Tronos', 'Temporada 2', 'Con la muerte de Robert Baratheon, cinco reyes reclaman el Trono de Hierro.', '2012-04-01', 550, 2)
) AS s(series_title, title, description, release_date, duration, season_number)
JOIN content c ON c.title = s.series_title AND c.type = 'series';

-- ==========================================================================
-- 7. Insertar Episodios (episode) - episodios por temporada
-- ==========================================================================
INSERT INTO episode (id, season_id, title, description, release_date, duration, episode_number)
SELECT gen_random_uuid(), se.id, e.title, e.description, e.release_date::date, e.duration, e.episode_number
FROM (VALUES
    -- Breaking Bad T1
    ('Breaking Bad', 1, 1, 'Piloto', 'Walter White recibe su diagnóstico y decide cocinar metanfetamina con Jesse.', '2008-01-20', 58),
    ('Breaking Bad', 1, 2, 'El gato está en la bolsa...', 'Walter y Jesse intentan resolver un grave problema en el sótano.', '2008-01-27', 48),
    ('Breaking Bad', 1, 3, '...y la bolsa en el río', 'Walter toma una difícil decisión sobre el destino de Krazy-8.', '2008-02-10', 48),
    -- Breaking Bad T2
    ('Breaking Bad', 2, 1, 'Siete treinta y siete', 'Walter calcula cuánto dinero necesita para dejar asegurada a su familia.', '2009-03-08', 47),
    ('Breaking Bad', 2, 2, 'A la parrilla', 'Tuco secuestra a Walter y Jesse en una casa aislada en el desierto.', '2009-03-15', 48),
    -- Dark T1
    ('Dark', 1, 1, 'Secretos', 'La desaparición de Erik y Mikkel sacude al pueblo de Winden.', '2017-12-01', 51),
    ('Dark', 1, 2, 'Mentiras', 'Un misterioso extraño llega al pueblo y registra una habitación en el hotel.', '2017-12-01', 45),
    ('Dark', 1, 3, 'Pasado y presente', 'En 1986, Ulrich se enfrenta a las tensiones tras la desaparición de su hermano.', '2017-12-01', 45),
    -- Dark T2
    ('Dark', 2, 1, 'Principios y finales', 'Seis meses después de la desaparición de Jonas, la policía investiga lo ocurrido.', '2019-06-21', 54),
    ('Dark', 2, 2, 'Materia oscura', 'Clausen y Charlotte interrogan a Regina mientras Jonas descubre la verdad en 2052.', '2019-06-21', 55),
    -- Severance T1
    ('Severance', 1, 1, 'Buenas noticias sobre el infierno', 'Mark es ascendido tras la repentina salida de su mejor amigo Petey.', '2022-02-18', 57),
    ('Severance', 1, 2, 'Medio bucle', 'El equipo orienta a Helly, la nueva empleada que se resiste a la situación.', '2022-02-25', 55),
    ('Severance', 1, 3, 'En perpetuidad', 'Mark lleva al equipo de excursión al Ala de Perpetuidad de Lumon.', '2022-03-04', 56),
    -- Severance T2
    ('Severance', 2, 1, 'Hola, Sra. Cobel', 'Mark regresa al trabajo con un equipo completamente nuevo.', '2025-01-17', 50),
    ('Severance', 2, 2, 'Adiós, Sra. Selvig', 'El mundo exterior lidia con las consecuencias de lo ocurrido en la gala.', '2025-01-24', 47),
    -- Succession T1
    ('Succession', 1, 1, 'Celebración', 'En su 80 cumpleaños, Logan Roy sorprende a sus hijos con un anuncio.', '2018-06-03', 62),
    ('Succession', 1, 2, 'Pudrición en la casa', 'La familia se reúne en el hospital mientras discuten quién tomará el mando.', '2018-06-10', 59),
    -- Succession T2
    ('Succession', 2, 1, 'El castillo de verano', 'La familia pasa el fin de semana en los Hamptons evaluando el futuro del imperio.', '2019-08-11', 61),
    ('Succession', 2, 2, 'Vaulter', 'Logan encarga a Kendall y Roman evaluar el futuro de la plataforma Vaulter.', '2019-08-18', 60),
    -- Chernobyl T1
    ('Chernobyl', 1, 1, '1:23:45', 'Los trabajadores y bomberos arriesgan sus vidas tras la explosión del reactor 4.', '2019-05-06', 60),
    ('Chernobyl', 1, 2, 'Por favor, mantengan la calma', 'Ulana Khomyuk descubre la magnitud del desastre y advierte a Moscú.', '2019-05-13', 65),
    ('Chernobyl', 1, 3, 'Ábrete de par en par, Tierra', 'Valery Legasov diseña un plan desesperado para evitar otra explosión.', '2019-05-20', 64),
    -- The Last of Us T1
    ('The Last of Us', 1, 1, 'Cuando estés perdido en la oscuridad', 'Veinte años después del brote, Joel y Tess conocen a Ellie.', '2023-01-15', 81),
    ('The Last of Us', 1, 2, 'Infectados', 'Joel, Tess y Ellie atraviesan un Boston en ruinas lleno de infectados.', '2023-01-22', 53),
    -- The Last of Us T2
    ('The Last of Us', 2, 1, 'Días futuros', 'La comunidad de Jackson enfrenta nuevas tensiones tras cinco años de paz.', '2025-04-13', 59),
    ('The Last of Us', 2, 2, 'A través del valle', 'Una fuerte tormenta coincide con la llegada de un grupo desconocido.', '2025-04-20', 56),
    -- Peaky Blinders T1
    ('Peaky Blinders', 1, 1, 'Episodio 1', 'Tommy Shelby encuentra un cargamento robado de armas en un almacén.', '2013-09-12', 57),
    ('Peaky Blinders', 1, 2, 'Episodio 2', 'Tommy provoca a Billy Kimber mientras el inspector Campbell presiona a la banda.', '2013-09-19', 58),
    -- Peaky Blinders T2
    ('Peaky Blinders', 2, 1, 'Episodio 1', 'Los Shelby planean expandir sus operaciones hacia el sur de Inglaterra.', '2014-10-02', 59),
    ('Peaky Blinders', 2, 2, 'Episodio 2', 'Tommy viaja a Londres para cerrar un peligroso acuerdo con Alfie Solomons.', '2014-10-09', 57),
    -- Mr. Robot T1
    ('Mr. Robot', 1, 1, 'eps1.0_hellofriend.mov', 'Elliot Alderson conoce a un enigmático anarquista llamado Mr. Robot.', '2015-06-24', 65),
    ('Mr. Robot', 1, 2, 'eps1.1_ones-and-zer0es.mpeg', 'Elliot duda entre aceptar la oferta de Evil Corp o unirse a fsociety.', '2015-07-01', 49),
    -- Mr. Robot T2
    ('Mr. Robot', 2, 1, 'eps2.0_unm4sk-pt1.tc', 'Elliot se impone una estricta rutina diaria para mantener a raya a Mr. Robot.', '2016-07-13', 45),
    ('Mr. Robot', 2, 2, 'eps2.0_unm4sk-pt2.tc', 'Darlene lidera fsociety mientras las consecuencias del ataque se extienden.', '2016-07-13', 46),
    -- Stranger Things T1
    ('Stranger Things', 1, 1, 'La desaparición de Will Byers', 'Un niño desaparece en Hawkins y una misteriosa chica aparece en el bosque.', '2016-07-15', 47),
    ('Stranger Things', 1, 2, 'La loca de la calle Maple', 'Lucas, Mike y Dustin intentan hablar con la extraña niña que encontraron.', '2016-07-15', 55),
    -- Stranger Things T2
    ('Stranger Things', 2, 1, 'MADMAX', 'Una nueva alumna llega a la escuela mientras Will tiene inquietantes visiones.', '2017-10-27', 48),
    ('Stranger Things', 2, 2, 'Truco o trato, bicho raro', 'En Halloween, Mike sigue intentando contactar con Once.', '2017-10-27', 56),
    -- Juego de Tronos T1
    ('Juego de Tronos', 1, 1, 'Se acerca el invierno', 'El rey Robert Baratheon llega a Invernalia para pedir ayuda a Ned Stark.', '2011-04-17', 62),
    ('Juego de Tronos', 1, 2, 'El camino real', 'La familia Stark parte hacia el sur mientras Bran lucha por su vida.', '2011-04-24', 56),
    -- Juego de Tronos T2
    ('Juego de Tronos', 2, 1, 'El Norte no olvida', 'Tyrion Lannister llega a Desembarco del Rey para ejercer como Mano del Rey.', '2012-04-01', 53),
    ('Juego de Tronos', 2, 2, 'Las tierras de la noche', 'Arya viaja hacia el norte y Jon Nieve observa algo extraño más allá del Muro.', '2012-04-08', 54)
) AS e(series_title, season_number, episode_number, title, description, release_date, duration)
JOIN content c ON c.title = e.series_title AND c.type = 'series'
JOIN season se ON se.content_id = c.id AND se.season_number = e.season_number;

COMMIT;
