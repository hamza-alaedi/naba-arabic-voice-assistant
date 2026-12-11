#urls.py
from django.urls import path
from .views import VolunteerSignupView, VolunteerLoginView#, BlindUserSignupView, BlindUserVoiceLoginView
from django.conf import settings
from django.conf.urls.static import static

urlpatterns = [
    path('volunteer/signup/', VolunteerSignupView.as_view(), name='volunteer_signup'),
    path('volunteer/login/', VolunteerLoginView.as_view(), name='volunteer_login'),
    # path('blind_user/signup/', BlindUserSignupView.as_view(), name='blind_user_signup'),
    # path('blind_user/voice_login/', BlindUserVoiceLoginView.as_view(), name='blind_user_voice_login'),
]


urlpatterns += static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)
