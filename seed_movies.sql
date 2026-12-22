BEGIN;

-- 1. Insertar Géneros (genre)
INSERT INTO genre (id, name) VALUES
    (gen_random_uuid(), 'Ciencia ficción'),
    (gen_random_uuid(), 'Drama'),
    (gen_random_uuid(), 'Aventura'),
    (gen_random_uuid(), 'Crimen'),
    (gen_random_uuid(), 'Thriller'),
    (gen_random_uuid(), 'Animación'),
    (gen_random_uuid(), 'Fantasía'),
    (gen_random_uuid(), 'Acción'),
    (gen_random_uuid(), 'Comedia');

-- 2. Insertar Actores (actor)
INSERT INTO actor (id, name, birth_date, nationality) VALUES
    (gen_random_uuid(), 'Matthew McConaughey', '1969-11-04', 'Estadounidense'),
    (gen_random_uuid(), 'Anne Hathaway', '1982-11-12', 'Estadounidense'),
    (gen_random_uuid(), 'Marlon Brando', '1924-04-03', 'Estadounidense'),
    (gen_random_uuid(), 'Al Pacino', '1940-04-25', 'Estadounidense'),
    (gen_random_uuid(), 'Song Kang-ho', '1967-01-17', 'Surcoreana'),
    (gen_random_uuid(), 'Ryan Gosling', '1980-11-12', 'Canadiense'),
    (gen_random_uuid(), 'Harrison Ford', '1942-07-13', 'Estadounidense'),
    (gen_random_uuid(), 'Rumi Hiiragi', '1987-08-01', 'Japonesa'),
    (gen_random_uuid(), 'Leonardo DiCaprio', '1974-11-11', 'Estadounidense'),
    (gen_random_uuid(), 'Keanu Reeves', '1964-09-02', 'Canadiense'),
    (gen_random_uuid(), 'Christian Bale', '1974-01-30', 'Británica'),
    (gen_random_uuid(), 'Heath Ledger', '1979-04-04', 'Australiana'),
    (gen_random_uuid(), 'John Travolta', '1954-02-18', 'Estadounidense'),
    (gen_random_uuid(), 'Samuel L. Jackson', '1948-12-21', 'Estadounidense'),
    (gen_random_uuid(), 'Ricardo Darín', '1957-01-16', 'Argentina'),
    (gen_random_uuid(), 'Soledad Villamil', '1969-06-19', 'Argentina'),
    (gen_random_uuid(), 'Ivana Baquero', '1994-06-11', 'Española'),
    (gen_random_uuid(), 'Sergi López', '1965-12-22', 'Española');

-- 3. Insertar 10 Películas (content)
INSERT INTO content (id, title, description, release_date, duration, type) VALUES
    (
        gen_random_uuid(),
        'Interstellar',
        'Un equipo de exploradores viaja a través de un agujero de gusano en el espacio en un intento por asegurar la supervivencia de la humanidad.',
        '2014-11-07',
        169,
        'movie'
    ),
    (
        gen_random_uuid(),
        'El Padrino',
        'El patriarca envejecido de una dinastía del crimen organizado transfiere el control de su imperio clandestino a su hijo reacio.',
        '1972-03-24',
        175,
        'movie'
    ),
    (
        gen_random_uuid(),
        'Parásitos',
        'La codicia y la discriminación de clase amenazan la recién formada relación simbiótica entre una familia adinerada y una familia pobre.',
        '2019-05-30',
        132,
        'movie'
    ),
    (
        gen_random_uuid(),
        'Blade Runner 2049',
        'El descubrimiento de un secreto largo tiempo enterrado lleva a un joven blade runner a buscar a Rick Deckard, desaparecido hace treinta años.',
        '2017-10-06',
        164,
        'movie'
    ),
    (
        gen_random_uuid(),
        'El viaje de Chihiro',
        'Durante la mudanza de su familia, una niña de 10 años entra en un mundo gobernado por dioses, brujas y espíritus donde los humanos se convierten en bestias.',
        '2001-07-20',
        125,
        'movie'
    ),
    (
        gen_random_uuid(),
        'Origen',
        'Un ladrón que roba secretos corporativos mediante la tecnología de compartir sueños recibe la tarea inversa de plantar una idea en la mente de un ejecutivo.',
        '2010-07-16',
        148,
        'movie'
    ),
    (
        gen_random_uuid(),
        'Matrix',
        'Un programador informático descubre que la realidad que conoce es una simulación creada por máquinas y se une a una rebelión para liberar a la humanidad.',
        '1999-03-31',
        136,
        'movie'
    ),
    (
        gen_random_uuid(),
        'El caballero oscuro',
        'Cuando el Joker siembra el caos en Gotham, Batman debe enfrentarse a una de las mayores pruebas psicológicas y físicas para combatir la injusticia.',
        '2008-07-18',
        152,
        'movie'
    ),
    (
        gen_random_uuid(),
        'El secreto de sus ojos',
        'Un consejero legal retirado escribe una novela esperando cerrar un caso de homicidio sin resolver que ocurrió veinticinco años atrás.',
        '2009-08-13',
        129,
        'movie'
    ),
    (
        gen_random_uuid(),
        'El laberinto del fauno',
        'En la España de 1944, la hijastra de un sádico oficial del ejército escapa a un inquietante y fascinante mundo de fantasía.',
        '2006-10-11',
        118,
        'movie'
    );

-- 4. Relacionar Películas con Géneros (content_genres)
INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Ciencia ficción', 'Drama', 'Aventura') WHERE c.title = 'Interstellar';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Crimen', 'Drama') WHERE c.title = 'El Padrino';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Thriller', 'Drama', 'Comedia') WHERE c.title = 'Parásitos';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Ciencia ficción', 'Drama', 'Thriller') WHERE c.title = 'Blade Runner 2049';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Animación', 'Fantasía', 'Aventura') WHERE c.title = 'El viaje de Chihiro';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Ciencia ficción', 'Acción', 'Thriller') WHERE c.title = 'Origen';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Ciencia ficción', 'Acción') WHERE c.title = 'Matrix';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Acción', 'Crimen', 'Drama') WHERE c.title = 'El caballero oscuro';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Drama', 'Thriller', 'Crimen') WHERE c.title = 'El secreto de sus ojos';

INSERT INTO content_genres (content_id, genre_id)
SELECT c.id, g.id FROM content c JOIN genre g ON g.name IN ('Fantasía', 'Drama') WHERE c.title = 'El laberinto del fauno';

-- 5. Relacionar Películas con Actores (content_actors)
INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Matthew McConaughey', 'Anne Hathaway') WHERE c.title = 'Interstellar';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Marlon Brando', 'Al Pacino') WHERE c.title = 'El Padrino';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Song Kang-ho') WHERE c.title = 'Parásitos';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Ryan Gosling', 'Harrison Ford') WHERE c.title = 'Blade Runner 2049';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Rumi Hiiragi') WHERE c.title = 'El viaje de Chihiro';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Leonardo DiCaprio') WHERE c.title = 'Origen';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Keanu Reeves') WHERE c.title = 'Matrix';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Christian Bale', 'Heath Ledger') WHERE c.title = 'El caballero oscuro';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Ricardo Darín', 'Soledad Villamil') WHERE c.title = 'El secreto de sus ojos';

INSERT INTO content_actors (content_id, actor_id)
SELECT c.id, a.id FROM content c JOIN actor a ON a.name IN ('Ivana Baquero', 'Sergi López') WHERE c.title = 'El laberinto del fauno';

COMMIT;