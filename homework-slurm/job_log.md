# Slurm Job Log

## Initial issues

At the beginning of the assignment, I encountered an unexpected issue: I could not access CHPC from VS Code by following the Lab 11 tutorial. The previous time I encountered this problem, I had not initiated the Duo Push in the terminal. This time, however, nothing appeared in the terminal.

The `account` argument in `Slurm_lapply` also caused the following error:

```text
Error: Unknown expression for a Job Array
```

With help from AI, I removed the argument from `Slurm_lapply` and set it separately:

```r
Sys.setenv(SBATCH_ACCOUNT = "phs7045")
```

The Slurm job output also reported a line-ending error:

```text
sbatch: error: Batch script contains DOS line breaks (\r\n)
sbatch: error: instead of expected UNIX line breaks (\n).
```

With help from AI, I fixed the problem by running:

```bash
sed -i 's/\r$//' coverage.slurm
```

## Test job

Job ID: `33259213`

Coverage table:

```text
  n t_cover boot_cover
 10    0.89       0.82
 20    0.88       0.85
 50    0.89       0.88
100    0.93       0.92
```

**Status output:** `status(job)` showed `Job completed (Code 0)`, and all four tasks were done.

Task 1 log:

```text
[slurmR info] Loading variables and functions... done loading variables and functions.
[slurmR info] job-status: OK.
```

## Full run

| JobID | JobName | State | Elapsed | Timelimit | AllocCPUS | TotalCPU | ReqMem | MaxRSS |
| --- | --- | --- | --- | --- | ---: | --- | --- | ---: |
| 33259371 | coverage-sim | COMPLETED | 00:00:15 | 01:00:00 | 4 | 00:05.971 | 1G | |
| 33259371.batch | batch | COMPLETED | 00:00:15 | | 4 | 00:05.969 | | 63056K |
| 33259371.extern | extern | COMPLETED | 00:00:15 | | 4 | 00:00.002 | | 256K |
| 33259373_1 | coverage-sim | COMPLETED | 00:00:05 | 01:00:00 | 1 | 00:03.467 | 1G | |
| 33259373_1.batch | batch | COMPLETED | 00:00:05 | | 1 | 00:03.464 | | 116192K |
| 33259373_1.extern | extern | COMPLETED | 00:00:05 | | 1 | 00:00.002 | | 256K |
| 33259373_2 | coverage-sim | COMPLETED | 00:00:06 | 01:00:00 | 1 | 00:04.112 | 1G | |
| 33259373_2.batch | batch | COMPLETED | 00:00:06 | | 1 | 00:04.109 | | 116256K |
| 33259373_2.extern | extern | COMPLETED | 00:00:06 | | 1 | 00:00.002 | | 0 |
| 33259373_3 | coverage-sim | COMPLETED | 00:00:06 | 01:00:00 | 1 | 00:04.095 | 1G | |
| 33259373_3.batch | batch | COMPLETED | 00:00:06 | | 1 | 00:04.093 | | 131940K |
| 33259373_3.extern | extern | COMPLETED | 00:00:06 | | 1 | 00:00.001 | | 256K |
| 33259373_4 | coverage-sim | COMPLETED | 00:00:08 | 01:00:00 | 1 | 00:06.600 | 1G | |
| 33259373_4.batch | batch | COMPLETED | 00:00:08 | | 1 | 00:06.598 | | 125248K |
| 33259373_4.extern | extern | COMPLETED | 00:00:08 | | 1 | 00:00.001 | | 256K |

Results:

```text
Submitting job...Submitted batch job 33259373
  n t_cover boot_cover
 10   0.843      0.811
 20   0.891      0.877
 50   0.899      0.902
100   0.925      0.923
```

## AI disclosure

I used AI to help debug issues on CHPC and to improve the formatting of this Markdown log.

## AI-optimized run

### Prompt

