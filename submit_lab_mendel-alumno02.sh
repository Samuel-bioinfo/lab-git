#!/bin/bash

#SBATCH --job-name=cut
#SBATCH --partition=hpc-bio-mendel
#SBATCH --chdir=/home/alumno02/labs/gitlab/lab-git
#SBATCH --nodes=1
#SBATCH --ntasks=4

for f in *.fastq; do
	srun -n1 --exact bash file-cut.sh "$f" &
done
wait
