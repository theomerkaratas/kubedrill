source /questions/_shared/volumes.sh
fresh_ns vol-wiki
kubectl delete pv wiki-pv --ignore-not-found --timeout=60s
host_pv wiki-pv wiki 1Gi
on "$WORKER" 'echo "wiki pages" > /opt/cka-lab/wiki-pv/pages.txt'
kubectl apply -f - <<EOF
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: wiki-old
  namespace: vol-wiki
spec:
  accessModes: [ReadWriteOnce]
  storageClassName: wiki
  volumeName: wiki-pv
  resources:
    requests:
      storage: 1Gi
EOF
kubectl -n vol-wiki wait --for=jsonpath='{.status.phase}'=Bound pvc/wiki-old --timeout=60s
kubectl -n vol-wiki delete pvc wiki-old
kubectl wait --for=jsonpath='{.status.phase}'=Released pv/wiki-pv --timeout=60s
