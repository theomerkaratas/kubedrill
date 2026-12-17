source /questions/_shared/exam.sh
kubectl delete priorityclass d-payments d-business --ignore-not-found
kubectl create priorityclass d-business --value=74200
fresh_ns d-finance
kubectl -n d-finance create deployment ledger --image=nginx:1.27-alpine
