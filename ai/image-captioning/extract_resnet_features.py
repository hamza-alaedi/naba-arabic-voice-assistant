import tensorflow as tf
import numpy as np
import os

def extract_resnet_features(folder, output_file=None):
    model = tf.keras.applications.resnet50.ResNet50(include_top=False, pooling='avg', weights='imagenet')
    features_list = []
    image_names = []
    for f in os.listdir(folder):
        if f.lower().endswith(('.jpg','.jpeg','.png','.bmp')):
            path = os.path.join(folder, f)
            img = tf.keras.preprocessing.image.load_img(path, target_size=(224,224))
            x = tf.keras.preprocessing.image.img_to_array(img)
            x = np.expand_dims(x, axis=0)
            x = tf.keras.applications.resnet50.preprocess_input(x)
            feat = model.predict(x)
            features_list.append(feat[0])
            image_names.append(f)
    features_array = np.array(features_list)
    if output_file:
        np.save(output_file, features_array)
    return features_array, image_names

if __name__ == "__main__":
    folder_path = "images"
    out_file = "resnet_features.npy"
    feats, names = extract_resnet_features(folder_path, out_file)
    print(feats.shape, len(names))
