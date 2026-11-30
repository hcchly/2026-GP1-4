# Sprint 2

**Dates:** 26 Oct – 19 Nov 2026
**Code snapshot:** tag [`sprint-2`](https://github.com/hcchly/2026-GP1-4/tree/sprint-2) points to the 14 Nov 2026 commit. The final Release 1 model and its evaluation artifacts were added later on the main branch.

## Delivered in the app

- Submit a pedestrian infrastructure report in three steps: photo, location, review
- My Reports: track the status of submitted reports
- Map of submitted reports (OpenStreetMap)
- Cloud Function that keeps the map data up to date

## Other Sprint 2 work

- Targeted data collection in Riyadh
- PIQS criteria and weights reviewed and refined
- Issue-detection and severity-classification models trained and evaluated

## Release 1 model integration

The Release 1 analysis Cloud Function sends each new report image to the AI model and stores its results. The app displays the detected issue class and severity in the report details and on the map.

The Version 2 model detects Surface Damage and Curb Ramp Issues in sidewalk photos and rates each detection Low–Medium or High. It combines eight detectors (seven YOLO models and one RF-DETR model) with six ResNet-18 severity classifiers, with a detection threshold of 0.15 and a High-severity threshold of 0.29.

- Test results: detection mAP@0.5 of 0.375 and severity macro-F1 of 0.761 on labelled defects
- Feasibility experiments on RDD2022 and Project Sidewalk: [notebooks](model/notebooks/)

Code, weights, and instructions to run the model are in [model](model/).
