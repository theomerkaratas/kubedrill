helm repo add podinfo https://stefanprodan.github.io/podinfo --force-update
helm repo update podinfo

kubectl delete namespace team-raven --ignore-not-found --timeout=120s
helm install raven-web podinfo/podinfo -n team-raven --create-namespace --version 6.7.0 \
  --set-string ui.message='Raven' --set logLevel=warn
