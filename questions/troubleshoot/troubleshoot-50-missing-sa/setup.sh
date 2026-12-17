source /questions/_shared/exam.sh
fresh_ns troubleshoot-50
kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: Deployment
metadata: {name: audit, namespace: troubleshoot-50}
spec:
  selector: {matchLabels: {app: audit}}
  template:
    metadata: {labels: {app: audit}}
    spec:
      serviceAccountName: auditor
      containers: [{name: web, image: "nginx:1.27-alpine"}]
YAML
