#!/bin/bash
#SBATCH --job-name=lima_isoseq
#SBATCH --output=logs/lima_%A_%a.out
#SBATCH --error=logs/lima_%A_%a.err
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --time=24:00:00
#SBATCH --mem=32G
#SBATCH --array=0-7
#SBATCH --qos=medium

#Cargar módulos 

# Leer accessions
readarray -t ACCS < acc_list.txt

# Activar conda
source ~/anaconda3/etc/profile.d/conda.sh
conda activate sqanti3

# Tomar BAM correspondiente a este job array
BAM="pacbio.bam/bam_files/${ACCS[$SLURM_ARRAY_TASK_ID]}.bam"

# Extraer solo el nombre del sample sin ruta ni extensión
SAMPLE=$(basename "$BAM" .bam)

# Definir BAM de salida
OUT_BAM="fl_bam/${SAMPLE}.fl.bam"

# Comprobar que el BAM existe
[[ -f "$BAM" ]] || { echo "ERROR: BAM no encontrado: $BAM"; exit 1; }

# Ejecutar LIMA (Iso-Seq)
lima "$BAM" primers.fasta "$OUT_BAM" --isoseq

echo "LIMA terminado para $SAMPLE"


