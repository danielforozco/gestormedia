# gestormedia
Gestor de pelis y series

UML

Gestor pelis y series
Peliculas, series, temporadas, episodios, actores, generos y listas personales

CONTENTS:
    - id                :   uuid
    - title             :   longtext
    - description       :   longtext
    - release_date      :   date
    - duration          :   int
    - type              :   series | movie

SEASONS:
    - id                :   uuid
    - content_id        :   uuid
    - title             :   longtext
    - description       :   longtext
    - release_date      :   date
    - duration          :   int
    - season_number     :   int

EPISODES:
    - id                :   uuid
    - season_id         :   uuid
    - title             :   longtext
    - description       :   longtext
    - release_date      :   date
    - duration          :   int
    - episode_number    :   int

GENRES:
    - id                :   uuid
    - name              :   longtext

CONTENT_GENRES:
    - content_id        :   uuid
    - genre_id          :   uuid

ACTORS:
    - id                :   uuid
    - name              :   longtext
    - birth_date        :   date
    - nationality       :   longtext

CONTENT_ACTORS:
    - content_id        :   uuid
    - actor_id          :   uuid

PERSONAL_LISTS:
    - id                :   uuid
    - user_id           :   uuid 
    - name              :   longtext
    - description       :   longtext
    - creation_date     :   date

PERSONAL_LIST_CONTENTS:
    - personal_list_id  :   uuid
    - content_id        :   uuid