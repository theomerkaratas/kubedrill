source /questions/_shared/volumes.sh
fresh_ns vol-queue
kubectl apply -f - <<EOF
apiVersion: v1
kind: Service
metadata:
  name: queue
  namespace: vol-queue
spec:
  clusterIP: None
  selector:
    app: queue
  ports:
    - port: 6379
EOF
