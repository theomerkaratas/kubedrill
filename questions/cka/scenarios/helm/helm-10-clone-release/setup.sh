helm repo add podinfo https://stefanprodan.github.io/podinfo --force-update
helm repo update podinfo

for ns in staging production; do kubectl delete namespace $ns --ignore-not-found --timeout=120s; done
helm install catalog podinfo/podinfo -n staging --create-namespace --version 6.7.0 \
  --set replicaCount=1 --set logLevel=warn --set-string ui.message='Catalog 2026' --set-string ui.color='#118844'
