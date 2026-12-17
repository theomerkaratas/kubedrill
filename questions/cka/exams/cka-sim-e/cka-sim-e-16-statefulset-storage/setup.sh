source /questions/_shared/exam.sh
fresh_ns e-metrics
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Service
metadata: {name: tsdb, namespace: e-metrics}
spec:
  clusterIP: None
  selector: {app: tsdb}
  ports: [{port: 80}]
YAML
