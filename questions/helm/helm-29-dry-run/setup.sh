helm repo add podinfo https://stefanprodan.github.io/podinfo --force-update
helm repo update podinfo

kubectl delete namespace team-indus --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/29 && mkdir -p /course/29'
helm install quote-api podinfo/podinfo -n team-indus --create-namespace --version 6.7.0
