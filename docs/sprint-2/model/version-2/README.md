# Khota Model v2

Khota v2 detects surface damage and curb ramp issues in sidewalk photos. For each detection, it returns a bounding box, a confidence score, and a severity rating of Low–Medium or High. The pipeline combines eight detectors with six ResNet-18 severity classifiers.

## Results

The model was evaluated on the Riyadh dataset, split by location.

Model configurations and thresholds were selected using the validation set. The test set was evaluated at multiple development milestones, limiting the independence of the reported test results. The results below correspond to the original saved evaluation of v2.

| Metric | Validation (104 photos) | Test (103 photos) |
| --- | ---: | ---: |
| Detection mAP@0.5 | 0.446 | 0.375 |
| Severity macro-F1 on labelled defects | 0.788 | 0.761 |

On the test split, the full pipeline flagged 63 of 71 photos with a labelled defect and 7 of 32 photos without one. The [results index](results/README.md) maps Tables 16–20 and Appendix Tables F.1–F.2 to the saved files. Tables F.3–F.5 are documented in the Release 1 technical report.

## Run locally

Use Python 3.11. With Git LFS installed, run `git lfs pull` from the repository root to download the weights. Install PyTorch and torchvision using the CPU or CUDA instructions in [requirements.txt](inference/requirements.txt). Then run these commands from `version-2/`:

```bash
python -m pip install -r inference/requirements.txt
python inference/predict.py /path/to/photo.jpg
```

The command prints the detections and severity ratings as JSON.

To run the API locally, start it from `version-2/` with `python -m uvicorn khota.api:app --app-dir inference`. Open `http://127.0.0.1:8000/docs` to try the image endpoints, or use `GET /health` to check that the model loaded.
