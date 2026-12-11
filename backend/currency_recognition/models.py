# myapp/models.py
from django.db import models

class UploadedImage(models.Model):
    image = models.ImageField(upload_to='uploads/')
    created_at = models.DateTimeField(auto_now_add=True)
    audio_file = models.FileField(upload_to='audios/', null=True, blank=True)
    recognition_image = models.ImageField(upload_to='recognitions/', null=True, blank=True)

