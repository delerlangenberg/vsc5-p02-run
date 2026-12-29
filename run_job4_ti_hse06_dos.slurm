#!/bin/bash
#SBATCH -A p73420
#SBATCH -J p02_ti_hse
#SBATCH --partition=zen3_0512
#SBATCH --qos=zen3_0512
#SBATCH -N 1
#SBATCH --ntasks-per-node=128
#SBATCH -t 08:00:00
#SBATCH -o slurm-p02_ti_hse-%j.out
#SBATCH -e slurm-p02_ti_hse-%j.err

module purge
module load quantum-espresso/7.3.1-gcc-12.2.0-dpdalnd

export OMP_NUM_THREADS=1
export UCX_TLS=self,sm

mpirun -np 128 pw.x -nk 2 -in 04_bzts_hse06_dos.in > 04_bzts_hse06_dos.out
mpirun -np 1 dos.x -in 04_dos.in > 04_dos.out
