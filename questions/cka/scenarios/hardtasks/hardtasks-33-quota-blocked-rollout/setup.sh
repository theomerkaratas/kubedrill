source /questions/_shared/exam.sh
fresh_ns hardtasks-33
kubectl -n hardtasks-33 create quota cap --hard=requests.cpu=200m,requests.memory=256Mi
kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: Deployment
metadata: {name: batch, namespace: hardtasks-33}
spec:
  replicas: 4
  strategy: {type: Recreate}
  selector: {matchLabels: {app: batch}}
  template:
    metadata: {labels: {app: batch}}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: c
          image: nginx:1.27-alpine
          resources: {requests: {cpu: 100m, memory: 128Mi}}
YAML
