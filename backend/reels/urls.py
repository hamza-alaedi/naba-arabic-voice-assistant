# urls.py

from django.urls import path
from .views import ReelListCreateView

urlpatterns = [
    path('reel/', ReelListCreateView.as_view(), name='reel'),
]