> Please review job_log.md and the available cluster resources, then optimize the Slurm settings in coverage.R and coverage.slurm without overengineering. You may adjust njobs, mc.cores, sbatch_opt, and #SBATCH settings. You MUST not touch simulation contents, seeds, sample size, nsim = 1000 and B = 999. After you made the change, please tell me what you’ve changed and justify the changes. Do not submit the job on your own, but give me the script to submit the job.

### `coverage.out`

```text
[u1653986@kingspeak2:ai]$ cat coverage.out
Loading required package: parallel
Using slurmR in your research? Please cite it: citation("slurmR")
slurmR default option for `tmp_path` (used to store auxiliar files) set to:
  /uufs/chpc.utah.edu/common/home/greene-group4/Guangyu_Jian/personal/Guangyu/7045_project/ai
You can change this and checkout other slurmR options using: ?opts_slurmR, or you could just type "opts_slurmR" on the terminal.
Warning: [submit = FALSE] The job hasn't been submitted yet. Use sbatch() to submit the job, or you can submit it via command line using the following:
sbatch --job-name=coverage-sim /uufs/chpc.utah.edu/common/home/greene-group4/Guangyu_Jian/personal/Guangyu/7045_project/ai/coverage-sim/01-bash.sh
Submitting job...Submitted batch job 33261731
```

| n | t_cover | boot_cover |
| ---: | ---: | ---: |
| 10 | 0.843 | 0.811 |
| 20 | 0.891 | 0.877 |
| 50 | 0.899 | 0.902 |
| 100 | 0.925 | 0.923 |

```text
replicates: 4000 | elapsed: 9.8 s | job id: 33261731
```

### `sacct-ai.txt`

| JobID | JobName | State | Elapsed | Timelimit | AllocCPUS | TotalCPU | ReqMem | MaxRSS |
| --- | --- | --- | --- | --- | ---: | --- | --- | ---: |
| 33261730 | coverage-sim | COMPLETED | 00:00:17 | 01:00:00 | 1 | 00:04.028 | 1G | |
| 33261730.batch | batch | COMPLETED | 00:00:17 | | 1 | 00:04.026 | | 62928K |
| 33261730.extern | extern | COMPLETED | 00:00:17 | | 1 | 00:00.001 | | 256K |
| 33261731_1 | coverage-sim | COMPLETED | 00:00:03 | 00:10:00 | 1 | 00:02.072 | 1G | |
| 33261731_1.batch | batch | COMPLETED | 00:00:03 | | 1 | 00:02.070 | | 115932K |
| 33261731_1.extern | extern | COMPLETED | 00:00:03 | | 1 | 00:00.001 | | 256K |
| 33261731_2 | coverage-sim | COMPLETED | 00:00:05 | 00:10:00 | 1 | 00:02.621 | 1G | |
| 33261731_2.batch | batch | COMPLETED | 00:00:05 | | 1 | 00:02.619 | | 115808K |
| 33261731_2.extern | extern | COMPLETED | 00:00:05 | | 1 | 00:00.001 | | 256K |
| 33261731_3 | coverage-sim | COMPLETED | 00:00:06 | 00:10:00 | 1 | 00:03.867 | 1G | |
| 33261731_3.batch | batch | COMPLETED | 00:00:06 | | 1 | 00:03.865 | | 117240K |
| 33261731_3.extern | extern | COMPLETED | 00:00:06 | | 1 | 00:00.001 | | 256K |
| 33261731_4 | coverage-sim | COMPLETED | 00:00:08 | 00:10:00 | 1 | 00:06.384 | 1G | |
| 33261731_4.batch | batch | COMPLETED | 00:00:08 | | 1 | 00:06.382 | | 118396K |
| 33261731_4.extern | extern | COMPLETED | 00:00:08 | | 1 | 00:00.001 | | 256K |

### Summary

The AI primarily reduced the controller job's number of tasks from four to one and reduced the worker tasks' time limit to 10 minutes. It did not change the other settings. The resulting coverage table was identical to the original run.
