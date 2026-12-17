source /questions/_shared/exam.sh
fresh_dir /course/sim-i/16
put /course/sim-i/16/aurora.txt <<'TXT'
NAME              CPU(cores)   CPU(%)   MEMORY(bytes)   MEMORY(%)
aurora-control    412m         20%      1630Mi          42%
aurora-worker-1   1385m        69%      2911Mi          74%
aurora-worker-2   968m         48%      2204Mi          56%
TXT
put /course/sim-i/16/basalt.txt <<'TXT'
NAME              CPU(cores)   CPU(%)   MEMORY(bytes)   MEMORY(%)
basalt-control    655m         8%       2980Mi          19%
basalt-worker-1   2140m        26%      9120Mi          58%
basalt-worker-2   1902m        23%      7044Mi          44%
TXT
put /course/sim-i/16/cinder.txt <<'TXT'
NAME              CPU(cores)   CPU(%)   MEMORY(bytes)   MEMORY(%)
cinder-control    290m         14%      1402Mi          36%
cinder-worker-1   1810m        90%      3655Mi          93%
TXT
