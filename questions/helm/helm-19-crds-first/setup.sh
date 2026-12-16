helm uninstall backup-operator -n backup --wait 2>/dev/null || true
kubectl delete namespace backup --ignore-not-found --timeout=120s
kubectl delete crd backupjobs.lab.example.com --ignore-not-found --timeout=60s
on "$CONTROLPLANE" 'rm -rf /course/19'
put /course/19/backup-operator/Chart.yaml <<'EOF'
apiVersion: v2
name: backup-operator
type: application
version: 0.5.0
EOF
put /course/19/backup-operator/crds/backupjobs.yaml <<'EOF'
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: backupjobs.lab.example.com
spec:
  group: lab.example.com
  scope: Namespaced
  names:
    kind: BackupJob
    plural: backupjobs
    singular: backupjob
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
                schedule:
                  type: string
EOF
put /course/19/backup-operator/templates/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: {{ .Release.Name }}
spec:
  replicas: 1
  selector:
    matchLabels:
      app: {{ .Release.Name }}
  template:
    metadata:
      labels:
        app: {{ .Release.Name }}
    spec:
      containers:
        - name: operator
          image: nginx:1.27-alpine
EOF
