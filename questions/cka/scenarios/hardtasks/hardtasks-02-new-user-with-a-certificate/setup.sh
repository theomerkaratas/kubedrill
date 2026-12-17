source /questions/_shared/constraint.sh
fresh_dir /course/hard/2
kubectl delete csr mira --ignore-not-found
fresh_ns hard-csr
