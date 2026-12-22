import uuid
from django.conf import settings
from django.utils import timezone
from django.db import models

""" import logging
from django.http import HttpResponse

logger = logging.getLogger(__name__)

def inicio(request):
    logger.info("Alguien ha entrado en la página de inicio")
    
    try:
        resultado = 10 / 0  # Provocamos un fallo de ejemplo
    except ZeroDivisionError:
        logger.error("¡Error! Se intentó dividir por cero")
        return HttpResponse("Hubo un error, pero el servidor sigue vivo", status=500)

    return HttpResponse("Todo perfecto") """

# Models for the media library application

class Genre(models.Model):
    id = models.UUIDField(primary_key=True, default=uuid.uuid4, editable=False)
    name = models.CharField(max_length=100)

    class Meta:
        db_table = 'genre'
        ordering = ['name']

    def __str__(self):
        return self.name

class Actor(models.Model):
    id = models.UUIDField(primary_key=True, default=uuid.uuid4, editable=False)
    name = models.CharField(max_length=100)
    birth_date = models.DateField()
    nationality = models.CharField(max_length=100)

    class Meta:
        db_table = 'actor'
        ordering = ['name']

    def __str__(self):
        return self.name

class Content(models.Model):
    class ContentType(models.TextChoices):
        MOVIE = 'movie', 'Movie'
        SERIES = 'series', 'Series'

    id = models.UUIDField(primary_key=True, default=uuid.uuid4, editable=False)
    title = models.CharField(max_length=100)
    description = models.TextField()
    release_date = models.DateField()
    duration = models.PositiveIntegerField(help_text='Duration in minutes')
    type = models.CharField(max_length=10, choices=ContentType.choices, default=ContentType.MOVIE)

    # junction tables: content_genres and content_actors
    genres = models.ManyToManyField(
        Genre,
        db_table='content_genres',
        related_name='contents',
        blank=True)
    actors = models.ManyToManyField(
        Actor,
        db_table='content_actors',
        related_name='contents',
        blank=True)

    class Meta:
        db_table = 'content'
        ordering = ['title']

    def __str__(self):
        return self.title

class Season(models.Model):
    id = models.UUIDField(primary_key=True, default=uuid.uuid4, editable=False)
    content = models.ForeignKey(Content, on_delete=models.CASCADE, related_name='seasons')
    title = models.CharField(max_length=100)
    description = models.TextField()
    release_date = models.DateField()
    duration = models.PositiveIntegerField(help_text='Duration in minutes')
    season_number = models.PositiveIntegerField()

    class Meta:
        db_table = 'season'
        ordering = ['content', 'season_number']
        constraints = [
            models.UniqueConstraint(fields=['content', 'season_number'], name='unique_season_per_content')
        ]

    def __str__(self):
        return f"{self.content.title} - Season {self.season_number}"

class Episode(models.Model):
    id = models.UUIDField(primary_key=True, default=uuid.uuid4, editable=False)
    season = models.ForeignKey(Season, on_delete=models.CASCADE, related_name='episodes')
    title = models.CharField(max_length=100)
    description = models.TextField()
    release_date = models.DateField()
    duration = models.PositiveIntegerField(help_text='Duration in minutes')
    episode_number = models.PositiveIntegerField()

    class Meta:
        db_table = 'episode'
        ordering = ['season', 'episode_number']
        constraints = [
            models.UniqueConstraint(fields=['season', 'episode_number'], name='unique_episode_per_season')
        ]

    def __str__(self):
        return f"{self.season.content.title} - Season {self.season.season_number} - Episode {self.episode_number}"

class ContentList(models.Model):
    id = models.UUIDField(primary_key=True, default=uuid.uuid4, editable=False)
    user = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.CASCADE, related_name='content_lists')
    name = models.CharField(max_length=100)
    description = models.TextField(blank=True)
    creation_date = models.DateTimeField(default=timezone.localtime)

    # junction table: content_list_contents
    contents = models.ManyToManyField(
        Content,
        db_table='content_list_contents',
        related_name='content_lists',
        blank=True)

    class Meta:
        db_table = 'content_list'
        ordering = ['name']

    def __str__(self):
        return f"{self.name} (User: {self.user.username})"
