source /questions/_shared/exam.sh
fresh_ns troubleshoot-48
kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: Deployment
metadata: {name: meter, namespace: troubleshoot-48}
spec:
  selector: {matchLabels: {app: meter}}
  template:
    metadata: {labels: {app: meter}}
    spec:
      affinity:
        nodeAffinity:
          requiredDuringSchedulingIgnoredDuringExecution:
            nodeSelectorTerms:
              - matchExpressions: [{key: kubernetes.io/hostname, operator: In, values: [cka-wroker]}]
      containers: [{name: web, image: "nginx:1.27-alpine"}]
YAML
