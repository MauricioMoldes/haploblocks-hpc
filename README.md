# Haploblocks Pipeline on HPC (PBS + Singularity)

This repository provides a reproducible, chromosome-parallel execution
framework for the Haploblocks pipeline on offline HPC clusters using
PBS and Singularity.

## Features

- One PBS job per chromosome (1–22, X, Y, M)
- Automatically generated YAML configs
- Fully offline compatible
- CPU and GPU benchmarking support
- Scales to hundreds of cores and TB-scale memory

## Requirements

- PBS Pro / Torque
- Singularity ≥ 3.8
- Python ≥ 3.9 inside container

## Quick start

```bash
git clone https://github.com/<your-username>/haploblocks-hpc.git
cd haploblocks-hpc

# Generate configs
bash pbs/generate_configs.sh

# Generate PBS jobs
bash pbs/generate_pbs_jobs.sh

# Submit everything
bash scripts/submit_all.sh


