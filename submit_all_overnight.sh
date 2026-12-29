#!/bin/bash
set -e
sbatch run_qe_vsc5.slurm
sbatch run_job2_vs2plus_bzs.slurm
sbatch run_job3_vs2plus_bzts.slurm
sbatch run_job4_ti_hse06_dos.slurm
