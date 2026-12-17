source /questions/_shared/learn.sh
fresh_ns ad05
fresh_dir /course/ad05
kubectl label namespace ad05 pod-security.kubernetes.io/enforce=restricted
kubectl -n ad05 create deployment web --image=nginx:1.27-alpine
