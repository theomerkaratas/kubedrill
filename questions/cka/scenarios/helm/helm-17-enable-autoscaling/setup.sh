helm repo add podinfo https://stefanprodan.github.io/podinfo --force-update
helm repo update podinfo

kubectl delete namespace team-cetus --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/17 && mkdir -p /course/17'
helm install cetus-api podinfo/podinfo -n team-cetus --create-namespace --version 6.7.0 \
  --set-string ui.message='Cetus' --set logLevel=warn
