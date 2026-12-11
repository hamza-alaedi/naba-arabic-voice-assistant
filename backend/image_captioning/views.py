import os
import numpy as np
import pickle
import uuid
from PIL import Image
from django.http import JsonResponse
from django.core.files.storage import default_storage
from django.conf import settings
from rest_framework.decorators import api_view
from tensorflow.keras.applications.xception import Xception
from tensorflow.keras.preprocessing.sequence import pad_sequences
from tensorflow.keras.models import load_model
from googletrans import Translator
from gtts import gTTS

# Paths
BASE_DIR = os.path.dirname(os.path.abspath(__file__))
MODEL_PATH = os.path.join(BASE_DIR, 'models', 'model_15.h5')
TOKENIZER_PATH = os.path.join(BASE_DIR, 'models', 'tokenizer')
UPLOAD_FOLDER = os.path.join(BASE_DIR, 'uploads')
OUTPUT_FOLDER = os.path.join(BASE_DIR, 'output')

# Load models and tokenizer
cnn_model = Xception(include_top=False, pooling='avg')
cap_model = load_model(MODEL_PATH)
with open(TOKENIZER_PATH, 'rb') as handle:
    tokenizer = pickle.load(handle)

# Ensure folders exist
os.makedirs(UPLOAD_FOLDER, exist_ok=True)
os.makedirs(OUTPUT_FOLDER, exist_ok=True)

def img_feature(image_path):
    """Extract features from an image."""
    try:
        img = Image.open(image_path)
        img = img.resize((299, 299))
        img = np.expand_dims(np.array(img) / 127.5 - 1.0, axis=0)
        return cnn_model.predict(img)
    except Exception as e:
        print(f"Error processing image: {e}")
        return None

def get_word(index):
    """Retrieve word from tokenizer index."""
    return tokenizer.index_word.get(index, '')

def generate_caption(img_feature, max_length=35):
    """Generate a caption for the image."""
    output_seq = 'start'
    for _ in range(max_length):
        seq = tokenizer.texts_to_sequences([output_seq])[0]
        seq = pad_sequences([seq], maxlen=max_length)
        pred = cap_model.predict([img_feature, seq])
        word = get_word(np.argmax(pred))
        if word == 'end':
            break
        output_seq += ' ' + word
    return output_seq[6:]

def translate_text(text, dest_lang="ar"):
    """Translate text to Arabic."""
    return Translator().translate(text, dest=dest_lang).text

def text_to_speech(text):
    """Convert text to speech and save it as an audio file."""
    audio_filename = f"{uuid.uuid4()}.mp3"
    audio_path = os.path.join(OUTPUT_FOLDER, audio_filename)
    tts = gTTS(text, lang="ar")
    tts.save(audio_path)
    return audio_filename

@api_view(['POST'])
def caption_image(request):
    """API endpoint for image captioning."""
    if 'image' not in request.FILES:
        return JsonResponse({'error': 'No image provided'}, status=400)

    image = request.FILES['image']
    
    # Save uploaded image
    image_filename = f"{uuid.uuid4()}.jpg"
    image_path = os.path.join(UPLOAD_FOLDER, image_filename)
    with default_storage.open(image_path, 'wb+') as destination:
        for chunk in image.chunks():
            destination.write(chunk)

    # Process the image
    img_feat = img_feature(image_path)
    if img_feat is None:
        return JsonResponse({'error': 'Invalid image'}, status=400)

    # Generate captions
    caption = generate_caption(img_feat)
    translated_caption = translate_text(caption)

    # Generate audio
    audio_filename = text_to_speech(translated_caption)
    audio_url = f"{settings.MEDIA_URL}output/{audio_filename}"

    return JsonResponse({
        'caption': caption,
        'translated_caption': translated_caption,
        'audio_url': request.build_absolute_uri(audio_url)
    })
