# serializers.py
from rest_framework import serializers
from django.contrib.auth.models import User
from django.contrib.auth import authenticate
from .models import VoiceProfile
from speech_recognition import Recognizer, AudioFile, UnknownValueError, RequestError
from pydub import AudioSegment
import tempfile
import os
from rest_framework import serializers
from django.contrib.auth.models import User
from .models import VoiceProfile

class VolunteerSignupSerializer(serializers.ModelSerializer):
    password = serializers.CharField(write_only=True)

    class Meta:
        model = User
        fields = ['first_name', 'last_name', 'email', 'password']

    def create(self, validated_data):
        user = User.objects.create_user(
            username=validated_data['email'],  # Use email as the username
            email=validated_data['email'],
            password=validated_data['password'],
            first_name=validated_data['first_name'],
            last_name=validated_data['last_name']
        )
        return user

class VolunteerLoginSerializer(serializers.Serializer):
    email = serializers.EmailField()
    password = serializers.CharField(write_only=True)

    def validate(self, data):
        user = authenticate(username=data['email'], password=data['password'])
        if not user:
            raise serializers.ValidationError("Invalid credentials")
        return user

# class BlindUserSignupSerializer(serializers.ModelSerializer):
#     voice_profile = serializers.FileField()

#     class Meta:
#         model = User
#         fields = ['username', 'voice_profile']

#     def create(self, validated_data):
#         voice_profile = validated_data.pop('voice_profile')
#         user = User.objects.create_user(
#             username=validated_data['username'],
#             password=None  # Blind users don't need a password
#         )
#         VoiceProfile.objects.create(user=user, voice_file=voice_profile)
#         return user

# class BlindUserVoiceLoginSerializer(serializers.Serializer):
#     username = serializers.CharField(max_length=150)
#     voice_profile = serializers.FileField()
