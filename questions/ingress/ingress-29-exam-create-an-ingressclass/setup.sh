source /questions/_shared/exam.sh
fresh_ns ix-int
fresh_dir /course/ingress-29
node_sh <<'KUBEDRILL_SETUP'
kubectl delete ingressclass ix-internal --ignore-not-found
KUBEDRILL_SETUP
