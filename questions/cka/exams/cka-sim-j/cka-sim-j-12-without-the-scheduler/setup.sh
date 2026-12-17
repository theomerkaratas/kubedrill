source /questions/_shared/exam.sh
source /questions/_shared/nodes.sh
new_cluster kube-sched kube-sched-worker
on kube-sched 'kubectl create namespace j-manual
for i in $(seq 30); do kubectl -n j-manual get serviceaccount default >/dev/null 2>&1 && exit 0; sleep 2; done
exit 1'
