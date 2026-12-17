source /questions/_shared/learn.sh
helm uninstall probe-operator -n probe-system --wait 2>/dev/null || true
kubectl delete crd uptimechecks.lab.kubedrill.io --ignore-not-found --timeout=60s
kubectl delete namespace probe-system --ignore-not-found --timeout=180s
fresh_dir /course/sim-c/2
put /course/sim-c/2/chart/Chart.yaml <<'EOF'
apiVersion: v2
name: probe-operator
version: 1.0.0
EOF
put /course/sim-c/2/chart/values.yaml <<'EOF'
crds:
  enabled: false
EOF
put /course/sim-c/2/chart/templates/crd.yaml <<'EOF'
{{- if .Values.crds.enabled }}
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: uptimechecks.lab.kubedrill.io
spec:
  group: lab.kubedrill.io
  scope: Cluster
  names: {kind: UptimeCheck, plural: uptimechecks, singular: uptimecheck}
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
put /course/sim-c/2/chart/templates/configmap.yaml <<'EOF'
apiVersion: v1
kind: ConfigMap
metadata:
  name: {{ .Release.Name }}-config
data:
  mode: lab
EOF
put /course/sim-c/2/resource.yaml <<'EOF'
apiVersion: lab.kubedrill.io/v1
kind: UptimeCheck
metadata:
  name: homepage
spec:
  owner: platform
EOF
