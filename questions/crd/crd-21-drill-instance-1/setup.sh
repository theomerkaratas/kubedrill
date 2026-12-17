source /questions/_shared/learn.sh
fresh_ns drcrd21
fresh_dir /course/drcrd21
kubectl delete crd backups.drcrd21.drill.io --ignore-not-found
kubectl apply -f - <<EOF
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: backups.drcrd21.drill.io
spec:
  group: drcrd21.drill.io
  scope: Namespaced
  names: {kind: Backup, plural: backups, singular: backup}
  versions:
    - name: v1
      served: true
      storage: true
      schema:
        openAPIV3Schema:
          type: object
          x-kubernetes-preserve-unknown-fields: true
EOF
kubectl wait --for=condition=Established crd/backups.drcrd21.drill.io --timeout=60s
sleep 2
