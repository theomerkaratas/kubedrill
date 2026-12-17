source /questions/_shared/constraint.sh
fresh_dir /course/hard/17
fresh_ns hard-operator
kubectl -n hard-operator create serviceaccount backup-bot
kubectl apply -f - <<'YAML'
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: dbbackups.ops.kubedrill.io
spec:
  group: ops.kubedrill.io
  scope: Namespaced
  names: {kind: DatabaseBackup, plural: dbbackups, singular: dbbackup}
  versions:
    - name: v1
      served: true
      storage: true
      subresources: {status: {}}
      schema:
        openAPIV3Schema:
          type: object
          x-kubernetes-preserve-unknown-fields: true
YAML
kubectl wait --for=condition=Established crd/dbbackups.ops.kubedrill.io --timeout=60s
