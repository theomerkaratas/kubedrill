source /questions/_shared/exam.sh
fresh_ns billing
fresh_dir /course/resources/2
kubectl -n billing create deployment reports --image=nginx:1.27-alpine
