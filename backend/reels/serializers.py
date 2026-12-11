# serializers.py

from rest_framework import serializers
from .models import Reel

class ReelSerializer(serializers.ModelSerializer):
    user = serializers.ReadOnlyField(source='user.username')

    class Meta:
        model = Reel
        fields = ['id', 'user', 'audio_file', 'created_at']
