source /questions/_shared/constraint.sh
fresh_dir /course/hard/12
fresh_ns hard-ha
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: frontdoor
  namespace: hard-ha
spec:
  replicas: 2
  selector:
    matchLabels: {app: frontdoor}
  template:
    metadata:
      labels: {app: frontdoor}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: busybox:1.36
          command: [sleep, 1d]
YAML
kubectl -n hard-ha rollout status deploy/frontdoor --timeout=180s
freeze h12 deploy/frontdoor hard-ha '{.metadata.uid} {.spec.replicas} {.spec.template.spec.containers[*].image}'
