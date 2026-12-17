source /questions/_shared/exam.sh
kubectl delete clusterrolebinding h-release-viewer-binding --ignore-not-found
kubectl delete clusterrole h-release-viewer --ignore-not-found
fresh_ns h-release
