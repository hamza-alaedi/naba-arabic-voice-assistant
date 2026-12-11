#Views.py
from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework.permissions import AllowAny
from rest_framework import status
from rest_framework_simplejwt.tokens import RefreshToken
from django.contrib.auth.models import User
from .models import VoiceProfile
from .serializers import  VolunteerSignupSerializer, VolunteerLoginSerializer#,BlindUserSignupSerializer,BlindUserVoiceLoginSerializer
# from speech_recognition import Recognizer, AudioFile, UnknownValueError, RequestError
# from pydub import AudioSegment
# import os
# import tempfile

class VolunteerSignupView(APIView):
    permission_classes = [AllowAny]

    def post(self, request):
        serializer = VolunteerSignupSerializer(data=request.data)
        if serializer.is_valid():
            user = serializer.save()
            return Response({"message": "Signup successful"}, status=status.HTTP_201_CREATED)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)

class VolunteerLoginView(APIView):
    permission_classes = []

    def post(self, request):
        serializer = VolunteerLoginSerializer(data=request.data)
        if serializer.is_valid():
            user = serializer.validated_data
            refresh = RefreshToken.for_user(user)
            return Response({
                "access": str(refresh.access_token),
                "refresh": str(refresh)
            })
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)

# class BlindUserSignupView(APIView):
#     permission_classes = [AllowAny]

#     def post(self, request):
#         serializer = BlindUserSignupSerializer(data=request.data)
#         if serializer.is_valid():
#             user = serializer.save()
#             return Response({"message": "Signup successful"}, status=status.HTTP_201_CREATED)
#         return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)


# class BlindUserVoiceLoginView(APIView):
#     permission_classes = [AllowAny]

#     def post(self, request):
#         serializer = BlindUserVoiceLoginSerializer(data=request.data)
#         if serializer.is_valid():
#             username = serializer.validated_data['username']
#             provided_voice_profile = serializer.validated_data['voice_profile']

#             try:
#                 user = User.objects.get(username=username)
#             except User.DoesNotExist:
#                 return Response({"detail": "User not found"}, status=status.HTTP_404_NOT_FOUND)

#             # Save provided voice profile to the database with a logical name
#             logical_name = f"{user.username}_provided_voice_profile.mp3"
#             user.voice_profile.provided_voice_file.save(logical_name, provided_voice_profile)
#             user.voice_profile.save()

#             # Paths to stored and provided voice profiles
#             stored_voice_profile_path = user.voice_profile.voice_file.path
#             provided_voice_profile_path = user.voice_profile.provided_voice_file.path
#             recognizer = Recognizer()

#             # Convert MP3 to WAV
#             try:
#                 provided_wav_path = provided_voice_profile_path.replace(".mp3", ".wav")
#                 AudioSegment.from_file(provided_voice_profile_path, format="mp3").export(provided_wav_path, format="wav")
#             except Exception as e:
#                 return Response({"detail": f"Error converting MP3 to WAV: {e}"}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)

#             try:
#                 # Recognize the voice from stored profile
#                 with AudioFile(stored_voice_profile_path) as source:
#                     stored_audio = recognizer.record(source)
#                 stored_text = recognizer.recognize_google(stored_audio)

#                 # Recognize the voice from provided profile
#                 with AudioFile(provided_wav_path) as source:
#                     provided_audio = recognizer.record(source)
#                 provided_text = recognizer.recognize_google(provided_audio)

#                 # Compare the texts for a match
#                 if stored_text == provided_text:
#                     refresh = RefreshToken.for_user(user)
#                     return Response({
#                         "access": str(refresh.access_token),
#                         "refresh": str(refresh)
#                     }, status=status.HTTP_200_OK)
#                 else:
#                     return Response({"detail": "Voice authentication failed"}, status=status.HTTP_401_UNAUTHORIZED)

#             except (UnknownValueError, RequestError) as e:
#                 return Response({"detail": f"Voice recognition error: {e}"}, status=status.HTTP_400_BAD_REQUEST)

#             finally:
#                 # Clean up the temporary WAV file
#                 if os.path.exists(provided_wav_path):
#                     os.remove(provided_wav_path)

#         return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
