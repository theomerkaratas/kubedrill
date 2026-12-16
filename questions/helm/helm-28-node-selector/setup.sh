helm repo add podinfo https://stefanprodan.github.io/podinfo --force-update
helm repo update podinfo

kubectl delete namespace team-corvus --ignore-not-found --timeout=120s
kubectl label node "$WORKER" disktype=ssd --overwrite
helm install index-api podinfo/podinfo -n team-corvus --create-namespace --version 6.7.1 \
  --set-string ui.message='Corvus index'
