from django.contrib import admin
from .models import Genre, Actor, Content, Season, Episode, ContentList

# Register your models here.
admin.site.register(Genre)
admin.site.register(Actor)
admin.site.register(Content)
admin.site.register(Season)
admin.site.register(Episode)
admin.site.register(ContentList)
