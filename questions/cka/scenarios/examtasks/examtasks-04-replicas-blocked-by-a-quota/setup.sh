source /questions/_shared/constraint.sh
fresh_ns payments-eu
kubectl -n payments-eu create quota team-quota --hard=requests.memory=320Mi,limits.memory=320Mi
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: gateway
  namespace: payments-eu
spec:
  replicas: 4
  strategy: {type: Recreate}
  selector:
    matchLabels: {app: gateway}
  template:
    metadata:
      labels: {app: gateway}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: busybox:1.36
          command: [sleep, 1d]
          resources:
            requests: {memory: 128Mi}
            limits: {memory: 128Mi}
YAML
freeze t04 resourcequota/team-quota payments-eu '{.metadata.uid} {.spec}'
