#!/usr/bin/env bash
set -euo pipefail

# Reproduce/validate the preserved project results.
# Historical model training is not rerun because original images and
# some model checkpoints are not available in this repository.

cd "$(dirname "$0")"

echo "=========================================="
echo "InGen VLM Benchmark — Results Validation"
echo "=========================================="

python - <<'PY'
from pathlib import Path
import zipfile
import pandas as pd

root = Path(".")
checks = []

def record(name, passed, detail):
    checks.append((name, bool(passed), detail))
    status = "PASS" if passed else "FAIL"
    print(f"[{status}] {name}: {detail}")

# 1. Verify Week 5 archive integrity and prediction completeness.
archive_path = root / "results/week5_results_release.zip"

try:
    with zipfile.ZipFile(archive_path) as archive:
        integrity_ok = archive.testzip() is None
        prediction_name = "week5_fewshot_test_predictions.csv"
        predictions = pd.read_csv(archive.open(prediction_name))

    group_cols = ["model", "initialization", "k", "seed"]
    group_sizes = predictions.groupby(group_cols).size()
    image_counts = predictions.groupby(group_cols)["image_id"].nunique()

    complete = (
        len(predictions) == 3060
        and len(group_sizes) == 102
        and (group_sizes == 30).all()
        and (image_counts == 30).all()
    )

    record(
        "Week 5 archive integrity",
        integrity_ok,
        "ZIP archive passed its integrity check"
    )
    record(
        "Week 5 prediction completeness",
        complete,
        f"{len(group_sizes)} groups; {len(predictions)} predictions; "
        "30 unique test images per group"
    )
except Exception as exc:
    record("Week 5 archive validation", False, str(exc))

# 2. Verify independent Week 5 validation.
validation_path = root / "results/week8_validation/week5_independent_validation.csv"

try:
    validation = pd.read_csv(validation_path)
    validation_ok = (
        len(validation) == 5
        and (validation["result"] == "PASS").all()
    )
    record(
        "Week 5 independent validation",
        validation_ok,
        f"{(validation['result'] == 'PASS').sum()} of "
        f"{len(validation)} checks passed"
    )
except Exception as exc:
    record("Week 5 independent validation", False, str(exc))

# 3. Verify the reconstructed Week 7 findings table.
findings_path = root / "results/week7/week7_unified_findings_table.csv"

try:
    findings = pd.read_csv(findings_path)
    required_columns = {
        "claim",
        "accuracy_difference_pp",
        "bootstrap_95_ci_pp",
        "holm_adjusted_p",
        "mcnemar_significant",
        "verdict",
    }
    findings_ok = (
        len(findings) == 14
        and required_columns.issubset(findings.columns)
        and findings["claim"].notna().all()
    )
    record(
        "Week 7 findings table",
        findings_ok,
        f"{len(findings)} findings; required columns present"
    )
except Exception as exc:
    record("Week 7 findings table", False, str(exc))

print("\n------------------------------------------")
passed_count = sum(passed for _, passed, _ in checks)
print(f"RESULT: {passed_count}/{len(checks)} checks passed")
print("------------------------------------------")

if not all(passed for _, passed, _ in checks):
    raise SystemExit(1)

print(
    "Saved-result validation completed. "
    "This script does not rerun historical model training."
)
PY
