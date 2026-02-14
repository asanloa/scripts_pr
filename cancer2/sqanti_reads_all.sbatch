#!/bin/bash
#SBATCH --job-name=sqanti_reads_all
#SBATCH --output=sqanti_reads_all_%j.out
#SBATCH --error=sqanti_reads_all_%j.err
#SBATCH --time=72:00:00
#SBATCH --cpus-per-task=8
#SBATCH --mem=128G
#SBATCH --qos=medium


# Entorno

source ~/.bashrc
conda activate sqanti3


# Variables 

DESIGN=/home/asanloa/proyectos/cancer2/design1.txt
ANNOTATION=/home/asanloa/proyectos/cancer2/all_bam/gencode.v43.annotation.gtf
OUTPUT_DIR=/home/asanloa/proyectos/cancer2/all_bam/resultados_alicia

echo "Inicio: $(date)"
echo "DESIGN: $DESIGN"
echo "ANNOTATION: $ANNOTATION"
echo "OUTPUT_DIR: $OUTPUT_DIR"

# SQANTI3 READS

python /home/asanloa/sqanti3/sqanti3/sqanti3_reads.py \
  -de "$DESIGN" \
  --annotation "$ANNOTATION" \
  -d "$OUTPUT_DIR" \
  -t 8 \
  -i /home/asanloa/proyectos/cancer2/all_bam/resultados_alicia \
  -f factor \
  --skip_hash
echo "Fin: $(date)"

