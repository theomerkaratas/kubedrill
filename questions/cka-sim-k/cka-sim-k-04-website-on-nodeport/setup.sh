source /questions/_shared/exam.sh
fresh_ns k-flyer
kubectl -n k-flyer create deployment flyer-web --image=nginx:1.27-alpine
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Service
metadata: {name: flyer-web, namespace: k-flyer}
spec:
  type: NodePort
  selector: {app: flyer}
  ports: [{port: 80, targetPort: 8089, nodePort: 31842}]
YAML
