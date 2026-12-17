source /questions/_shared/exam.sh
fresh_ns admission-33
kubectl label namespace admission-33 pod-security.kubernetes.io/enforce=restricted
