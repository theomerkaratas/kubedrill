# Helpers for the "Learn" scenarios. Source from setup.sh and check.sh.

fresh_ns() {
  local i
  kubectl delete namespace "$1" --ignore-not-found --timeout=180s
  kubectl create namespace "$1"
  if declare -F kd_own >/dev/null; then kd_own namespace "$1"; fi
  for i in $(seq 30); do
    kubectl -n "$1" get serviceaccount default >/dev/null 2>&1 && return 0
    sleep 1
  done
  return 1
}

# fresh_dir DIR: an empty working directory on the control plane
fresh_dir() {
  on "$CONTROLPLANE" "rm -rf '$1' && mkdir -p '$1'" || return
  if declare -F kd_record >/dev/null; then kd_record "dir $1"; fi
}

# learn_chart DIR: a chart small enough to read completely
learn_chart() {
  put "$1/Chart.yaml" <<'YAML'
apiVersion: v2
name: hello
description: A very small chart for learning Helm
version: 0.1.0
appVersion: "1.0"
YAML
  put "$1/values.yaml" <<'YAML'
replicas: 1
message: hello
image:
  repository: nginx
  tag: 1.27-alpine
YAML
  put "$1/templates/deployment.yaml" <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: {{ .Release.Name }}-hello
spec:
  replicas: {{ .Values.replicas }}
  selector:
    matchLabels:
      app: {{ .Release.Name }}-hello
  template:
    metadata:
      labels:
        app: {{ .Release.Name }}-hello
    spec:
      containers:
        - name: web
          image: "{{ .Values.image.repository }}:{{ .Values.image.tag }}"
YAML
  put "$1/templates/configmap.yaml" <<'YAML'
apiVersion: v1
kind: ConfigMap
metadata:
  name: {{ .Release.Name }}-hello
data:
  message: {{ .Values.message | quote }}
YAML
  put "$1/templates/service.yaml" <<'YAML'
apiVersion: v1
kind: Service
metadata:
  name: {{ .Release.Name }}-hello
spec:
  selector:
    app: {{ .Release.Name }}-hello
  ports:
    - port: 80
YAML
}

# For check.sh
is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }
file_is() { [ "$(on "$CONTROLPLANE" "cat '$1'" | tr -d '[:space:]')" = "$2" ]; }
deployed() { helm list -n "$1" --filter "^$2\$" --deployed -q | grep -qx "$2"; }

# The Gateway API resources are not part of a plain cluster. These minimal CRDs are
# enough to create and inspect them; no controller runs, so no traffic is routed.
gateway_crds() {
  local kind plural scope version
  while read -r kind plural scope version; do
    kubectl apply -f - <<YAML
apiVersion: apiextensions.k8s.io/v1
kind: CustomResourceDefinition
metadata:
  name: $plural.gateway.networking.k8s.io
  annotations:
    api-approved.kubernetes.io: "unapproved, minimal definition for the kubedrill lab"
spec:
  group: gateway.networking.k8s.io
  scope: $scope
  names: {kind: $kind, plural: $plural, singular: $(echo "$kind" | tr 'A-Z' 'a-z')}
  versions:
    - name: $version
      served: true
      storage: true
      schema:
        openAPIV3Schema:
          type: object
          x-kubernetes-preserve-unknown-fields: true
YAML
    kubectl wait --for=condition=Established "crd/$plural.gateway.networking.k8s.io" --timeout=60s </dev/null
  done <<'LIST'
GatewayClass gatewayclasses Cluster v1
Gateway gateways Namespaced v1
HTTPRoute httproutes Namespaced v1
GRPCRoute grpcroutes Namespaced v1
ReferenceGrant referencegrants Namespaced v1beta1
LIST
}
