#!/bin/bash
#SBATCH --job-name=spliced_bam2gff
#SBATCH --output=spliced_bam2gff_%A_%a.out
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --time=4:00:00
#SBATCH --mem-per-cpu=8G
#SBATCH --array=0-71
#SBATCH --qos=short


# Leer lista de BAMs
readarray -t ARRAY_OF_BAMS < mapped_bam.fofn

# Seleccionar BAM para este task
BAM=${ARRAY_OF_BAMS[$SLURM_ARRAY_TASK_ID]}
SAMPLE=$(basename "$BAM" .mapped.bam)

echo "Converting $BAM to GFF (task $SLURM_ARRAY_TASK_ID)"

# BAM → GFF 
spliced_bam2gff \
    -M \
    -t 1000000 \
    "$BAM" \
    > "gff/${SAMPLE}.gff"

echo "Sample $SAMPLE done!"

