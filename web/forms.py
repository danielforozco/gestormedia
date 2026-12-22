from django import forms
from django.contrib.auth.forms import AuthenticationForm, UserCreationForm
from .models import Genre, Actor, Content, Season, Episode, ContentList

class GenreForm(forms.ModelForm):
    class Meta:
        model = Genre
        fields = ['name']
        labels = {
            'name': 'Nombre del género',
        }
        widgets = {
            'name': forms.TextInput(attrs={'placeholder': 'e.g., Action, Comedy, Drama'}),
        }

class ActorForm(forms.ModelForm):
    class Meta:
        model = Actor
        fields = ['name', 'birth_date', 'nationality']
        labels = {
            'name': 'Nombre del actor',
            'birth_date': 'Fecha de nacimiento',
            'nationality': 'Nacionalidad',
        }
        widgets = {
            'name': forms.TextInput(attrs={'placeholder': 'e.g., Robert Downey Jr.'}),
            'birth_date': forms.DateInput(attrs={'type': 'date'}),
            'nationality': forms.TextInput(attrs={'placeholder': 'e.g., American'}),
        }  

class ContentForm(forms.ModelForm):
    class Meta:
        model = Content
        fields = ['title', 'description', 'release_date', 'duration', 'type', 'genres', 'actors']
        labels = {
            'title': 'Título',
            'description': 'Descripción',
            'release_date': 'Fecha de lanzamiento',
            'duration': 'Duración (en minutos)',
            'type': 'Tipo de contenido',
            'genres': 'Géneros',
            'actors': 'Actores',
        }
        widgets = {
            'title': forms.TextInput(attrs={'placeholder': 'e.g., Inception'}),
            'description': forms.Textarea(attrs={'placeholder': 'Brief description of the content'}),
            'release_date': forms.DateInput(attrs={'type': 'date'}),
            'duration': forms.NumberInput(attrs={'placeholder': 'Duration in minutes'}),
            'type': forms.Select(),
            'genres': forms.SelectMultiple(),
            'actors': forms.SelectMultiple(),
        }

class SeasonForm(forms.ModelForm):
    class Meta:
        model = Season
        fields = ['content', 'title', 'description', 'release_date', 'duration', 'season_number']
        labels = {
            'content': 'Contenido',
            'title': 'Título',
            'description': 'Descripción',
            'release_date': 'Fecha de lanzamiento',
            'duration': 'Duración (en minutos)',
            'season_number': 'Número de temporada',
        }
        widgets = {
            'content': forms.Select(),
            'title': forms.TextInput(attrs={'placeholder': 'e.g., Season 1'}),
            'description': forms.Textarea(attrs={'placeholder': 'Brief description of the season'}),
            'release_date': forms.DateInput(attrs={'type': 'date'}),
            'duration': forms.NumberInput(attrs={'placeholder': 'Duration in minutes'}),
            'season_number': forms.NumberInput(attrs={'placeholder': 'Season number'}),
        }

class EpisodeForm(forms.ModelForm):
    class Meta:
        model = Episode
        fields = ['season', 'episode_number', 'title', 'description', 'release_date', 'duration']
        labels = {
            'season': 'Temporada',
            'episode_number': 'Número de episodio',
            'title': 'Título',
            'description': 'Descripción',
            'release_date': 'Fecha de lanzamiento',
            'duration': 'Duración (en minutos)',
        }
        widgets = {
            'title': forms.TextInput(attrs={'placeholder': 'e.g., Episode 1'}),
            'description': forms.Textarea(attrs={'placeholder': 'Brief description of the episode'}),
            'release_date': forms.DateInput(attrs={'type': 'date'}),
            'duration': forms.NumberInput(attrs={'placeholder': 'Duration in minutes'}),
            'episode_number': forms.NumberInput(attrs={'placeholder': 'Episode number'}),
        }

class ContentListForm(forms.ModelForm):
    movies = forms.ModelMultipleChoiceField(
        queryset=Content.objects.filter(type='movie'),
        required=False,
        label='Películas',
        widget=forms.SelectMultiple(),
    )
    series = forms.ModelMultipleChoiceField(
        queryset=Content.objects.filter(type='series'),
        required=False,
        label='Series',
        widget=forms.SelectMultiple(),
    )

    class Meta:
        model = ContentList
        fields = ['name', 'description']
        labels = {
            'name': 'Nombre de la lista',
            'description': 'Descripción de la lista',
        }
        widgets = {
            'name': forms.TextInput(attrs={'placeholder': 'e.g., My Favorite Movies'}),
            'description': forms.Textarea(attrs={'placeholder': 'Brief description of the list'}),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        if self.instance and not self.instance._state.adding:
            self.fields['movies'].initial = self.instance.contents.filter(type='movie')
            self.fields['series'].initial = self.instance.contents.filter(type='series')

    def save(self, commit=True):
        content_list = super().save(commit=commit)
        if commit:
            selected = self.cleaned_data['movies'] | self.cleaned_data['series']
            content_list.contents.set(selected)
        return content_list


class CustomLoginForm(AuthenticationForm):
    error_messages = {
        "invalid_login": "Las credenciales no coinciden con ninguna cuenta.",
        "inactive": "Esta cuenta está desactivada.",
    }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields["username"].error_messages = {
            "required": "Debes ingresar tu nombre de usuario.",
        }
        self.fields["password"].error_messages = {
            "required": "Debes ingresar tu contraseña.",
        }

class CustomRegistroForm(UserCreationForm):
    error_messages = {
        "password_mismatch": "Las contraseñas que escribiste no son iguales.",
    }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields["username"].error_messages = {
            "unique": "Ese nombre de usuario ya está ocupado.",
            "required": "Debes elegir un nombre de usuario.",
        }