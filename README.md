# Haploblocks HPC Pipeline

This repository provides a **High-Performance Computing (HPC) execution pattern** for the Haploblock inference pipeline. It complements the official code repository:

[Haploblock_Clusters_ElixirBH25](https://github.com/collaborativebioinformatics/Haploblock_Clusters_ElixirBH25)

---

## Overview

Haploblocks are genomic regions of high linkage disequilibrium, important for population genetics and variant analysis. This repository provides a **reference HPC workflow** to run the Haploblock pipeline at population scale efficiently.

It is designed to:

- Handle large-scale genomic data (e.g., 1000 Genomes Project VCFs)
- Run per chromosome in parallel using PBS job arrays
- Build reproducible containerized environments with Docker and Singularity/Apptainer
- Allow parameterizable configurations for different datasets and clusters

---

## Key Features

- **Parameterizable per-chromosome configuration:** Generate YAML configs automatically for each chromosome.  
- **PBS job generation:** Create per-chromosome jobs for HPC clusters.  
- **Singularity container support:** Build Docker images and export to Singularity for cluster execution.  
- **Automated data download:** Scripts to fetch reference VCFs, FASTA files, and recombination maps.  
- **Submission scripts:** Easily submit all chromosome jobs to the cluster.

---

## Intended Use

This HPC execution pattern is suitable for:

- **ELIXIR nodes** – Large-scale bioinformatics infrastructure.  
- **BioHackathon projects** – Rapid deployment for collaborative genomics projects.  
- **National genome centers** – Efficient execution of population-scale haploblock inference pipelines.

---

## Quick Start


### Step 1: Build the Docker/Singularity container

Clone the HPC repository and build the container:

```bash
cd haploboks-hpc
bash scripts/build_container.sh
```

### Step 2: Generate per-chromosome configuration files

Before running the pipeline on the HPC, generate individual configuration files for each chromosome:

```bash
cd haploboks-hpc
bash scripts/generate_per_chr_configs.sh
```


### Step 3: Submit PBS jobs

Once the per-chromosome configurations and PBS job scripts are generated, submit all jobs to the HPC scheduler:

```bash
bash scripts/submit_jobs.sh
```

### Step 4: Monitor Job Progress

You can monitor the status of your submitted jobs using standard PBS commands:

```bash
# Check queued and running jobs for your user
qstat -u $(whoami)

# Alternatively, watch the log files
tail -f logs/haplo_chr*.log
```



## Repository Structure 
```
.
├── config
│   ├── default_template.yaml
│   └── hpc.env
├── scripts
│   ├── build_container.sh
│   ├── download_data.sh
│   ├── generate_per_chr_configs.sh
│   ├── generate_job_per_chromossome.sh
│   └── submit_jobs.sh
├── singularity
│   └── haploblocks_pipeline.sif
├── data
├── pbs_jobs
├── logs
└── README.md
```

## Requirements

### Software

- **Docker** ≥ 20.10  
  Needed to build the container image.

- **Singularity / Apptainer** ≥ 1.0  
  Needed to convert the Docker image to a Singularity image and run it on HPC.

- **Bash** ≥ 4.0  
  Scripts are written in Bash and require `set -euo pipefail`.

- **Git**  
  To clone the Haploblock_Clusters_ElixirBH25 repository.

- **wget**  
  For downloading data files.

### HPC Environment

- **PBS/Torque** or compatible job scheduler  
  Scripts generate PBS job scripts and submit them with `qsub`.

- **Module system**  
  Required to load Singularity (`module load singularity`).

- **Sufficient Resources** per chromosome job:**
  - CPUs: 200
  - Memory: 2 TB
  - Walltime: 600 hours (adjustable per cluster policies)

