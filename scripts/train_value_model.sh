#!/bin/bash

dataset="$1"
steps="${2:-50_000}"

if [ -z "$dataset" ]; then
    echo "Usage: $0 <dataset>"
    exit 1
fi

lerobot-dataset-report \
  --dataset="${dataset}" \
  --root="data/train_data/lerobot_v3.0"


lerobot-value-train \
  --job_name="value-${dataset}" \
  --dataset.repo_id="sorel/${dataset}" \
  --dataset.root="data/train_data/lerobot_v3.0/${dataset}" \
  --value.type=pistar06 \
  --value.dtype=bfloat16 \
  --value.push_to_hub=false \
  --value.repo_id="sorel/${dataset}-value" \
  --batch_size=16 \
  --output_dir="outputs/value_train/value-${dataset}" \
  --wandb.enable=false