# models.py

from django.db import models
from django.contrib.auth.models import User

class VoiceProfile(models.Model):
    user = models.OneToOneField(User, on_delete=models.CASCADE, related_name='voice_profile')
    voice_file = models.FileField(upload_to='voice_profiles/')
    provided_voice_file = models.FileField(upload_to='provided_voice_profiles/', null=True, blank=True)

    def save(self, *args, **kwargs):
        if self.pk is not None:  # Check if the instance is being updated
            original = VoiceProfile.objects.get(pk=self.pk)
            if self.voice_file and original.voice_file != self.voice_file:
                self.voice_file.name = f"{self.user.username}_voice_profile.mp3"
            if self.provided_voice_file and original.provided_voice_file != self.provided_voice_file:
                self.provided_voice_file.name = f"{self.user.username}_provided_voice_profile.mp3"
        super(VoiceProfile, self).save(*args, **kwargs)
