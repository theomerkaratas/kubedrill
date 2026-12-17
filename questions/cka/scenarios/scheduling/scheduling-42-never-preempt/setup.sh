source /questions/_shared/exam.sh
fresh_ns scheduling-42
kubectl delete priorityclass scheduling-42-polite --ignore-not-found
