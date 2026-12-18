source /questions/_shared/constraint.sh
fresh_ns harder-07
kubectl taint node cka-worker kubedrill.io/dedicated=batch:NoSchedule --overwrite
kubectl label node cka-worker kubedrill.io/pool=batch --overwrite
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: crunch, namespace: harder-07}
spec:
  replicas: 1
  selector: {matchLabels: {app: crunch}}
  template:
    metadata: {labels: {app: crunch}}
    spec:
      terminationGracePeriodSeconds: 0
      nodeSelector: {kubedrill.io/pool: gpu}
      containers:
        - name: main
          image: busybox:1.36
          command: [sleep, 1d]
          resources: {requests: {cpu: "64"}}
YAML
freeze h07t node/cka-worker default '{.spec.taints} {.metadata.labels.kubedrill\.io/pool}'
