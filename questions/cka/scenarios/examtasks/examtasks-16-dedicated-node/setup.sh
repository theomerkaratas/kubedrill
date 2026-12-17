source /questions/_shared/constraint.sh
fresh_ns render
kubectl taint node cka-worker kubedrill.io/dedicated=batch:NoSchedule --overwrite
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: encoder
  namespace: render
spec:
  replicas: 1
  selector:
    matchLabels: {app: encoder}
  template:
    metadata:
      labels: {app: encoder}
    spec:
      terminationGracePeriodSeconds: 0
      nodeSelector: {kubernetes.io/hostname: cka-worker}
      containers:
        - name: main
          image: busybox:1.36
          command: [sleep, 1d]
YAML
