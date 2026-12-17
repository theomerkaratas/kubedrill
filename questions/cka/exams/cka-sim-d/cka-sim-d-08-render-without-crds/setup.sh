source /questions/_shared/exam.sh
fresh_dir /course/sim-d/8
put /course/sim-d/8/chart/Chart.yaml <<'YAML'
apiVersion: v2
name: deployer
version: 2.4.1
YAML
put /course/sim-d/8/chart/values.yaml <<'YAML'
replicas: 1
crds:
  install: true
YAML
put /course/sim-d/8/chart/templates/crd.yaml <<'YAML'
{{- if .Values.crds.install }}
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: syncs.gitops.kubedrill.io
spec:
  group: gitops.kubedrill.io
  scope: Namespaced
  names: {kind: Sync, plural: syncs}
  versions:
    - name: v1
      served: true
      storage: true
      schema:
        openAPIV3Schema: {type: object}
{{- end }}
YAML
put /course/sim-d/8/chart/templates/deployment.yaml <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: {{ .Release.Name }}
  namespace: {{ .Release.Namespace }}
spec:
  replicas: {{ .Values.replicas }}
  selector:
    matchLabels: {app: {{ .Release.Name }}}
  template:
    metadata:
      labels: {app: {{ .Release.Name }}}
    spec:
      containers:
        - name: deployer
          image: nginx:1.27-alpine
YAML
