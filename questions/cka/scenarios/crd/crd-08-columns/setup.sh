source /questions/_shared/learn.sh
fresh_ns cr08
fresh_dir /course/cr08
kubectl delete crd backups.cr08.example.com --ignore-not-found --timeout=60s
kubectl apply -f - <<EOF
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: backups.cr08.example.com
spec:
  group: cr08.example.com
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
kubectl wait --for=condition=Established crd/backups.cr08.example.com --timeout=60s
kubectl apply -f - <<EOF
apiVersion: cr08.example.com/v1
kind: Backup
metadata: {name: nightly, namespace: cr08}
spec: {database: orders}
EOF
