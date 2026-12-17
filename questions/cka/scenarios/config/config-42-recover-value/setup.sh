source /questions/_shared/exam.sh
fresh_ns config-42
fresh_dir /course/config/42
kubectl -n config-42 create secret generic partner --from-literal=api-token=tk_9f31c7
