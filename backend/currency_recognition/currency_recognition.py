import cv2
import numpy as np
from gtts import gTTS
import os
from BlindsApplications.BlindsApplications import settings

templates = {
    "خمس مئة ليرة سورية   ": cv2.imread(os.path.join(settings.REFERENCE_IMAGES_DIR, "500-Type1-Front.jpg"), cv2.IMREAD_GRAYSCALE),
    "خمس مئة ليرة سورية  ": cv2.imread(os.path.join(settings.REFERENCE_IMAGES_DIR, "500-Type1-Back.jpg"), cv2.IMREAD_GRAYSCALE),
    "خمس مئة ليرة سورية ": cv2.imread(os.path.join(settings.REFERENCE_IMAGES_DIR, "500-Type2-Front.jpg"), cv2.IMREAD_GRAYSCALE),
    "خمس مئة ليرة سورية": cv2.imread(os.path.join(settings.REFERENCE_IMAGES_DIR, "500-Type2-Back.jpg"), cv2.IMREAD_GRAYSCALE),
    "ألف ليرة سورية   ": cv2.imread(os.path.join(settings.REFERENCE_IMAGES_DIR, "1000-Type1-Front.jpg"), cv2.IMREAD_GRAYSCALE),
    "ألف ليرة سورية ": cv2.imread(os.path.join(settings.REFERENCE_IMAGES_DIR, "1000-Type1-Back.jpg"), cv2.IMREAD_GRAYSCALE),
    "ألف ليرة سورية  ": cv2.imread(os.path.join(settings.REFERENCE_IMAGES_DIR, "1000-Type2-Front.jpg"), cv2.IMREAD_GRAYSCALE),
    "الف ليرة سورية": cv2.imread(os.path.join(settings.REFERENCE_IMAGES_DIR, "1000-Type2-Back.jpg"), cv2.IMREAD_GRAYSCALE),
    "ألفان ليرة سورية": cv2.imread(os.path.join(settings.REFERENCE_IMAGES_DIR, "2000-Front.jpg"), cv2.IMREAD_GRAYSCALE),
    "ألفان ليرة  سورية": cv2.imread(os.path.join(settings.REFERENCE_IMAGES_DIR, "2000-Back.jpg"), cv2.IMREAD_GRAYSCALE),
    "خمس آلاف ليرة سورية": cv2.imread(os.path.join(settings.REFERENCE_IMAGES_DIR, "5000-Front.jpg"), cv2.IMREAD_GRAYSCALE),
    "خمس آلاف ليرة سورية ": cv2.imread(os.path.join(settings.REFERENCE_IMAGES_DIR, "5000-Back.jpg"), cv2.IMREAD_GRAYSCALE)
}

input_image = cv2.imread("500-6.jpg", cv2.IMREAD_GRAYSCALE)

sift = cv2.SIFT_create()

# Detect keypoints and descriptors for the input image
keypoints_input, descriptors_input = sift.detectAndCompute(input_image, None)

# Set up the FLANN-based matcher for SIFT
index_params = dict(algorithm=1, trees=5)  # 1 is for FLANN_INDEX_KDTREE
search_params = dict(checks=50)  # How many times to re-check matches
flann = cv2.FlannBasedMatcher(index_params, search_params)


distance_threshold = 0.7  

good_match_counts = {}

# Compare the input image to each template
for money_type, template_image in templates.items():
    # Detect keypoints and descriptors for the template image
    keypoints_template, descriptors_template = sift.detectAndCompute(template_image, None)

    # Match descriptors using KNN matcher with 2 nearest neighbors
    matches = flann.knnMatch(descriptors_input, descriptors_template, k=2)

    # Filter good matches using Lowe's ratio test
    good_matches = []
    for m, n in matches:
        if m.distance < distance_threshold * n.distance:
            good_matches.append(m)
    
    good_match_counts[money_type] = len(good_matches)

best_match = max(good_match_counts, key=good_match_counts.get)
if good_match_counts[best_match] > 7:  
    message = f" {best_match}"
else:
    message = "لم يتم العثور على تطابق"

print(message)

tts = gTTS(message, lang="ar")
audio_file = "output.mp3"
tts.save(audio_file)
os.system(f"start {audio_file}" if os.name == "nt" else f"mpg321 {audio_file}")


if good_match_counts[best_match] > 7:  # only display if a valid match is found
    matching_result = cv2.drawMatches(input_image, keypoints_input, templates[best_match], keypoints_template, good_matches, None)
    cv2.imshow("Best Match", matching_result)
    cv2.waitKey(0)
    cv2.destroyAllWindows()