source /questions/_shared/exam.sh
fresh_ns g-frontend
fresh_ns g-databases
fresh_ns g-backend-api
fresh_dir /course/sim-g/12
policy() {
  put "/course/sim-g/12/policy-$1.yaml" <<YAML
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: backend-access-$1
  namespace: g-backend-api
spec:
  podSelector: {}
  policyTypes: [Ingress]
  ingress:
    - from:
$2
YAML
}
policy a '        - namespaceSelector: {}'
policy b '        - namespaceSelector:
            matchLabels:
              kubernetes.io/metadata.name: g-frontend'
policy c '        - namespaceSelector:
            matchLabels:
              kubernetes.io/metadata.name: g-frontend
        - namespaceSelector:
            matchLabels:
              kubernetes.io/metadata.name: g-databases'
