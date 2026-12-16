helm repo add podinfo https://stefanprodan.github.io/podinfo --force-update
helm repo update podinfo

kubectl delete namespace team-yak --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/37 && mkdir -p /course/37'
