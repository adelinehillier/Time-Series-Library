#!/bin/bash
#SBATCH --job-name timemixer
#SBATCH --partition=A100,A40,H100
#SBATCH --mail-type=BEGIN,END,FAIL
#SBATCH --mail-user=adeline.hillier@jhuapl.edu
#SBATCH --exclude=REDD-AMD192-A40-1TB-03
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=512gb
#SBATCH --time=48:00:00
#SBATCH --gpus=1
#SBATCH --output=logs/timemixer_%j.log

# activate conda environment
source ~/.bashrc
conda activate tslib

model_name=TimeMixer

seq_len=200
e_layers=3
down_sampling_layers=3
down_sampling_window=2
learning_rate=0.01
d_model=16
d_ff=32
batch_size=16
train_epochs=20
patience=10
  
python -u run.py \
  --task_name long_term_forecast \
  --is_training 1 \
  --root_path ./dataset/sixbox/ \
  --data_path /projects/ACTS/SixBox/six_box_normalized_train12583_val699_test700_timesteps4000_collapses_and_int/ \
  --model_id sixbox_200_100 \
  --model $model_name \
  --data SixBox \
  --features M \
  --seq_len $seq_len \
  --label_len 0 \
  --pred_len 100 \
  --e_layers $e_layers \
  --d_layers 1 \
  --factor 3 \
  --enc_in 43 \
  --dec_in 43 \
  --c_out 43 \
  --des 'Exp' \
  --itr 1 \
  --d_model $d_model \
  --d_ff $d_ff \
  --batch_size 128 \
  --learning_rate $learning_rate \
  --train_epochs $train_epochs \
  --patience $patience \
  --down_sampling_layers $down_sampling_layers \
  --down_sampling_method avg \
  --down_sampling_window $down_sampling_window \
  --freq q \
  --seasonal_pattern 'Quarterly' \