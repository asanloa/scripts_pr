#!/bin/bash
#SBATCH --job-name=bam_to_mapped
#SBATCH --output=bam_to_mapped_%A_%a.out
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --time=12:00:00
#SBATCH --mem-per-cpu=8G
#SBATCH --array=0-71
#SBATCH --qos=short

# Cargar módulos necesarios
#source activate sqanti3
ml samtools

# Leer lista de BAMs a procesar
readarray -t ARRAY_OF_BAMS < all_bam.fofn

# Tomar el BAM correspondiente a este job array
BAM=${ARRAY_OF_BAMS[$SLURM_ARRAY_TASK_ID]}
SAMPLE=$(basename "$BAM" .bam)

echo "Processing sample $SAMPLE (task $SLURM_ARRAY_TASK_ID)"

# Convertir BAM a FASTQ
#samtools fastq "$BAM" > "fastq/${SAMPLE}.fastq"

# Mapear FASTQ al genoma de referencia
GENOME="GRCh38.primary_assembly.genome.fa"

minimap2 -ax splice:hq -uf --MD -t $SLURM_CPUS_PER_TASK "$GENOME" "fastq/${SAMPLE}.fastq" \
    | samtools view -bS -F0x900 - \
    | samtools sort -o "mapped_bam/${SAMPLE}.mapped.bam"

echo "Sample $SAMPLE done!"

