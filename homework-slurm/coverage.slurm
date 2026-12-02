#!/bin/bash
#SBATCH --job-name=coverage-sim
#SBATCH --account=phs7045
#SBATCH --partition=kingspeak
#SBATCH --qos=kingspeak
#SBATCH --time=01:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=4
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G
#SBATCH --output=samba.chpc.utah.edu/greene-group4/Guangyu_Jian/personal/Guangyu/7045_project/coverage.out

# The controller job. coverage.R does no heavy computing: slurmR submits the
# replicates as a job array, waits for it, and collects the answers. This job
# needs resources for the controller and enough time to wait for the array.

module load R

Rscript --vanilla coverage.R 1000