source /questions/_shared/exam.sh
run "The report matches the cluster" 'want=$(kubectl get nodes --no-headers -o custom-columns=N:.metadata.name,V:.status.nodeInfo.kubeletVersion | awk "{print \$1, \$2}" | sort); [ "$(cat /course/sim-f/16/nodes)" = "$want" ]'
