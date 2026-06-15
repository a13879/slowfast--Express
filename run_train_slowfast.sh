#!/usr/bin/env bash

set -euo pipefail

CONFIG=${CONFIG:-configs/detection/slowfast/slowfast_kinetics400-pretrained-r50_8xb16-4x16x1-20e_ava21-rgb-6.14.py}
WORK_DIR=${WORK_DIR:-work_dirs/slowfast_4class_a100}
SEED=${SEED:-0}
AMP=${AMP:-1}
AUTO_SCALE_LR=${AUTO_SCALE_LR:-0}
RESUME=${RESUME:-}

ARGS=()
ARGS+=("$CONFIG")
ARGS+=("--work-dir" "$WORK_DIR")
ARGS+=("--seed" "$SEED")

if [ "$AMP" = "1" ]; then
  ARGS+=("--amp")
fi

if [ "$AUTO_SCALE_LR" = "1" ]; then
  ARGS+=("--auto-scale-lr")
fi

if [ -n "$RESUME" ]; then
  ARGS+=("--resume" "$RESUME")
fi

python tools/train.py "${ARGS[@]}"
