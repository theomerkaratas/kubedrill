source /questions/_shared/exam.sh
kubectl delete namespace i-pay --ignore-not-found --timeout=180s
kubectl delete priorityclass i-checkout-critical --ignore-not-found
fresh_ns i-pay
kubectl -n i-pay create deployment pay-web --image=nginx:1.27-alpine
