#!/bin/bash
set -euo pipefail

echo "Building container"
bash scripts/build_container.sh

echo "download data"
bash scripts/download_data.sh

echo "Generating per-chromosome configs"
bash scripts/generate_per_chr_configs.sh

echo "Generating PBS jobs"
bash scripts/generate_job_per_chromossome.sh

echo "Submitting jobs"
bash scripts/submit_jobs.sh

echo "All jobs submitted"

