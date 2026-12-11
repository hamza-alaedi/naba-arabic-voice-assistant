# Naba backend (Django REST Framework)

| Endpoint | App | What it does |
|---|---|---|
| `POST /api/image-recognition/` | `currency_recognition` | recognises a Syrian banknote from a photo (SIFT features, FLANN matching, Lowe ratio 0.7, more than 7 good matches) and returns the value as Arabic speech |
| `POST /api/caption/caption/` | `image_captioning` | describes a photo: Xception features → LSTM caption model → Arabic translation → speech (gTTS) |
| `GET/POST /api/reels/reel/` | `reels` | stores audio recordings linked to a user account (used by the app's spoken-question screen) |
| `POST /api/users/volunteer/signup/`, `.../login/` | `users` | volunteer accounts with JWT (SimpleJWT) |

## Run locally

```bash
python -m venv .venv && .venv/Scripts/activate      # or source .venv/bin/activate
pip install django djangorestframework djangorestframework-simplejwt django-extensions tensorflow pillow opencv-python googletrans==4.0.0-rc1 gtts
set DJANGO_SECRET_KEY=your-own-key                # export on macOS/Linux
python manage.py migrate
python manage.py runserver 0.0.0.0:8000
```

The captioning model (`model_15.h5`) and tokenizer go in `image_captioning/models/` (the model is attached to the
repository's Releases). Banknote reference scans go in `currency_recognition/reference_images/` (see the note there).
