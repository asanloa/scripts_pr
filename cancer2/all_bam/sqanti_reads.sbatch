#!/bin/bash
#SBATCH --job-name=sqanti_reads
#SBATCH --output=sqanti_reads.log
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G
#SBATCH --time=12:00:00
#SBATCH --qos=medium

# Activar entorno SQANTI3

source /home/asanloa/anaconda3/bin/activate sqanti3

# === FORZAR uso de libstdc++ de conda ===
export LD_LIBRARY_PATH=$CONDA_PREFIX/lib:$LD_LIBRARY_PATH

# Archivos de entrada y parámetros con rutas absolutas
DESIGN="/home/asanloa/proyectos/cancer2/design.txt"              # está en cancer2
ANNOTATION="/home/asanloa/proyectos/cancer2/all_bam/gencode.v43.annotation.gtf"
GENOME="/home/asanloa/proyectos/cancer2/all_bam/GRCh38.primary_assembly.genome.fa"
OUTPUT_DIR="/home/asanloa/proyectos/cancer2/all_bam/resultados_alicia"

# Crear carpeta de salida si no existe
mkdir -p $OUTPUT_DIR

# Ejecutar SQANTI3 reads
python /home/asanloa/sqanti3/sqanti3/sqanti3_reads.py \
    -de $DESIGN \
    --annotation $ANNOTATION \
    --genome $GENOME \
    -d $OUTPUT_DIR \
    -t 8

