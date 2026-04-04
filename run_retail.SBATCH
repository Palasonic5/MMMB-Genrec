#!/bin/bash

#SBATCH --account=torch_pr_69_tandon_advanced
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH -c 8
#SBATCH --time=24:00:00
#SBATCH --mem=80GB
#SBATCH --gres=gpu:h100:1
#SBATCH --job-name=ijcai_sid
#SBATCH --output=./train_ijcai_sid.out
#SBATCH --error=./train_ijcai_sid.err


module purge

singularity exec --nv --overlay /scratch/qz2086/sing-genrec/overlay-25GB-500K.ext3:ro \
	    /share/apps/images/cuda12.1.1-cudnn8.9.0-devel-ubuntu22.04.2.sif\
	    /bin/bash -c "

source /ext3/env.sh

conda activate py310

export HF_HOME=/scratch/qz2086/hf_cache
export WANDB_API_KEY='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'
export WANDB_PROJECT=delta_learning
export WANDB_INSECURE_DISABLE_SSL=true

python run.py --config=./config/SID/ijcai/main.yaml --dataset=ijcai


"
