source /questions/_shared/exam.sh
kubectl delete namespace j-olive --ignore-not-found --timeout=180s
kubectl delete pv j-olive-pv --ignore-not-found --timeout=60s
fresh_ns j-olive
fresh_dir /course/sim-j/11
put /course/sim-j/11/olive-app.yaml <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: olive-app
  namespace: j-olive
spec:
  replicas: 1
  selector:
    matchLabels:
      app: olive-app
  template:
    metadata:
      labels:
        app: olive-app
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: app
          image: nginx:1.27-alpine
          volumeMounts:
            - name: app-data
              mountPath: /data
      volumes:
        - name: app-data
          emptyDir: {}
YAML
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: PersistentVolume
metadata: {name: j-olive-pv}
spec:
  capacity: {storage: 150Mi}
  accessModes: [ReadWriteOnce]
  storageClassName: j-olive
  hostPath: {path: /var/tmp/kubedrill-j-olive}
YAML
