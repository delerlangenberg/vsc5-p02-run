#!/bin/bash
#SBATCH -A p73420
#SBATCH -J p02_vs2_bzts
#SBATCH --partition=zen3_0512
#SBATCH --qos=zen3_0512
#SBATCH -N 1
#SBATCH --ntasks-per-node=128
#SBATCH -t 12:00:00
#SBATCH -o slurm-p02_vs2_bzts-%j.out
#SBATCH -e slurm-p02_vs2_bzts-%j.err

module purge
module load quantum-espresso/7.3.1-gcc-12.2.0-dpdalnd

export OMP_NUM_THREADS=1
export UCX_TLS=self,sm

mkdir -p ./tmp_vs2_bzts
mpirun -np 128 pw.x -in 03_bzts_vs2plus_relax.in > 03_bzts_vs2plus_relax.out
