#!/bin/bash
#SBATCH --account=class-467713-ws-2026
#SBATCH --partition=pibu_el8
#SBATCH --job-name=multiqc
#SBATCH --cpus-per-task=1
#SBATCH --mem=2000M
#SBATCH --time=00:30:00
#SBATCH --output=/data/users/mvoss/logs/multiqc_%j.out
#SBATCH --error=/data/users/mvoss/logs/multiqc_%j.err

# Tool: MultiQC 1.33
cd /data/users/mvoss
mkdir -p results/multiqc

apptainer exec --bind /data:/data /containers/apptainer/multiqc-1.33.sif \
    multiqc \
    results/01_fastqc \
    results/03_trimmed_reads \
    results/03_fastqc_trimmed \
    results/05_counts \
    -o results/multiqc
