source /questions/_shared/exam.sh
fresh_ns extra-rc
kubectl delete runtimeclass fast --ignore-not-found
