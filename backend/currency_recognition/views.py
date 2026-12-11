# views.py

from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework.permissions import IsAuthenticated
from rest_framework import status

import cv2
import numpy as np
from gtts import gTTS
import os

from django.conf import settings
from .models import UploadedImage
from .serializers import UploadedImageSerializer


def load_image(image_path):
    if not os.path.exists(image_path):
        print(f"File does not exist: {image_path}")
        return None
    return cv2.imread(image_path, cv2.IMREAD_GRAYSCALE)

reference_images_path = os.path.join(settings.BASE_DIR, 'currency_recognition', 'reference_images')

templates = {
    "خمس مئة ليرة سورية   ": load_image(os.path.join(reference_images_path, "500-Type1-Front.jpg")),
    "خمس مئة ليرة سورية  ": load_image(os.path.join(reference_images_path, "500-Type1-Back.jpg")),
    "خمس مئة ليرة سورية ": load_image(os.path.join(reference_images_path, "500-Type2-Front.jpg")),
    "خمس مئة ليرة سورية": load_image(os.path.join(reference_images_path, "500-Type2-Back.jpg")),
    "ألف ليرة سورية   ": load_image(os.path.join(reference_images_path, "1000-Type1-Front.jpg")),
    "ألف ليرة سورية ": load_image(os.path.join(reference_images_path, "1000-Type1-Back.jpg")),
    "ألف ليرة سورية  ": load_image(os.path.join(reference_images_path, "1000-Type2-Front.jpg")),
    "الف ليرة سورية": load_image(os.path.join(reference_images_path, "1000-Type2-Back.jpg")),
    "ألفان ليرة سورية": load_image(os.path.join(reference_images_path, "2000-Front.jpg")),
    "ألفان ليرة  سورية": load_image(os.path.join(reference_images_path, "2000-Back.jpg")),
    "خمس آلاف ليرة سورية": load_image(os.path.join(reference_images_path, "5000-Front.jpg")),
    "خمس آلاف ليرة سورية ": load_image(os.path.join(reference_images_path, "5000-Back.jpg"))
}

class ImageRecognitionAPIView(APIView):
    # permission_classes = [IsAuthenticated]  # Ensure only authenticated users can access this view

    def delete_old_images(self):
        images = UploadedImage.objects.all().order_by('created_at')
        if images.count() >= 2:
            # Delete the oldest image records
            for image in images[:images.count() - 1]:
                # Delete image file
                image_path = image.image.path
                if os.path.exists(image_path):
                    os.remove(image_path)

                # Delete audio file if it exists
                if image.audio_file:
                    audio_path = image.audio_file.path
                    if os.path.exists(audio_path):
                        os.remove(audio_path)

                # Delete recognition image if it exists
                if image.recognition_image:
                    recognition_path = image.recognition_image.path
                    if os.path.exists(recognition_path):
                        os.remove(recognition_path)

                if image.image:
                    upload_path = image.image.path
                    if os.path.exists(upload_path):
                        os.remove(upload_path)

                # Delete the database record
                image.delete()

    def post(self, request, format=None):
        serializer = UploadedImageSerializer(data=request.data)
        if serializer.is_valid():
            image_instance = serializer.save()
            image_path = image_instance.image.path

            self.delete_old_images()

            input_image = cv2.imread(image_path, cv2.IMREAD_GRAYSCALE)
            if input_image is None:
                return Response({"error": "Failed to load input image."}, status=status.HTTP_400_BAD_REQUEST)
            
            sift = cv2.SIFT_create()
            keypoints_input, descriptors_input = sift.detectAndCompute(input_image, None)
            if descriptors_input is None:
                return Response({"error": "Failed to compute descriptors for input image."}, status=status.HTTP_400_BAD_REQUEST)

            print(f"Detected {len(keypoints_input)} keypoints in input image.")

            index_params = dict(algorithm=1, trees=5)
            search_params = dict(checks=50)
            flann = cv2.FlannBasedMatcher(index_params, search_params)
            distance_threshold = 0.7
            good_match_counts = {}

            for money_type, template_image in templates.items():
                if template_image is None:
                    print(f"Failed to load template image for {money_type}.")
                    continue
                
                keypoints_template, descriptors_template = sift.detectAndCompute(template_image, None)
                if descriptors_template is None:
                    print(f"Failed to compute descriptors for template image {money_type}.")
                    continue
                
                print(f"Detected {len(keypoints_template)} keypoints in template image {money_type}.")

                matches = flann.knnMatch(descriptors_input, descriptors_template, k=2)
                good_matches = [m for m, n in matches if m.distance < distance_threshold * n.distance]
                good_match_counts[money_type] = len(good_matches)

                print(f"Good matches for {money_type}: {len(good_matches)}")

            if not good_match_counts:
                return Response({"message": "No matches found."}, status=status.HTTP_200_OK)

            best_match = max(good_match_counts, key=good_match_counts.get)
            if good_match_counts[best_match] > 7:
                message = f" {best_match}"
            else:
                message = "لم يتم العثور على تطابق"

            tts = gTTS(message, lang="ar")

            # Ensure the directories for saving audio and recognition images exist
            audio_dir = os.path.join(settings.MEDIA_ROOT, 'audios')
            recognition_dir = os.path.join(settings.MEDIA_ROOT, 'recognitions')
            os.makedirs(audio_dir, exist_ok=True)
            os.makedirs(recognition_dir, exist_ok=True)

            audio_file_path = os.path.join(audio_dir, f"{image_instance.id}.mp3")
            tts.save(audio_file_path)

            # Save the audio file path to the database
            image_instance.audio_file.name = f'audios/{image_instance.id}.mp3'
            
            recognition_image_path = os.path.join(recognition_dir, f"{image_instance.id}.jpg")
            if good_match_counts[best_match] > 7:
                matching_result = cv2.drawMatches(input_image, keypoints_input, templates[best_match], keypoints_template, good_matches, None)
                cv2.imwrite(recognition_image_path, matching_result)
                image_instance.recognition_image.name = f'recognitions/{image_instance.id}.jpg'

            image_instance.save()

            response_data = {
                "message": message,
                "audio_file_path": image_instance.audio_file.url,
                "recognition_image_path": image_instance.recognition_image.url if image_instance.recognition_image else None,
            }

            return Response(response_data, status=status.HTTP_200_OK)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
