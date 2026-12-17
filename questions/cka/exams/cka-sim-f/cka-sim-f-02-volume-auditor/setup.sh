source /questions/_shared/exam.sh
kubectl delete clusterrolebinding f-volume-auditor-binding --ignore-not-found
kubectl delete clusterrole f-volume-auditor --ignore-not-found
fresh_ns f-audit
