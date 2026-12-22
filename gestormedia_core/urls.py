"""
URL configuration for gestormedia_core project.

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/6.1/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from web import views
from django.contrib import admin
from django.urls import path
from web.forms import CustomLoginForm
from django.contrib.auth import views as auth_views

urlpatterns = [
    path('admin/', admin.site.urls),

    path('', views.home, name='web'),

    path("register/", views.register, name="register"),
    path(
        "login/",
        auth_views.LoginView.as_view(
            template_name="registration/login.html",
            authentication_form=CustomLoginForm,
        ),
        name="login",),

    path("logout/", auth_views.LogoutView.as_view(), name="logout"),

    path("movies/", views.view_movies, name="movies"),
    path("movie/add/", views.add_movie, name="add_movie"),
    path("movie/<str:movie_id>/", views.view_movie_detail, name="movie_detail"),
    path("movie/<str:movie_id>/edit/", views.edit_movie, name="edit_movie"),
    path("movie/<str:movie_id>/delete/", views.delete_movie, name="delete_movie"),

    path("series/", views.view_series, name="series"),
    path("series/add/", views.add_series, name="add_series"),
    path("series/<str:series_id>/", views.view_series_detail, name="series_detail"),
    path("series/<str:series_id>/edit/", views.edit_series, name="edit_series"),
    path("series/<str:series_id>/delete/", views.delete_series, name="delete_series"),
    path("series/<str:series_id>/season/<str:season_id>/", views.view_season_detail, name="season_detail"),
    path("series/<str:series_id>/season/<str:season_id>/episodes/", views.view_season_episodes, name="season_episodes"),

    path("lists/", views.view_content_lists, name="lists"),
    path("lists/add/", views.add_content_list, name="add_content_list"),
    path("lists/<str:list_id>/", views.view_content_list_detail, name="content_list_detail"),
    path("lists/<str:list_id>/edit/", views.edit_content_list, name="edit_content_list"),
    path("lists/<str:list_id>/delete/", views.delete_content_list, name="delete_content_list"),
]
