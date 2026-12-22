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
      return redirect("web")
  else:
    form = UserCreationForm()
  return render(request, "registration/register.html", {"form": form})

# View all movies
def view_movies(request):
    all_movies = Content.objects.filter(type='movie')
    return render(request, 'movies/list.html', {'movies': all_movies})

# View details of a specific movie
def view_movie_detail(request, movie_id):
    movie = get_object_or_404(Content, id=movie_id, type='movie')
    return render(request, 'movies/detail.html', {'movie': movie})

# Add a new movie
@permission_required('web.add_content', raise_exception=True)
def add_movie(request):
    if request.method == "POST":
        form = ContentForm(request.POST)
        if form.is_valid():
            movie = form.save()
            return redirect("movies")
    else:
        form = ContentForm()
    return render(request, "movies/form.html", {"form": form})

# Edit an existing movie
@permission_required('web.change_content', raise_exception=True)
def edit_movie(request, movie_id):
    movie = get_object_or_404(Content, id=movie_id, type='movie')
    if request.method == "POST":
        form = ContentForm(request.POST, instance=movie)
        if form.is_valid():
            form.save()
            return redirect("movie_detail", movie_id=movie.id)
    else:
        form = ContentForm(instance=movie)
    return render(request, "movies/form.html", {"form": form})

# Delete an existing movie
@permission_required('web.delete_content', raise_exception=True)
def delete_movie(request, movie_id):
    movie = get_object_or_404(Content, id=movie_id, type='movie')
    if request.method == "POST":
        movie.delete()
        return redirect("movies")
    return render(request, "movies/confirm_delete.html", {"movie": movie})

# View all series
def view_series(request):
    all_series = Content.objects.filter(type='series')
    return render(request, 'series/list.html', {'series': all_series})

# View details of a specific series
def view_series_detail(request, series_id):
    series = get_object_or_404(Content, id=series_id, type='series')
    seasons = Season.objects.filter(content=series)
    return render(request, 'series/detail.html', {'series': series, 'seasons': seasons})

# Add a new series
@permission_required('web.add_content', raise_exception=True)
def add_series(request):
    if request.method == "POST":
        form = ContentForm(request.POST)
        if form.is_valid():
            series = form.save()
            return redirect("series")
    else:
        form = ContentForm()
    return render(request, "series/form.html", {"form": form})

# Edit an existing series
@permission_required('web.change_content', raise_exception=True)
def edit_series(request, series_id):
    series = get_object_or_404(Content, id=series_id, type='series')
    if request.method == "POST":
        form = ContentForm(request.POST, instance=series)
        if form.is_valid():
            form.save()
            return redirect("series_detail", series_id=series.id)
    else:
        form = ContentForm(instance=series)
    return render(request, "series/form.html", {"form": form})

# Delete an existing series
@permission_required('web.delete_content', raise_exception=True)
def delete_series(request, series_id):
    series = get_object_or_404(Content, id=series_id, type='series')
    if request.method == "POST":
        series.delete()
        return redirect("series")
    return render(request, "series/confirm_delete.html", {"series": series})

# View details of a specific season
def view_season_detail(request, series_id, season_id):
    series = get_object_or_404(Content, id=series_id, type='series')
    season = get_object_or_404(Season, id=season_id, content=series)
    return render(request, 'series/season_detail.html', {'series': series, 'season': season})

# View all episodes of a specific season
def view_season_episodes(request, series_id, season_id):
    series = get_object_or_404(Content, id=series_id, type='series')
    season = get_object_or_404(Season, id=season_id, content=series)
    episodes = Episode.objects.filter(season=season)
    return render(request, 'series/season_episodes.html', {'series': series, 'season': season, 'episodes': episodes})

# View all content lists if admin or the user's own lists if not admin
def view_content_lists(request):
    if request.user.is_staff:
        all_lists = ContentList.objects.all()
    else:
        all_lists = ContentList.objects.filter(user=request.user)
    return render(request, 'lists/list.html', {'lists': all_lists})

# View details of a specific content list
def view_content_list_detail(request, list_id):
    content_list = get_object_or_404(ContentList, id=list_id)
    return render(request, 'lists/detail.html', {'content_list': content_list})

# Add a new content list
#@permission_required('web.add_contentlist', raise_exception=True)
def add_content_list(request):
    if request.method == "POST":
        form = ContentListForm(request.POST)
        if form.is_valid():
            content_list = form.save(commit=False)
            content_list.user = request.user
            content_list.save()
            selected = form.cleaned_data['movies'] | form.cleaned_data['series']
            content_list.contents.set(selected)
            return redirect("lists")
    else:
        form = ContentListForm()
    return render(request, "lists/form.html", {"form": form})

# Edit an existing content list
#@permission_required('web.change_contentlist', raise_exception=True)
def edit_content_list(request, list_id):
    content_list = get_object_or_404(ContentList, id=list_id)
    if request.method == "POST":
        form = ContentListForm(request.POST, instance=content_list)
        if form.is_valid():
            form.save()
            return redirect("content_list_detail", list_id=content_list.id)
    else:
        form = ContentListForm(instance=content_list)
    return render(request, "lists/form.html", {"form": form})

# Delete an existing content list
#@permission_required('web.delete_contentlist', raise_exception=True)
def delete_content_list(request, list_id):
    content_list = get_object_or_404(ContentList, id=list_id)
    if request.method == "POST":
        content_list.delete()
        return redirect("lists")
    return render(request, "lists/confirm_delete.html", {"content_list": content_list})

