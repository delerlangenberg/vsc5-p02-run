#!/bin/bash
#SBATCH -A p73420
#SBATCH -J p02_ti_hse
#SBATCH --partition=zen3_0512
#SBATCH --qos=zen3_0512
#SBATCH -N 1
#SBATCH --ntasks-per-node=128
#SBATCH -t 24:00:00
#SBATCH -o slurm-j4-%j.out
#SBATCH -e slurm-j4-%j.err

module purge
module load quantum-espresso/7.3.1-intel-2021.9.0-6dtboqb
export OMP_NUM_THREADS=1
mpirun -np 128 pw.x -nk 4 -in 04_bzts_hse06_dos.in > 04_bzts_hse06_dos.out
mpirun -np 1 dos.x -in 04_dos.in > 04_dos.out
