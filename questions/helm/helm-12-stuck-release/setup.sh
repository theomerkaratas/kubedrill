helm repo add podinfo https://stefanprodan.github.io/podinfo --force-update
helm repo update podinfo

kubectl delete namespace team-draco --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/12 && mkdir -p /course/12'
helm install draco-api podinfo/podinfo -n team-draco --create-namespace --version 6.7.0 --wait --timeout 240s
# An upgrade that can never become ready, killed while it waits
# (2 replicas: the chart allows 1 unavailable Pod, so with a single replica --wait would return at once)
on "$CONTROLPLANE" 'KUBECONFIG=/etc/kubernetes/admin.conf timeout -s KILL 20 helm upgrade draco-api podinfo/podinfo -n team-draco --version 6.7.0 --set replicaCount=2 --set-string image.tag=6.7.0-broken --wait --timeout 300s' || true
helm list -n team-draco --pending -q | grep -qx draco-api
