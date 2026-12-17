source /questions/_shared/exam.sh
fresh_dir /course/api-35
kubectl -n px-stuck patch configmap old-lock --type=merge -p '{"metadata":{"finalizers":null}}' 2>/dev/null || true
fresh_ns px-stuck
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<EOF
apiVersion: v1
kind: ConfigMap
metadata:
  name: old-lock
  namespace: px-stuck
  finalizers: [lab.kubedrill.io/cleanup]
EOF
kubectl -n px-stuck delete configmap old-lock --wait=false
KUBEDRILL_SETUP
