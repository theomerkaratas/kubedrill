helm repo add podinfo https://stefanprodan.github.io/podinfo --force-update
helm repo update podinfo

kubectl delete namespace finance --ignore-not-found --timeout=120s
helm install billing podinfo/podinfo -n finance --create-namespace --version 6.7.0
helm upgrade billing podinfo/podinfo -n finance --version 6.7.1 --set logLevel=warn
helm upgrade billing podinfo/podinfo -n finance --version 6.7.1 --set logLevel=error --set-string ui.message='Billing EU'
on "$CONTROLPLANE" 'rm -rf /course/7 && mkdir -p /course/7'
