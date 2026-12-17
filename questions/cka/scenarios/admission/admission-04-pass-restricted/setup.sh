source /questions/_shared/learn.sh
fresh_ns ad04
fresh_dir /course/ad04
kubectl label namespace ad04 pod-security.kubernetes.io/enforce=restricted
