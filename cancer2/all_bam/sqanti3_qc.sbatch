#!/bin/bash
#SBATCH --job-name=sqanti3_qc
#SBATCH --output=sqanti3_qc_%A_%a.out
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --time=12:00:00
#SBATCH --mem-per-cpu=32G
#SBATCH --array=45
#SBATCH --qos=short

# Inicializar conda (SQANTI3)

# Crear carpeta de salida base

# Leer lista de GFFs
readarray -t ARRAY_OF_GFF < gff.fofn

# Seleccionar GFF para este task
GFF=${ARRAY_OF_GFF[$SLURM_ARRAY_TASK_ID]}
SAMPLE=$(basename "$GFF" .gff)

echo "Processing sample $SAMPLE (task $SLURM_ARRAY_TASK_ID)"

# Ejecutar SQANTI3 QC
sqanti3_qc.py \
    --isoforms "$GFF" \
    --refGTF gencode.v43.annotation.gtf \
    --refFasta GRCh38.primary_assembly.genome.fa \
    -d resultados_alicia/$SAMPLE \
    -o "sqanti3_${SAMPLE}"

echo "Sample $SAMPLE done!"

