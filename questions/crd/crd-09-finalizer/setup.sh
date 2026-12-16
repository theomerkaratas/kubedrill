source /questions/_shared/learn.sh
fresh_ns cr09
fresh_dir /course/cr09
if kubectl get crd backups.cr09.example.com >/dev/null 2>&1; then kubectl -n cr09 patch backups.cr09.example.com stuck --type=merge -p '{"metadata":{"finalizers":null}}' 2>/dev/null || true; fi
kubectl delete crd backups.cr09.example.com --ignore-not-found --timeout=60s
kubectl apply -f - <<EOF
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: backups.cr09.example.com
spec:
  group: cr09.example.com
  scope: Namespaced
  names: {kind: Backup, plural: backups, singular: backup}
  versions:
    - name: v1
      served: true
      storage: true
      schema:
        openAPIV3Schema:
          type: object
          properties:
            spec:
              type: object
              properties:
                database: {type: string, description: "Name of the database to back up"}
EOF
kubectl wait --for=condition=Established crd/backups.cr09.example.com --timeout=60s
kubectl apply -f - <<EOF
apiVersion: cr09.example.com/v1
kind: Backup
metadata:
  name: stuck
  namespace: cr09
  finalizers: [example.com/cleanup]
spec: {database: orders}
EOF
kubectl -n cr09 delete backups.cr09.example.com stuck --wait=false
