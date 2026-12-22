#!/bin/bash
#SBATCH -A p73420
#SBATCH -J p02_vs2_bzts
#SBATCH --partition=zen3_0512
#SBATCH --qos=zen3_0512
#SBATCH -N 1
#SBATCH --ntasks-per-node=128
#SBATCH -t 48:00:00
#SBATCH -o slurm-j3-%j.out
#SBATCH -e slurm-j3-%j.err

module purge
module load quantum-espresso/7.3.1-intel-2021.9.0-6dtboqb
export OMP_NUM_THREADS=1
mpirun -np 128 pw.x -nk 2 -in 03_bzts_vs2plus_relax.in > 03_bzts_vs2plus_relax.out
