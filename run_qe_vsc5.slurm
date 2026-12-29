#!/bin/bash
#SBATCH -A p73420
#SBATCH -J qe_p02_se80
#SBATCH --partition=zen3_0512
#SBATCH --qos=zen3_0512
#SBATCH -N 1
#SBATCH --ntasks-per-node=128
#SBATCH -t 04:00:00
#SBATCH -o slurm-qe_p02_se80-%j.out
#SBATCH -e slurm-qe_p02_se80-%j.err

module purge
module load quantum-espresso/7.3.1-gcc-12.2.0-dpdalnd

export OMP_NUM_THREADS=1
export UCX_TLS=self,sm

mpirun -np 128 pw.x -nk 4 -in 01_vc_relax_80Ry.in > 01_vc_relax_80Ry.out
