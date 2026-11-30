# Khota v2 Training and Evaluation

This folder contains the training and evaluation code for Khota v2. The Python modules are in [inference](../inference/), and the checkpoints are in [the weights directory](../inference/weights/).

The YOLO detectors and ResNet-18 classifiers were trained on the reviewed labels. The RF-DETR detector was trained on the final labels (see the [data guide](data/README.md)). Its [saved training configuration](detection/configs/detector_8_rfdetr_med_c3_s42.json) records `seed: null`. The `s42` run name alone does not establish the training seed.

From this directory, use Python 3.11 with PyTorch 2.6.0 and torchvision 0.21.0. Install the remaining dependencies with `python -m pip install -r requirements.txt`.

Team members with access to the original Riyadh photos can place the batches under `data/raw/` in a private workspace and run:

```sh
python data/scripts/05_build_datasets.py
python evaluation/scripts/evaluate.py --weights ../inference/weights --split test --out results/test
```

For RF-DETR training, prepare the subclass labels with `python data/scripts/12_build_yolo_subclasses.py`. Keep training runs and generated evaluation outputs in the private workspace. The evaluation scripts can write per-box predictions and annotated examples. The [GP1 results folder](../results/) contains the aggregate release artifacts.
