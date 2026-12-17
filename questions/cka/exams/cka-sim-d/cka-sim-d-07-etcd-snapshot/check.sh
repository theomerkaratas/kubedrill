source /questions/_shared/exam.sh
run "The snapshot is valid and contains the cluster" 'etcdutl snapshot status /course/sim-d/7/before-maintenance.db -w json | grep -q revision && grep -aq /registry/namespaces/kube-system /course/sim-d/7/before-maintenance.db'
