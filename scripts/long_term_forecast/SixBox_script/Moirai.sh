#!/bin/bash
#SBATCH --job-name moirai
#SBATCH --partition=A100,A40,H100
#SBATCH --exclude=REDD-AMD192-A40-1TB-03
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --mail-user=adeline.hillier@jhuapl.edu
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=512gb
#SBATCH --time=48:00:00
#SBATCH --gpus=1
#SBATCH --output=logs/moirai_%j.log

# activate conda environment
source ~/.bashrc
conda activate tslib

model_name=Moirai

python -u run.py \
  --task_name zero_shot_forecast \
  --is_training 0 \
  --root_path ./dataset/sixbox/ \
  --data_path /projects/ACTS/SixBox/six_box_normalized_train12583_val699_test700_timesteps4000_collapses_and_int/ \
  --model_id sixbox_200_100 \
  --model $model_name \
  --data SixBox \
  --features M \
  --seq_len 200 \
  --label_len 100 \
  --pred_len 100 \
  --des 'Exp' \
  --train_epochs 10 \
  --freq q \
  --seasonal_pattern 'Quarterly' \
