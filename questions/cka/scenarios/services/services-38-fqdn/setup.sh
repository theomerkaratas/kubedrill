source /questions/_shared/exam.sh
fresh_ns services-38
fresh_dir /course/services/38
kubectl -n services-38 create service clusterip ledger --tcp=80:80
