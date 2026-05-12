#!/bin/bash
# Usage: ./record.sh <dataset> [task]

dataset=$1

if [ -z "$dataset" ]; then
    echo "Usage: $0 <dataset> [task]"
    exit 1
fi

task="${2:-"pick the tape and place it on the pad."}"


cameras="{ front: {type: opencv, index_or_path: 0, width: 640, height: 480, fps: 30}, \
    wrist: {type: opencv, index_or_path: 2, width: 640, height: 480, fps: 30}}"


lerobot-human-inloop-record \
    --robot.type=so101_follower \
    --robot.port=/dev/serial/by-id/usb-1a86_USB_Single_Serial_5AB9068831-if00 \
    --robot.id=my_awesome_follower_arm \
    --robot.cameras="{ front: {type: opencv, index_or_path: 0, width: 640, height: 480, fps: 30}, wrist: {type: opencv, index_or_path: 2, width: 640, height: 480, fps: 30}}" \
    --teleop.type=so101_leader \
    --teleop.port=/dev/serial/by-id/usb-1a86_USB_Single_Serial_5AB9068899-if00 \
    --teleop.id=my_awesome_leader_arm \
    --dataset.repo_id="sorel/${dataset}" \
    --dataset.num_episodes=50 \
    --dataset.single_task="$task" \
    --dataset.push_to_hub=true \
    --display_data=true