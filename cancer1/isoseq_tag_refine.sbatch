#!/bin/bash
#SBATCH --job-name=isoseq_tag_refine
#SBATCH --output=logs/isoseq_%A_%a.out
#SBATCH --error=logs/isoseq_%A_%a.err
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --time=12:00:00
#SBATCH --mem=32G
#SBATCH --array=0-7
#SBATCH --qos=short

# Leer lista de accessions
readarray -t ACCS < acc_list.txt

# Sample actual
ACC=${ACCS[$SLURM_ARRAY_TASK_ID]}

# Comprobar que el archivo de entrada existe
[[ -f "fl_bam/${ACC}.fl.subreadset.xml" ]] || { echo "ERROR: Archivo no encontrado: fl_bam/${ACC}.fl.subreadset.xml"; exit 1; }

# Ejecutar Tag
isoseq tag "fl_bam/${ACC}.fl.subreadset.xml" "flt_bam/${ACC}.flt.bam" --design T-12U-16B

# Ejecutar Refine
isoseq refine "flt_bam/${ACC}.flt.bam" primers.fasta "flt_bam/${ACC}.fltnc.bam" --require-polya

echo "IsoSeq tag+refine terminado para ${ACC}"

