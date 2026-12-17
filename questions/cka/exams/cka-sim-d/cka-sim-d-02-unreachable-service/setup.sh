source /questions/_shared/exam.sh
fresh_ns d-catalog
kubectl -n d-catalog create deployment catalog --image=nginx:1.27-alpine --replicas=2
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Service
metadata: {name: catalog, namespace: d-catalog}
spec:
  selector: {app: catalogue}
  ports: [{port: 80, targetPort: 8081}]
YAML
