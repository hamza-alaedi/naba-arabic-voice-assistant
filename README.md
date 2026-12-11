# Naba — an Arabic voice assistant for blind and visually impaired people

**Case study** · university junior project · Oct 2024 – Feb 2025 · graded **94/100** · 4-person team — I led all the
AI components (image captioning, visual question answering, banknote recognition and the speech pipeline)

Naba lets a blind user point the phone camera and **hear, in Arabic**, what is in front of them — and ask a spoken
question about it. Three features, one voice-first app:

| Feature | What the user does | What they hear |
|---|---|---|
| **Describe the scene** | takes a photo | a spoken Arabic description of the image |
| **Ask about it** | takes a photo and asks a question aloud in Arabic | a spoken Arabic answer |
| **Read the banknote** | photographs a Syrian banknote | its denomination |

---

## Why

The target users were Arab blind and visually impaired people who find phones and unfamiliar surroundings hard to
navigate. Every interaction had to work by voice alone, in Arabic: no reading, no fine tapping.

## How it works

```mermaid
flowchart LR
  subgraph Phone["Flutter app"]
    CAM[Camera] --> REQ
    MIC[Microphone<br/>Arabic question] --> REQ[Request]
    SPK[Speaker]
  end
  REQ --> API[Django REST API<br/>JWT auth]
  API --> CAP[Image captioning<br/>Xception + LSTM decoder]
  API --> VQA[Visual question answering<br/>PaliGemma]
  API --> CUR[Banknote recognition<br/>SIFT / ORB matching]
  MIC -.-> STT[Arabic speech to text]
  STT --> VQA
  CAP & VQA & CUR --> TR[Arabic text] --> TTS[Arabic speech] --> SPK
```

- **Image captioning.** An encoder–decoder model: a pretrained Xception network turns the image into a 2,048-number
  feature vector, and an LSTM language model trained on Flickr8k generates the caption word by word; the caption is
  then translated into Arabic and spoken. Three tokenizer set-ups were compared (Keras default, BERT, T5).
- **Visual question answering.** PaliGemma (a 3B vision-language model) fine-tuned for question answering on VQAv2,
  compared against SmolVLM and BLIP. The user's Arabic question is transcribed, answered, and the answer spoken back.
- **Banknote recognition.** Classical computer vision — SIFT and ORB keypoints matched against reference images of
  six Syrian denominations — on a banknote dataset the team photographed from scratch.
- **Speech.** Arabic speech-to-text for questions and Arabic text-to-speech for every answer.
- **App and backend.** A Flutter app (camera, recorder, speech plugins) calls a Django REST Framework backend with JWT
  authentication that runs the models and returns audio.

## Results (from the project report)

| Component | Result |
|---|---|
| Image captioning (best set-up, BERT tokenizer) | BLEU-1/2/3/4 **45 / 27 / 19 / 11**, CIDEr **1.12**, BERTScore F1 **0.64** |
| Image captioning (Keras tokenizer / T5 tokenizer) | BLEU-4 9 / 10, CIDEr 0.98 / 1.05 |
| Visual question answering (PaliGemma) | overall accuracy **87%**; precision / recall / F1 0.81 / 0.70 / 0.75 — ahead of SmolVLM and BLIP |
| Banknote recognition | **93.2%** overall on 331 test images across 6 denominations |

## What I learned

- **Evaluate early, and evaluate the deployed model.** Comparing three tokenizers only meant something because the
  same metrics (BLEU, CIDEr, BERTScore) were applied to all of them.
- **A small model you can ship beats a large one you cannot.** The captioning model is under 60 MB; the VQA model is
  several gigabytes and drove most of the deployment effort.
- **Voice-first is a design constraint, not a feature.** Every error message, wait and result had to make sense when
  heard, not read.

## Repository

- [`ai/image-captioning/`](ai/image-captioning) — training and inference notebooks.
- [`ai/vqa/`](ai/vqa) — PaliGemma fine-tuning and the Arabic speech-to-answer inference notebook; [`ai/vqa/experiments/`](ai/vqa/experiments) holds the BLIP and SmolVLM runs it was compared with.
- [`ai/banknote-recognition/`](ai/banknote-recognition) — SIFT and ORB classification and testing notebooks.
- [`ai/speech/`](ai/speech) — Arabic speech-to-text and text-to-speech experiments.
- [`backend/`](backend) — the Django REST Framework API: banknote recognition, image captioning, volunteer accounts (JWT) and audio recordings.
- [`mobile/`](mobile) — the Flutter app: the blind-user voice journey in Arabic and the volunteer journey.
- [`docs/evaluation.md`](docs/evaluation.md) — the full evaluation tables and model details.
- Model weights (`model_15.h5`, the deployed captioning model) are attached to the repository's **Releases**.
- Datasets are not included: Flickr8k and VQAv2 are available from their original sources.

---

Hamza Alaedi · [LinkedIn](https://www.linkedin.com/in/hamza-alaedi) · [GitHub](https://github.com/hamza-alaedi)
