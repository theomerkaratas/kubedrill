helm repo add podinfo https://stefanprodan.github.io/podinfo --force-update
helm repo update podinfo

for ns in payments payments-test search; do kubectl delete namespace $ns --ignore-not-found --timeout=120s; done
helm install invoice -n payments --create-namespace podinfo/podinfo --version 6.7.1
helm install invoice-preview -n payments-test --create-namespace podinfo/podinfo --version 6.6.0
helm install indexer -n search --create-namespace podinfo/podinfo --version 6.7.1
on "$CONTROLPLANE" 'rm -rf /course/5 && mkdir -p /course/5'
