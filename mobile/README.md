# Naba mobile app (Flutter)

A voice-first app with two journeys:

- **Blind user (Arabic):** the camera and voice commands drive everything. Point the camera and ask, and the app reads
  back a description of the scene, the value of a banknote, or an answer to a spoken question.
- **Volunteer:** sign up and log in (English and Arabic screens).

Built with `flutter_bloc` (cubits), `dio` for the API, `camera`, `record`, `speech_to_text`, `flutter_tts`,
and `audioplayers`.

## Run

```bash
flutter pub get
flutter run
```

The API address is in `lib/core/databases/api/end_points.dart` and `lib/feautersِ_arabic/Blinduser/cubit/blind_user_cubit.dart`.
`10.0.2.2:8000` reaches a backend running on the same computer from the Android emulator.
