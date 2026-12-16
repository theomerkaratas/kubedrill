if kubectl get crd clusterissuers.cert-manager.io >/dev/null 2>&1; then
  kubectl delete clusterissuers --all --timeout=60s || true
fi
helm uninstall cert-manager -n cert-manager --wait 2>/dev/null || true
kubectl delete namespace cert-manager --ignore-not-found --timeout=180s
for crd in $(kubectl get crd -o name | grep 'cert-manager.io' || true); do kubectl delete "$crd" --timeout=60s; done
helm repo add jetstack https://charts.jetstack.io --force-update
helm repo update jetstack
on "$CONTROLPLANE" 'rm -rf /course/1'
put /course/1/cluster-issuer.yaml <<'EOF'
apiVersion: cert-manager.io/v1
kind: ClusterIssuer
metadata:
  name: selfsigned-issuer
spec:
  selfSigned: {}
EOF
