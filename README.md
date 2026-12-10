# gestormedia
Gestor de pelis y series

UML

Gestor pelis y series
Peliculas, series, temporadas, episodios, actores, generos y listas personales

CONTENTS:
    - id                :   uuid (PK)
    - title             :   longtext
    - description       :   longtext
    - release_date      :   date
    - duration          :   int
    - type              :   series | movie

SEASONS:
    - id                :   uuid (PK)
    - content_id        :   uuid (FK -> CONTENTS.id)
    - title             :   longtext
    - description       :   longtext
    - release_date      :   date
    - duration          :   int
    - season_number     :   int

EPISODES:
    - id                :   uuid (PK)
    - season_id         :   uuid (FK -> SEASONS.id)
    - title             :   longtext
    - description       :   longtext
    - release_date      :   date
    - duration          :   int
    - episode_number    :   int

GENRES:
    - id                :   uuid (PK)
    - name              :   longtext

CONTENT_GENRES:
    - content_id        :   uuid (PK, FK -> CONTENTS.id)
    - genre_id          :   uuid (PK, FK -> GENRES.id)

ACTORS:
    - id                :   uuid (PK)
    - name              :   longtext
    - birth_date        :   date
    - nationality       :   longtext

CONTENT_ACTORS:
    - content_id        :   uuid (PK, FK -> CONTENTS.id)
    - actor_id          :   uuid (PK, FK -> ACTORS.id)

PROFILE:
    - id                :   uuid (PK)
    - name              :   longtext
    - last_name         :   longtext
    - phone             :   longtext
    - email             :   longtext

LISTS:
    - id                :   uuid (PK)
    - user_id           :   uuid (FK -> USERS.id)
    - name              :   longtext
    - description       :   longtext
    - creation_date     :   date

LIST_CONTENTS:
    - personal_list_id  :   uuid (PK, FK -> LISTS.id)
    - content_id        :   uuid (PK, FK -> CONTENTS.id)

