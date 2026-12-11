from django.urls import path
from .views import ImageRecognitionAPIView 


urlpatterns = [ 
    path('image-recognition/', ImageRecognitionAPIView.as_view(), name='image-recognition'), 
]
