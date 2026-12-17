source /questions/_shared/exam.sh
fresh_ns j-warm
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata: {name: cache-warmer, namespace: j-warm}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: web
      image: nginx:1.27-alpine
      resources: {requests: {memory: 120Gi}}
YAML
