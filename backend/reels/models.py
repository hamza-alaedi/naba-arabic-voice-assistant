from django.db import models
from django.contrib.auth.models import User

class Reel(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE, related_name='reels')
    audio_file = models.FileField(upload_to='reels/')
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"{self.user.username} - {self.audio_file.name}"
