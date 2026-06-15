#!/usr/bin/env bash

set -euo pipefail

#VIDEO=${VIDEO:/home/a100/Desktop/lxl/0/mmaction2/vidoe/inputs/2.mp4}
#OUT=${OUT:/home/a100/Desktop/lxl/0/mmaction2/vidoe/ouuts/2.mp4}
# 输入视频
VIDEO=${VIDEO:-/home/a100/Desktop/lxl/0/mmaction2/vidoe/inputs/1-5.mp4}
# 截取输入文件名，自动作为输出名
VIDEO_FILENAME=$(basename "$VIDEO")
# 输出视频（自动跟随输入命名）
OUT=${OUT:-/home/a100/Desktop/lxl/0/mmaction2/vidoe/outputs/$VIDEO_FILENAME}
CONFIG=${CONFIG:-configs/detection/slowfast/slowfast_kinetics400-pretrained-r50_8xb16-4x16x1-20e_ava21-rgb-6.14.py}
#CHECKPOINT=${CHECKPOINT:-work_dirs/slowfast_4class_a100/best_mAP_epoch_12.pth}
CHECKPOINT="/home/a100/Desktop/lxl/0/mmaction2/work_dirs/slowfast_4class_a100/best_mAP_overall_epoch_12.pth"
DET_CONFIG=${DET_CONFIG:-demo/demo_configs/faster-rcnn_r50_fpn_2x_coco_infer.py}
DET_CHECKPOINT=${DET_CHECKPOINT:-https://download.openmmlab.com/mmdetection/v2.0/faster_rcnn/faster_rcnn_r50_fpn_2x_coco/faster_rcnn_r50_fpn_2x_coco_bbox_mAP-0.384_20200504_210434-a5d8aa15.pth}

LABEL_MAP=${LABEL_MAP:-data/ava/annotations/labelmap.txt}
DEVICE=${DEVICE:-cuda:0}
DET_SCORE_THR=${DET_SCORE_THR:-0.9}
ACTION_SCORE_THR=${ACTION_SCORE_THR:-0.3}
SHORT_SIDE=${SHORT_SIDE:-256}
PREDICT_STEPSIZE=${PREDICT_STEPSIZE:-8}
OUTPUT_STEPSIZE=${OUTPUT_STEPSIZE:-4}
OUTPUT_FPS=${OUTPUT_FPS:-6}

python demo/demo_spatiotemporal_det.py \
  "$VIDEO" \
  "$OUT" \
  --config "$CONFIG" \
  --checkpoint "$CHECKPOINT" \
  --det-config "$DET_CONFIG" \
  --det-checkpoint "$DET_CHECKPOINT" \
  --label-map "$LABEL_MAP" \
  --device "$DEVICE" \
  --det-score-thr "$DET_SCORE_THR" \
  --action-score-thr "$ACTION_SCORE_THR" \
  --short-side "$SHORT_SIDE" \
  --predict-stepsize "$PREDICT_STEPSIZE" \
  --output-stepsize "$OUTPUT_STEPSIZE" \
  --output-fps "$OUTPUT_FPS"
