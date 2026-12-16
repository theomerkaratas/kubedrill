helm repo add podinfo https://stefanprodan.github.io/podinfo --force-update
helm repo update podinfo

kubectl delete namespace team-orion --ignore-not-found --timeout=120s
helm install orion-web podinfo/podinfo -n team-orion --create-namespace --version 6.7.0 \
  --set replicaCount=2 --set-string ui.message='Orion production' --set-string ui.color='#ff8800' --set logLevel=warn
