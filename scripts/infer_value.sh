#!/bin/bash

dataset="$1"

if [ -z "$dataset" ]; then
    echo "Usage: $0 <dataset>"
    exit 1
fi

lerobot-value-infer \
    --job_name="infer-value-${dataset}" \
    --dataset.repo_id="sorel/${dataset}" \
    --dataset.root="data/train_data/lerobot_v3.0/${dataset}" \
    --inference.checkpoint_path="outputs/value_train/value-${dataset}/checkpoints/008000" \
    --runtime.device=cuda \
    --runtime.batch_size=128 \
    --acp.enable=true \
    --acp.n_step=50 \
    --acp.positive_ratio=0.3 \
    --acp.value_field="complementary_info.value" \
    --acp.advantage_field="complementary_info.advantage" \
    --acp.indicator_field="complementary_info.acp_indicator" \
    --viz.enable=false \
    --output_dir="outputs/value_infer/value-${dataset}"
