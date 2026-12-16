helm repo add podinfo https://stefanprodan.github.io/podinfo --force-update
helm repo update podinfo

kubectl delete namespace team-atlas --ignore-not-found --timeout=120s
helm install atlas-ui podinfo/podinfo -n team-atlas --create-namespace --version 6.7.0 \
  --set-string ui.message='atlas v1'
helm upgrade atlas-ui podinfo/podinfo -n team-atlas --version 6.7.1 \
  --set-string ui.message='atlas v2' --set replicaCount=2
helm uninstall atlas-ui -n team-atlas --keep-history --wait
