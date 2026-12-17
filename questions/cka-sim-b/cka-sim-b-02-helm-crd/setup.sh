source /questions/_shared/learn.sh
helm uninstall backup-operator -n backup-system --wait 2>/dev/null || true
kubectl delete crd backuppolicies.lab.kubedrill.io --ignore-not-found --timeout=60s
kubectl delete namespace backup-system --ignore-not-found --timeout=180s
fresh_dir /course/sim-b/2
put /course/sim-b/2/chart/Chart.yaml <<'EOF'
apiVersion: v2
name: backup-operator
version: 1.0.0
EOF
put /course/sim-b/2/chart/values.yaml <<'EOF'
crds:
  enabled: false
EOF
put /course/sim-b/2/chart/templates/crd.yaml <<'EOF'
{{- if .Values.crds.enabled }}
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: backuppolicies.lab.kubedrill.io
spec:
  group: lab.kubedrill.io
  scope: Cluster
  names: {kind: BackupPolicy, plural: backuppolicies, singular: backuppolicy}
  versions:
    - name: v1
      served: true
      storage: true
      schema:
        openAPIV3Schema:
          type: object
          x-kubernetes-preserve-unknown-fields: true
{{- end }}
EOF
put /course/sim-b/2/chart/templates/configmap.yaml <<'EOF'
apiVersion: v1
kind: ConfigMap
metadata:
  name: {{ .Release.Name }}-config
data:
  mode: lab
EOF
put /course/sim-b/2/resource.yaml <<'EOF'
apiVersion: lab.kubedrill.io/v1
kind: BackupPolicy
metadata:
  name: nightly
spec:
  owner: platform
EOF
