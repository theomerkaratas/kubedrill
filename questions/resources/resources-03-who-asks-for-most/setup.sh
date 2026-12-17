source /questions/_shared/exam.sh
fresh_ns inventory
fresh_dir /course/resources/3
while read -r name mem; do
  kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: Deployment
metadata: {name: $name, namespace: inventory}
spec:
  replicas: 0
  selector: {matchLabels: {app: $name}}
  template:
    metadata: {labels: {app: $name}}
    spec:
      containers:
        - name: app
          image: nginx:1.27-alpine
          resources: {requests: {memory: $mem}}
YAML
done <<'LIST'
alpha 750M
bravo 720Mi
charlie 715000Ki
delta 742M
LIST
