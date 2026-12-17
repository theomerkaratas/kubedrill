source /questions/_shared/learn.sh
fresh_ns cr10
fresh_dir /course/cr10
kubectl delete crd backups.cr10.example.com --ignore-not-found --timeout=60s
kubectl apply -f - <<EOF
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: backups.cr10.example.com
spec:
  group: cr10.example.com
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
kubectl wait --for=condition=Established crd/backups.cr10.example.com --timeout=60s
kubectl apply -f - <<EOF
apiVersion: cr10.example.com/v1
kind: Backup
metadata: {name: keep-me, namespace: cr10}
spec: {database: orders}
EOF
