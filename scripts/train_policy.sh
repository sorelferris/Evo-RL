#!/bin/bash

dataset="$1"

if [ -z "$dataset" ]; then
    echo "Usage: $0 <dataset>"
    exit 1
fi

lerobot-train \
    --job_name="pistar05-${dataset}" \
    --dataset.repo_id="sorel/${dataset}" \
    --dataset.root="data/train_data/lerobot_v3.0/${dataset}" \
    --policy.type="pi05" \
    --policy.pretrained_path="data/pi05-record_0429/checkpoints/pretrained_model" \
    --policy.device=cuda \
    --policy.dtype=bfloat16 \
    --policy.freeze_vision_encoder=false \
    --policy.train_expert_only=true \
    --batch_size=32 \
    --steps=30000 \
    --acp.enable=true \
    --acp.indicator_field="complementary_info.acp_indicator" \
    --acp.indicator_dropout_prob=0.3 \
    --output_dir="outputs/pistar05_policy/${dataset}" \
    --wandb.enable=false \
    --policy.push_to_hub=false \
    --policy.repo_id="sorel/${dataset}-pistar05"
