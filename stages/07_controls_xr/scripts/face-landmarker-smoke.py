"""Check local MediaPipe inference with an approved image. No camera or upload."""

import argparse
import json

import mediapipe as mp
import numpy as np


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("model", help="Path to the pinned Face Landmarker task")
parser.add_argument("image", help="Path to an approved single-face test image")
args = parser.parse_args()

options = mp.tasks.vision.FaceLandmarkerOptions(
    base_options=mp.tasks.BaseOptions(model_asset_path=args.model),
    output_facial_transformation_matrixes=True,
)
with mp.tasks.vision.FaceLandmarker.create_from_options(options) as landmarker:
    result = landmarker.detect(mp.Image.create_from_file(args.image))

if len(result.face_landmarks) != 1 or len(result.facial_transformation_matrixes) != 1:
    raise SystemExit("Expected one set of face landmarks and one transform")

matrix = np.asarray(result.facial_transformation_matrixes[0])
if matrix.shape != (4, 4) or not np.isfinite(matrix).all():
    raise SystemExit("Invalid facial transformation matrix")

print(json.dumps({
    "mediapipe": mp.__version__,
    "faces": len(result.face_landmarks),
    "landmarks": len(result.face_landmarks[0]),
    "poseMatrixShape": list(matrix.shape),
}))
