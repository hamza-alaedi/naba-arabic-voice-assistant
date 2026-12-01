# Evaluation (from the project report, Feb 2025)

## Image captioning — Flickr8k, 80/20 image split

| Tokenizer | BLEU-1 | BLEU-2 | BLEU-3 | BLEU-4 | CIDEr | BERTScore P / R / F1 |
|---|---|---|---|---|---|---|
| Keras default | 42 | 24 | 17 | 9 | 0.98 | 0.62 / 0.59 / 0.60 |
| **BERT** | **45** | **27** | **19** | **11** | **1.12** | **0.66 / 0.63 / 0.64** |
| T5 | 44 | 26 | 18 | 10 | 1.05 | 0.65 / 0.62 / 0.63 |

Model: Xception image encoder (ImageNet, 2,048-d features) → dense 256; caption embedding 256 → LSTM 256; merged →
dense 256 → softmax over the vocabulary. 4.86M trainable parameters. Checkpoints saved after each training pass
(`model_0` … `model_15`); `model_15` is the deployed model.

## Visual question answering — VQAv2 subset

| Model | BLEU | ROUGE | Precision | Recall | F1 |
|---|---|---|---|---|---|
| **PaliGemma** | **0.35** | **0.41** | **0.81** | **0.70** | **0.75** |
| SmolVLM | 0.021 | 0.025 | 0.75 | 0.70 | 0.70 |
| BLIP | 0.30 | 0.264 | 0.645 | 0.704 | 0.659 |

PaliGemma overall accuracy: **87%**. Fine-tuning used LoRA (rank 8 on the attention and MLP projections, about 0.4%
of the parameters trainable) with the vision tower frozen.

## Banknote recognition — 6 Syrian denominations, 331 test images

SIFT keypoints with FLANN matching against reference images; ORB with brute-force matching as a comparison.
Overall accuracy **93.2%**. The banknote dataset was photographed by the team.
