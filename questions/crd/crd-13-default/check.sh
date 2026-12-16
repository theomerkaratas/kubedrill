source /questions/_shared/learn.sh
d() { [ "$(printf '%s\n' 'apiVersion: cr13.example.com/v1' 'kind: Report' 'metadata: {name: probe, namespace: cr13}' 'spec: {}' | kubectl apply --dry-run=server -o jsonpath='{.spec.format}' -f -)" = pdf ]; }
check "An empty Report gets format pdf" d
