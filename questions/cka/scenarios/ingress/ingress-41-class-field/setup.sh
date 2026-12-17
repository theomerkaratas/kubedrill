source /questions/_shared/exam.sh
fresh_ns ingress-41
kubectl delete ingressclass ingress-41-edge --ignore-not-found
