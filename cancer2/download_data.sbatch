#!/bin/bash
#SBATCH --job-name=download_pacbio
#SBATCH --output=download_pacbio_%A_%a.out
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --time=24:00:00
#SBATCH --mem-per-cpu=5G
#SBATCH --array=0-9
#SBATCH --qos=short

# Load the required software (bwa)
module load sra-tools
ml samtools
# Put the content of the file of commands into an array
readarray -t ARRAY_OF_COMMANDS < acc_failed.fofn
# Ajustamos el índice para acceder correctamente a la lista
echo "Downloading ${ARRAY_OF_COMMANDS[$SLURM_ARRAY_TASK_ID]}"
sam-dump -u ${ARRAY_OF_COMMANDS[$SLURM_ARRAY_TASK_ID]} | samtools view -bS - > ${ARRAY_OF_COMMANDS[$SLURM_ARRAY_TASK_ID]}.bam
exit 0
