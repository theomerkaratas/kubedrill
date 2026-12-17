source /questions/_shared/exam.sh
fresh_ns team-pavo
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Service
metadata: {name: queue, namespace: team-pavo}
spec:
  clusterIP: None
  selector: {app: queue}
  ports: [{port: 80}]
YAML
