#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

source "$PROJECT_ROOT/config/hpc.env"

mkdir -p "$DATA_DIR"
cd "$DATA_DIR"

echo "[INFO] Downloading 1000 Genomes VCFs..."

for CHR in $CHROMOSOMES; do
    VCF="ALL.chr${CHR}.shapeit2_integrated_snvindels_v2a_27022019.GRCh38.phased.vcf.gz"
    VCF_TBI="${VCF}.tbi"

    # Download VCF and index
    if [ ! -f "$VCF" ]; then
        echo "Downloading $VCF..."
        wget -q "https://ftp.1000genomes.ebi.ac.uk/vol1/ftp/data_collections/1000_genomes_project/release/20190312_biallelic_SNV_and_INDEL/${VCF}"
    fi

    if [ ! -f "$VCF_TBI" ]; then
        echo "Downloading $VCF_TBI..."
        wget -q "https://ftp.1000genomes.ebi.ac.uk/vol1/ftp/data_collections/1000_genomes_project/release/20190312_biallelic_SNV_and_INDEL/${VCF_TBI}"
    fi

    # Download FASTA
    FA="chr${CHR}.fa.gz"
    if [ ! -f "$FA" ]; then
        echo "Downloading $FA..."
        wget -q "https://hgdownload.soe.ucsc.edu/goldenPath/hg38/chromosomes/${FA}"
        echo "Compressing $FA..."
        gzip -d "$FA"
        bgzip "chr${CHR}.fa"
    fi
done

# Optional: Halldorsson recombination file
if [ ! -f "Halldorsson2019/aau1043_datas3" ]; then
    mkdir -p Halldorsson2019
    echo "Downloading Halldorsson2019 recombination data..."
    wget -q "https://your-url-to/Halldorsson2019/aau1043_datas3.gz" -O Halldorsson2019/aau1043_datas3.gz || true
    gzip -d Halldorsson2019/aau1043_datas3.gz || true
fi

echo "[SUCCESS] All data downloaded and ready in $DATA_DIR"

