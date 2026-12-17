source /questions/_shared/learn.sh
fresh_ns cr05
fresh_dir /course/cr05
kubectl delete crd backups.cr05.example.com --ignore-not-found --timeout=60s
kubectl apply -f - <<EOF
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: backups.cr05.example.com
spec:
  group: cr05.example.com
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
kubectl wait --for=condition=Established crd/backups.cr05.example.com --timeout=60s
kubectl apply -f - <<EOF
apiVersion: cr05.example.com/v1
kind: Backup
metadata: {name: monday, namespace: cr05}
spec: {database: orders}
EOF
kubectl apply -f - <<EOF
apiVersion: cr05.example.com/v1
kind: Backup
metadata: {name: friday, namespace: cr05}
spec: {database: payroll}
EOF
kubectl apply -f - <<EOF
apiVersion: cr05.example.com/v1
kind: Backup
metadata: {name: sunday, namespace: cr05}
spec: {database: catalog}
EOF
