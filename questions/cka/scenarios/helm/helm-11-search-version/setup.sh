helm repo add podinfo https://stefanprodan.github.io/podinfo --force-update
helm repo update podinfo

kubectl delete namespace team-lyra --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/11 && mkdir -p /course/11'
