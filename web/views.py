from django.shortcuts import render

# Create your views here.
from django.shortcuts import render, get_object_or_404, redirect
from django.contrib.auth.decorators import login_required, permission_required
from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.forms import UserCreationForm, AuthenticationForm

from .models import Content, Genre, Actor, Season, Episode, ContentList
from .forms import ContentForm, GenreForm, ActorForm, SeasonForm, EpisodeForm, ContentListForm

# Main page view
def start(request):
    return render(request, 'start.html')