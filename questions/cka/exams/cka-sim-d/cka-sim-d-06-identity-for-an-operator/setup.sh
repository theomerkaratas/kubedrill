source /questions/_shared/exam.sh
kubectl delete clusterrolebinding d-deployment-viewer --ignore-not-found
kubectl delete clusterrole d-deployment-viewer --ignore-not-found
fresh_ns d-observe
