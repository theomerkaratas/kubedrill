source /questions/_shared/learn.sh
fresh_ns cr06
fresh_dir /course/cr06
kubectl delete crd backups.cr06.example.com --ignore-not-found --timeout=60s
kubectl apply -f - <<EOF
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: backups.cr06.example.com
spec:
  group: cr06.example.com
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
                retentionDays: {type: integer}
EOF
kubectl wait --for=condition=Established crd/backups.cr06.example.com --timeout=60s
