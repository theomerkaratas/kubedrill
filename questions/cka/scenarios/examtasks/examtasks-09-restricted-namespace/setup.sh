source /questions/_shared/constraint.sh
fresh_ns banking
kubectl label namespace banking pod-security.kubernetes.io/enforce=restricted
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: ledger-sync
  namespace: banking
spec:
  replicas: 1
  selector:
    matchLabels: {app: ledger-sync}
  template:
    metadata:
      labels: {app: ledger-sync}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: busybox:1.36
          command: [sleep, 1d]
YAML
freeze t09n namespace/banking default '{.metadata.uid} {.metadata.labels}'
freeze t09d deploy/ledger-sync banking '{.spec.template.spec.containers[*].image} {.spec.template.spec.containers[*].command}'
