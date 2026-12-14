from django.shortcuts import render

# Create your views here.
from django.shortcuts import render, get_object_or_404, redirect
from django.contrib.auth.decorators import login_required, permission_required
from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.forms import UserCreationForm, AuthenticationForm

from .models import Content, Genre, Actor, Season, Episode, ContentList
from .forms import ContentForm, GenreForm, ActorForm, SeasonForm, EpisodeForm, ContentListForm

# Main page view
def home(request):
    return render(request, 'home.html')

def register(request):
  if request.method == "POST":
    form = UserCreationForm(request.POST)
    if form.is_valid():
      user = form.save()
      login(request, user)
      return redirect("catalogo")
  else:
    form = UserCreationForm()
  return render(request, "registration/register.html", {"form": form})