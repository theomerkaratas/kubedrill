source /questions/_shared/exam.sh
kubectl delete namespace i-pear --ignore-not-found --timeout=180s
kubectl delete pv i-pear-pv --ignore-not-found --timeout=60s
fresh_ns i-pear
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: PersistentVolume
metadata: {name: i-pear-pv}
spec:
  capacity: {storage: 120Mi}
  accessModes: [ReadWriteOnce]
  storageClassName: i-manual
  hostPath: {path: /var/tmp/kubedrill-i-pear}
YAML
