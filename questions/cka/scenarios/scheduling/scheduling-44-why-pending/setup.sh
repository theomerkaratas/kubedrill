source /questions/_shared/exam.sh
fresh_ns scheduling-44
fresh_dir /course/scheduling/44
kubectl -n scheduling-44 run giant --image=nginx:1.27-alpine --overrides='{"spec":{"containers":[{"name":"giant","image":"nginx:1.27-alpine","resources":{"requests":{"cpu":"512"}}}]}}'
