#!/bin/bash
#SBATCH --job-name moirai
#SBATCH --partition=A100,A40,H100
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

model_name=Mamba

seq_len=200
pred_len=100

# python -u run.py \
#   --task_name long_term_forecast \
#   --is_training 1 \
#   --root_path ./dataset/sixbox/ \
#   --data_path /projects/ACTS/SixBox/six_box_normalized_train12583_val699_test700_timesteps4000_collapses_and_int/ \
#   --model_id sixbox_$seq_len'_'$pred_len \
#   --model $model_name \
#   --data SixBox \
#   --features M \
#   --seq_len $seq_len \
#   --label_len 100 \
#   --pred_len $pred_len \
#   --e_layers 2 \
#   --d_layers 1 \
#   --enc_in 43 \
#   --expand 2 \
#   --d_ff 16 \
#   --d_conv 4 \
#   --c_out 43 \
#   --d_model 128 \
#   --des 'Exp' \
#   --itr 1 \
#   --freq 3M \
#   --seasonal_pattern 'Quarterly' \

python -u run.py \
  --task_name long_term_forecast \
  --is_training 0 \
  --root_path ./dataset/sixbox/ \
  --data_path /projects/ACTS/SixBox/six_box_normalized_train12583_val699_test700_timesteps4000_collapses_and_int/ \
  --model_id sixbox_$seq_len'_'$pred_len \
  --model $model_name \
  --data SixBox \
  --features M \
  --seq_len $seq_len \
  --label_len 100 \
  --pred_len $pred_len \
  --e_layers 2 \
  --d_layers 1 \
  --enc_in 43 \
  --expand 2 \
  --d_ff 16 \
  --d_conv 4 \
  --c_out 43 \
  --d_model 128 \
  --des 'Exp' \
  --itr 1 \
  --freq q \
  --seasonal_pattern 'Quarterly' \