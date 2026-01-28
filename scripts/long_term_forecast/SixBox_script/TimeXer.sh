#!/bin/bash
#SBATCH --job-name timexer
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
#SBATCH --output=logs/timexer_%j.log

# activate conda environment
source ~/.bashrc
conda activate tslib

export CUDA_VISIBLE_DEVICES=0

model_name=TimeXer

python -u run.py \
  --task_name long_term_forecast \
  --is_training 1 \
  --loss SDTW \
  --root_path ./dataset/sixbox/ \
  --data_path /projects/ACTS/SixBox/six_box_normalized_train12583_val699_test700_timesteps4000_collapses_and_int/ \
  --model_id sdtw \
  --model $model_name \
  --data SixBox \
  --features M \
  --seq_len 200 \
  --label_len 100 \
  --pred_len 100 \
  --e_layers 1 \
  --factor 3 \
  --enc_in 43 \
  --dec_in 43 \
  --c_out 43 \
  --des 'Exp' \
  --d_model 256 \
  --d_ff 512 \
  --batch_size 4 \
  --itr 1 \
  --freq q \
  --seasonal_pattern 'Quarterly' \