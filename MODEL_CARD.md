# Model Card: OpenCLIP ViT-B/32 for Object Recognition

## 1. Model overview

- **Model:** OpenCLIP ViT-B/32
- **Pretrained weights:** `laion2b_s34b_b79k`
- **Embedding dimension:** 512
- **Total parameters:** 151,277,313
- **Primary evaluation:** Image-level classification
- **Primary application:** Three-category Fari Rover object-recognition task

The model uses image and text embeddings to compare an image with candidate
category descriptions. The benchmark evaluated zero-shot classification,
text-initialized few-shot learning, prompt adaptation, and partial fine-tuning.

## 2. Intended use

Intended uses include:
- Research on image-level object classification.
- Comparing vision-language model configurations and prompt strategies.
- Establishing a prototype object-recognition baseline for the Fari Rover.
- Exploring how a small amount of labeled data affects classification.

The model is not validated for safety-critical or fully autonomous decisions.
It should not be used as the sole basis for robot navigation, manipulation,
or decisions that could cause physical harm.

## 3. Recommended baseline configuration

The recommended starting point for the current three-category Fari task is
the OpenCLIP ViT-B/32 zero-shot configuration with the English prompt ensemble.
This is a conservative baseline because the Week 5 and Week 6 experiments
did not establish a reliable improvement over zero-shot performance on the
small evaluation sets.

For confidence estimation, temperature scaling was evaluated with a
validation-fitted temperature of 0.0181. Calibration should be checked again
on representative deployment data before operational use.

## 4. Evaluation results

### Broad benchmark

| Configuration | Top-1 accuracy | Top-5 accuracy | Macro-F1 |
|---|---:|---:|---:|
| OpenCLIP, English prompts | 0.681 | 0.918 | 0.380 |
| OpenCLIP, Mandarin prompts | 0.284 | 0.525 | 0.130 |
| Chinese-CLIP, English labels | 0.584 | 0.802 | 0.299 |
| Chinese-CLIP, Mandarin labels | 0.634 | 0.887 | 0.355 |
| SigLIP2, English prompts | 0.031 | 0.171 | 0.026 |

These results compare complete model-and-prompt configurations. They do not
isolate a causal language effect because architecture and pretraining also
differ between models.

### Fari three-category task

The test set contained 30 images across Backpack, Remote control, and Watch.

| Configuration | Test accuracy |
|---|---:|
| OpenCLIP zero-shot | 100.00% |
| Chinese-CLIP zero-shot | 96.67% |
| OpenCLIP text initialization, k=4 | 100.00% |
| Chinese-CLIP text initialization, k=4 | 97.33% |

The few-shot results are averages across five seeds. The same 30 test images
were evaluated across seeds, so the seed-level results are not independent
samples of 150 different images.

### Adaptation and robustness

Week 6 evaluated CoOp prompt learning and partial fine-tuning. The reported
test accuracy and macro-F1 were 100% for the evaluated configurations.
Corruption experiments also reported high aggregate performance. These
results are preliminary because the main test set contained only 30 images.

The Aido Rover evaluation contained 59 images: 24 Backpack, 6 Remote control,
and 29 Watch. Its class imbalance and small sample size limit generalization
claims.

## 5. Calibration

OpenCLIP temperature scaling used a validation-fitted temperature of 0.0181.
The reported expected calibration error (ECE) decreased from 0.6498 to 0.0903,
with no change in classification accuracy.

This calibration result should not be assumed to hold across languages,
lighting conditions, camera hardware, or deployment environments. Calibration
should be reassessed using representative and independently collected data.

## 6. Known limitations

- The broad benchmark manifest contains 566 records, but the taxonomy defines
  36 classes while 21 class IDs are represented in the manifest.
- The broad benchmark adaptation split contains 49 images from only one class (Remote control); it does not support claims about adaptation across all 21 represented classes.
- The Fari test set contains only 30 images.
- The Aido Rover set contains 59 images and is class-imbalanced.
- High accuracy on these small test sets does not establish real-world reliability.
- The broad benchmark's original image files are not included in this repository.
- Some Week 6 checkpoints and per-image prediction files were not recovered.
- Mandarin and English comparisons are confounded by model architecture and
  pretraining differences.
- The exploratory Mandarin SigLIP2 result used a different evaluation protocol
  and should not be treated as a directly comparable result.
- Classification predicts an image-level category; it does not localize objects
  or establish that an object is safe to approach or manipulate.

## 7. Ethical and responsible-use considerations

- Do not treat model predictions or confidence scores as guarantees.
- Keep a human operator in the loop for physical robot interactions.
- Evaluate performance across relevant objects, environments, lighting,
  viewpoints, and camera conditions before deployment.
- Avoid collecting or retaining identifiable personal information unless
  necessary, authorized, and appropriately protected.
- Preserve dataset attribution and respect source-image licenses.
- Investigate errors and uncertain predictions rather than silently accepting
  incorrect classifications.

## 8. Further evaluation needed

Before deployment, collect a larger, representative Fari-camera dataset;
evaluate per-class and per-condition performance; measure calibration on
held-out deployment-like data; and test object detection or localization if
the robot needs to identify object positions rather than image-level labels.

## 9. Model and experiment provenance

The experiments and reported metrics are documented in the project notebooks
and results directory. Some historical checkpoints and image-level outputs
were unavailable during final validation, so not every experiment can be
reproduced from the current repository alone.
