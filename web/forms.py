from django import forms
from .models import Libro, Autor, Categoria
from django.contrib.auth.forms import AuthenticationForm
from django.contrib.auth.forms import UserCreationForm

class LibroForm(forms.ModelForm):
    class Meta:
        model = Libro
        fields = ['titulo', 'autor', 'categorias', 'anio']

class AutorForm(forms.ModelForm):
    class Meta:
        model = Autor
        fields = ['nombre']

class CategoriaForm(forms.ModelForm):
    class Meta:
        model = Categoria
        fields = ['nombre']

class CustomLoginForm(AuthenticationForm):
    error_messages = {
        "invalid_login": "Las credenciales no coinciden con ninguna cuenta.",
        "inactive": "Esta cuenta está desactivada.",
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