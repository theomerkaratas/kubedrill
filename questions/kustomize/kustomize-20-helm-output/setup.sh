helm repo add podinfo https://stefanprodan.github.io/podinfo --force-update
helm repo update podinfo
kubectl delete namespace k-vendor --ignore-not-found --timeout=120s
kubectl create namespace k-vendor
on "$CONTROLPLANE" 'rm -rf /course/k20 && mkdir -p /course/k20'
