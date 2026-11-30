# Khota v2 Training and Evaluation

This folder contains the training and evaluation code for Khota v2. The Python modules are in [inference](../inference/), and the checkpoints are in [the weights directory](../inference/weights/).

The YOLO detectors and ResNet-18 classifiers were trained on the reviewed labels; the RF-DETR detector was trained on the final labels (see [data/README.md](data/README.md)).

From this directory, use Python 3.11 with PyTorch 2.6.0 and torchvision 0.21.0. Install the remaining dependencies with `python -m pip install -r requirements.txt`.

Place the original Riyadh photo batches under `data/raw/` as described in the [data guide](data/README.md), then run:

```sh
python data/scripts/05_build_datasets.py
python evaluation/scripts/evaluate.py --weights ../inference/weights --split test --out results/test
```

For RF-DETR training, prepare the subclass labels with `python data/scripts/12_build_yolo_subclasses.py`. Training outputs belong under `runs/`; generated evaluation reports belong under `results/`.
