source /questions/_shared/exam.sh
kubectl delete namespace l-coconut --ignore-not-found --timeout=180s
kubectl delete pv l-coconut-pv --ignore-not-found --timeout=60s
kubectl delete storageclass l-coconut --ignore-not-found
fresh_ns l-coconut
kubectl apply -f - <<'YAML'
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata: {name: l-coconut}
provisioner: kubernetes.io/no-provisioner
YAML
