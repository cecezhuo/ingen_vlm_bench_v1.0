# Week 6 Ablation and Experiment Comparison

## 1. Experiment Configurations

This table summarizes the main model configurations tested during Week 6.

| Experiment | Model Configuration | Trainable Components | Random Seeds |
|---|---|---|---|
| Zero-Shot Baseline | OpenCLIP ViT-B/32 | None | Not applicable |
| CoOp | 16 learnable context vectors; frozen image encoder | Prompt context vectors | 42, 123, 2026 |
| Partial Fine-Tuning | Final two transformer blocks and a three-class classification head | Final two transformer blocks and classification head | 42, 123, 2026 |
| WiSE-FT-Style Interpolation | Interpolation between pretrained and fine-tuned visual encoder weights | No additional training during interpolation | Seed 42 checkpoint |

## 2. Main Benchmark Comparison

All methods were evaluated on the same 30-image test set.

| Method | Seed | Test Accuracy | Macro-F1 | Test Loss |
|---|---:|---:|---:|---:|
| Zero-Shot Baseline | — | 1.0000 | 1.0000 | 0.002081 |
| CoOp | 42 | 1.0000 | 1.0000 | 0.018212 |
| CoOp | 123 | 1.0000 | 1.0000 | 0.007092 |
| CoOp | 2026 | 1.0000 | 1.0000 | 0.009748 |
| Partial Fine-Tuning | 42 | 1.0000 | 1.0000 | 0.131312 |
| Partial Fine-Tuning | 123 | 1.0000 | 1.0000 | 0.113762 |
| Partial Fine-Tuning | 2026 | 1.0000 | 1.0000 | 0.170857 |

**Observation:** All methods achieved perfect accuracy and macro-F1. Since the zero-shot baseline was already at 100%, neither adaptation method showed an improvement in clean test accuracy.

## 3. Training Seed Comparison

I used three random seeds for both CoOp and partial fine-tuning to check whether the training results were consistent.

| Method | Number of Seeds | Mean Validation Accuracy | Standard Deviation | Mean Best Epoch | Mean Best Validation Loss |
|---|---:|---:|---:|---:|---:|
| CoOp | 3 | 1.0000 | 0.0000 | 22.33 | 0.0066 |
| Partial Fine-Tuning | 3 | 1.0000 | 0.0000 | 50.00 | 0.1593 |

**Observation:** Both methods achieved 100% validation accuracy across all three seeds. However, their validation losses and best checkpoint epochs differed. CoOp reached its best checkpoints at different stages of training, while partial fine-tuning selected epoch 50 for all three runs.

## 4. Corruption Robustness Comparison

The models were tested under five corruption types, each with three severity levels.

| Model | Mean Accuracy | Mean Macro-F1 |
|---|---:|---:|
| Zero-Shot Baseline | 1.0000 | 1.0000 |
| CoOp | 0.9941 | 0.9933 |
| Partial Fine-Tuning | 0.9956 | 0.9966 |

**Observation:** The zero-shot baseline had the highest average accuracy, while partial fine-tuning had the highest average macro-F1. The differences were small, and all three approaches maintained strong performance under the tested corruptions.

## 5. WiSE-FT-Style Interpolation

The interpolation experiment tested different combinations of pretrained and fine-tuned visual encoder weights. The adapted classification head was kept fixed.

| Interpolation Alpha | Test Accuracy | Test Macro-F1 |
|---:|---:|---:|
| 0.0 | 1.0000 | 1.0000 |
| 0.1 | 1.0000 | 1.0000 |
| 0.2 | 1.0000 | 1.0000 |
| 0.3 | 1.0000 | 1.0000 |
| 0.4 | 1.0000 | 1.0000 |
| 0.5 | 1.0000 | 1.0000 |
| 0.6 | 1.0000 | 1.0000 |
| 0.7 | 1.0000 | 1.0000 |
| 0.8 | 1.0000 | 1.0000 |
| 0.9 | 1.0000 | 1.0000 |
| 1.0 | 1.0000 | 1.0000 |

**Observation:** All 11 interpolation settings produced the same test accuracy and macro-F1. No interpolation value showed a measurable advantage on this test set.

Note: Alpha 0.0 represents the pretrained visual encoder with the adapted classification head, not the original zero-shot model. Only the visual encoder weights were interpolated.

## 6. Aido Rover Evaluation

The Aido Rover dataset contained 59 outdoor images.

| Category | Image Count |
|---|---:|
| Backpack | 24 |
| Watch | 29 |
| Remote control | 6 |
| **Total** | **59** |

| Method | Accuracy | Macro-F1 |
|---|---:|---:|
| Zero-Shot Baseline | 1.0000 | 1.0000 |
| Partial Fine-Tuning | 1.0000 | 1.0000 |

CoOp predictions were also generated for all three seeds, but their exact summary metrics are not included here.

**Observation:** The zero-shot baseline and partial fine-tuning both achieved perfect results on this dataset. However, the dataset was small and imbalanced, so these results should be treated as an initial outdoor evaluation.

## 7. Overall Findings

The main findings from the Week 6 experiments were:

- CoOp and partial fine-tuning both maintained 100% accuracy on the main benchmark test set.
- Both methods achieved 100% validation accuracy across all three training seeds.
- The zero-shot baseline performed slightly better in average corruption accuracy, while partial fine-tuning had the highest average corruption macro-F1.
- All WiSE-FT-style interpolation settings achieved identical test results.
- The zero-shot baseline and partial fine-tuning also achieved perfect results on the Aido Rover outdoor dataset.

Overall, the experiments showed that the pretrained model was already performing very well on the current benchmark. The adaptation methods maintained its performance, but the small test set and ceiling effect made it difficult to identify clear improvements.
