source /questions/_shared/volumes.sh
fresh_ns vol-db
for n in 1 2 3; do
  kubectl delete pv "db-pv-$n" --ignore-not-found --timeout=60s
  host_pv "db-pv-$n" db 1Gi
done
kubectl label pv db-pv-1 app=postgres
kubectl label pv db-pv-2 app=mysql
kubectl label pv db-pv-3 app=redis
on "$WORKER" 'echo "customers" > /opt/cka-lab/db-pv-2/tables.txt'
on "$CONTROLPLANE" 'rm -rf /course/vol10'
put /course/vol10/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: mysql
  namespace: vol-db
spec:
  replicas: 1
  selector:
    matchLabels:
      app: mysql
  template:
    metadata:
      labels:
        app: mysql
    spec:
      containers:
        - name: mysql
          image: busybox:1.36
          command: ["sh", "-c", "test -f /var/lib/mysql/tables.txt || { echo 'no data found'; exit 1; }; sleep 1d"]
          volumeMounts:
            - name: data
              mountPath: /var/lib/mysql
      volumes:
        - name: data
          persistentVolumeClaim:
            claimName: ""
EOF
