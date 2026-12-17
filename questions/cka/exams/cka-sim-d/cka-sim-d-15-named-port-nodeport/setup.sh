source /questions/_shared/exam.sh
fresh_ns d-status
kubectl -n d-status create deployment status-page --image=nginx:1.27-alpine
