helm repo add podinfo https://stefanprodan.github.io/podinfo --force-update
helm repo update podinfo

helm uninstall preview -n dmz --wait 2>/dev/null || true
kubectl delete namespace dmz --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/18 /tmp/podinfo-src && mkdir -p /course/18'
