source /questions/_shared/exam.sh
kubectl delete namespace j-plum --ignore-not-found --timeout=180s
kubectl delete pv j-plum-pv --ignore-not-found --timeout=60s
fresh_ns j-plum
fresh_dir /course/sim-j/8
put /course/sim-j/8/plum-pod.yaml <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: plum-pod
  namespace: j-plum
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: web
      image: nginx:1.27-alpine
YAML
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: PersistentVolume
metadata: {name: j-plum-pv}
spec:
  capacity: {storage: 130Mi}
  accessModes: [ReadWriteOnce]
  storageClassName: j-plum
  hostPath: {path: /var/tmp/kubedrill-j-plum}
YAML
