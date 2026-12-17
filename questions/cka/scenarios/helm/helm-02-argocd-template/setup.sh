helm repo remove argo 2>/dev/null || true
kubectl delete namespace argocd --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/2 && mkdir -p /course/2'
