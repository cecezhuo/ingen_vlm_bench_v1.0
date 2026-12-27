# ingen_vlm_bench_v1.0
Vision-language model benchmark research project for InGen Dynamics
# Vision-Language Model Benchmark for Object Recognition

**InGen Dynamics — AI and Deep Learning Research Internship**  
**December 2026**

## Project Overview

This project evaluates vision-language models (VLMs) for recognizing everyday objects in indoor and real-world environments. It investigates zero-shot recognition, few-shot adaptation, image robustness, multilingual labels, and statistical reliability.

The project compares OpenCLIP, Chinese-CLIP, and SigLIP2, with additional adaptation experiments using CoOp and partial fine-tuning.

## Main Findings

- OpenCLIP with an English prompt ensemble achieved 68.1% top-1 accuracy in the broad zero-shot benchmark.
- Text-based initialization substantially outperformed random initialization in the three-class few-shot evaluation.
- At four examples per class, OpenCLIP achieved 100% mean accuracy with text initialization, compared with 42.7% with random initialization.
- Paired statistical tests supported the advantage of text initialization over random initialization in most tested configurations.
- Results on the Aido Rover image set were promising but preliminary because of the small evaluation set.

These findings apply to the evaluated datasets and configurations. They do not establish deployment readiness.

## Repository Structure

```text
ingen_vlm_bench_v1.0/
├── configs/
├── data/
├── deliverables/
├── notebooks/
├── results/
├── src/
├── tests/
├── weekly/
├── README.md
├── DATASHEET.md
├── MODEL_CARD.md
├── NOTICE
├── LICENSE
└── reproduce_all.sh
```

## Benchmark Summary

The benchmark taxonomy defines 36 object classes. The available manifest contains 566 images across three splits:

| Split | Images |
|---|---:|
| Adaptation | 49 |
| Validation | 260 |
| Test | 257 |
| **Total** | **566** |

Only 21 of the 36 taxonomy classes are represented in the available manifest. A separate few-shot experiment focuses on Backpack, Remote control, and Watch.

## Models and Experiments

The project includes:

- OpenCLIP ViT-B/32 with English prompt ensembling
- Chinese-CLIP ViT-B/16 with Mandarin labels
- SigLIP2 base patch-16
- Few-shot text and random initialization comparisons
- CoOp prompt learning
- Partial fine-tuning
- Image-corruption robustness evaluation
- Aido Rover image evaluation
- Paired bootstrap confidence intervals and McNemar tests with Holm–Bonferroni correction

See the notebooks and technical report for experimental details and results.

## Reproduction

The repository includes a validation script:

```bash
bash reproduce_all.sh
```

The script checks the available results archive, prediction completeness, and reconstructed statistical findings.

For environment setup and benchmark rebuilding, see the source scripts and notebook instructions. Access to the original image data and required pretrained model weights may be necessary to rerun the complete experiments.

The validation script does not independently reproduce every training run or every Week 6 prediction.

## Important Limitations

- The broad benchmark contains images from only 21 of the 36 taxonomy classes.
- The few-shot evaluation uses a 30-image test set.
- The five few-shot seeds reuse the same test images.
- The Week 4 model comparison does not isolate architecture, pretraining, and language effects.
- Week 6 per-image predictions and model checkpoints were not recovered for independent reanalysis.
- The Aido Rover evaluation contains 59 images and should be considered preliminary.

## Documentation

- `DATASHEET.md` — dataset composition and collection details.
- `MODEL_CARD.md` — model configurations, intended use, evaluation, and limitations.
- `NOTICE` — third-party attribution and notices.
- `deliverables/` — technical report and supporting figures.
- `notebooks/` — experimental and statistical analysis notebooks.
- `results/` — saved evaluation results and statistical outputs.

## Responsible Use

The results are intended for research and evaluation. They should not be treated as evidence of reliable performance in safety-critical or unrestricted real-world environments without further testing.

## License and Attribution

See `LICENSE` and `NOTICE` for licensing and third-party attribution information.
