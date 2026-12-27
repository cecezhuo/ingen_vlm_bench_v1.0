# Dataset Datasheet

## 1. Dataset overview

This dataset was assembled for research on vision-language model recognition of everyday objects. It uses image metadata from Open Images and a project-defined bilingual taxonomy.

The taxonomy defines 36 object classes. The current 566-image manifest represents 21 of those classes. These counts describe different things and should not be conflated.

## 2. Data sources

- Primary source: Open Images.
- Recorded license: Creative Commons Attribution 2.0 (CC BY 2.0).
- The manifest preserves image IDs, source URLs, author attribution, and license information.
- Original image files are not distributed in this repository.

## 3. Dataset composition

| Property | Count or description |
|---|---:|
| Manifest records | 566 |
| Taxonomy classes | 36 |
| Classes represented in manifest | 21 |
| Adaptation split | 49 images; all Remote control (P06) |
| Validation split | 260 images across 21 represented classes |
| Test split | 257 images across 21 represented classes |

All 566 manifest records list Open Images as their source and CC BY 2.0 as their recorded license.

## 4. Taxonomy

The taxonomy includes English and Mandarin class names, synonyms, visual definitions, and labeling notes. The labeling notes provide guidance for distinguishing visually similar categories and avoiding unsupported inferences.

The 21 class IDs represented in the current manifest are:

`F01`, `F03`, `F04`, `F05`, `F06`, `F07`, `F09`, `F10`, `K01`, `K03`, `K04`, `K06`, `K07`, `K08`, `K09`, `P02`, `P06`, `P07`, `P08`, `P09`, and `P10`.

The full taxonomy is in `data/label_taxonomy.csv`.

## 5. Data collection and processing

Images were selected from Open Images and recorded in a manifest. Each record includes an image identifier, source, license, author, source URL, class IDs, English labels, original Open Images split, visual-condition metadata, and benchmark split.

The benchmark rebuild script uses the manifest to request missing images from Open Images. Image availability depends on the external source and network conditions.

## 6. Splits

The manifest assigns records to adaptation, validation, and test splits. The split metadata and test split hash are included in the data directory.

The broad benchmark adaptation split contains 49 Open Images training examples, all labeled Remote control (P06); it does not provide adaptation examples for all 21 represented classes. Validation contains 260 images across 21 classes and is intended for model and prompt selection. The 257-image test split covers 21 classes and is intended for final evaluation, not iterative tuning.

## 7. Metadata and missingness

The following core metadata fields have no missing values in the current manifest: image ID, source, license, author, source URL, class IDs, English labels, and benchmark split.

Lighting, clutter, and viewpoint are included as metadata fields, but some entries are recorded as unknown. These fields should not be assumed to provide complete coverage of visual conditions.

## 8. Intended uses

- Research on image-level object recognition with vision-language models.
- Evaluation of prompt-based recognition across English and Mandarin label configurations.
- Controlled experimentation on few-shot adaptation and model robustness.
- Development of a small object-recognition prototype for further Fari Rover evaluation.

## 9. Out-of-scope uses

- Safety-critical autonomous navigation or manipulation without additional validation.
- Identity recognition, surveillance, or inference of personal attributes.
- Claims of broad real-world object-recognition reliability based only on this benchmark.
- Treating image-level classification as equivalent to object detection or localization.

## 10. Known limitations

- Only 21 of the 36 taxonomy classes appear in the current manifest.
- The dataset contains 566 records: 49 adaptation images from one class, 260 validation images across 21 classes, and 257 test images across 21 classes.
- Some visual-condition metadata is unknown or incomplete.
- The images are drawn from an external dataset and may not represent the camera, lighting, viewpoints, or environments encountered by a deployed rover.
- Image files are not included in this repository, so rebuilding depends on external availability.
- The separate Fari three-class adaptation dataset should not be confused with the broad 36-class taxonomy.

## 11. Licensing and attribution

The manifest records CC BY 2.0 for all 566 image records. Users must preserve the relevant attribution and comply with the source license when retrieving or redistributing images. The repository's code license does not replace or extend image licenses.

## 12. Maintenance

Any future additions should record source, license, author, source URL, class labels, split assignment, and relevant visual-condition metadata. Split changes should be documented and the split hash regenerated.
