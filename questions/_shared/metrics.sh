# metrics-server for the scenarios with a HorizontalPodAutoscaler. Without it an HPA
# stays at <unknown> and never scales. Source from setup.sh.

# Installs metrics-server unless the cluster already has one. The scenarios can still be
# solved without it, so a failure here (no internet, for example) doesn't fail the setup.
ensure_metrics_server() {
  if kubectl get apiservice v1beta1.metrics.k8s.io >/dev/null 2>&1; then return 0; fi
  echo "Installing metrics-server"
  # A metrics-server from somewhere else (the Helm scenario) which no longer works
  if [ -n "$(kubectl -n kube-system get deployment -o name --field-selector metadata.name=metrics-server -l '!kubedrill.io/addon')" ]; then
    helm uninstall metrics-server -n kube-system --wait >/dev/null 2>&1 || true
    kubectl -n kube-system delete deployment,service,serviceaccount metrics-server --ignore-not-found --wait
  fi
  kubectl apply -f - <<'YAML' || { _no_metrics_server; return 0; }
apiVersion: v1
kind: ServiceAccount
metadata:
  name: metrics-server
  namespace: kube-system
  labels: {kubedrill.io/addon: metrics-server}
---
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: system:metrics-server
  labels: {kubedrill.io/addon: metrics-server}
rules:
  - apiGroups: [""]
    resources: [nodes/metrics]
    verbs: [get]
  - apiGroups: [""]
    resources: [pods, nodes]
    verbs: [get, list, watch]
---
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: system:metrics-server
  labels: {kubedrill.io/addon: metrics-server}
roleRef: {apiGroup: rbac.authorization.k8s.io, kind: ClusterRole, name: "system:metrics-server"}
subjects:
  - {kind: ServiceAccount, name: metrics-server, namespace: kube-system}
---
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: metrics-server:system:auth-delegator
  labels: {kubedrill.io/addon: metrics-server}
roleRef: {apiGroup: rbac.authorization.k8s.io, kind: ClusterRole, name: "system:auth-delegator"}
subjects:
  - {kind: ServiceAccount, name: metrics-server, namespace: kube-system}
---
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: metrics-server-auth-reader
  namespace: kube-system
  labels: {kubedrill.io/addon: metrics-server}
roleRef: {apiGroup: rbac.authorization.k8s.io, kind: Role, name: extension-apiserver-authentication-reader}
subjects:
  - {kind: ServiceAccount, name: metrics-server, namespace: kube-system}
---
apiVersion: v1
kind: Service
metadata:
  name: metrics-server
  namespace: kube-system
  labels: {kubedrill.io/addon: metrics-server}
spec:
  selector: {k8s-app: metrics-server}
  ports:
    - {name: https, port: 443, targetPort: https}
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: metrics-server
  namespace: kube-system
  labels: {kubedrill.io/addon: metrics-server}
spec:
  replicas: 1
  selector:
    matchLabels: {k8s-app: metrics-server}
  template:
    metadata:
      labels: {k8s-app: metrics-server}
    spec:
      serviceAccountName: metrics-server
      priorityClassName: system-cluster-critical
      containers:
        - name: metrics-server
          image: registry.k8s.io/metrics-server/metrics-server:v0.8.0
          args:
            - --cert-dir=/tmp
            - --secure-port=10250
            - --kubelet-preferred-address-types=InternalIP
            - --kubelet-use-node-status-port
            - --kubelet-insecure-tls
            - --metric-resolution=15s
          ports:
            - {name: https, containerPort: 10250}
          readinessProbe:
            httpGet: {path: /readyz, port: https, scheme: HTTPS}
            periodSeconds: 5
          resources:
            requests: {cpu: 50m, memory: 100Mi}
          securityContext:
            allowPrivilegeEscalation: false
            capabilities: {drop: [ALL]}
            readOnlyRootFilesystem: true
            runAsNonRoot: true
            runAsUser: 1000
            seccompProfile: {type: RuntimeDefault}
          volumeMounts:
            - {name: tmp, mountPath: /tmp}
      volumes:
        - name: tmp
          emptyDir: {}
---
apiVersion: apiregistration.k8s.io/v1
kind: APIService
metadata:
  name: v1beta1.metrics.k8s.io
  labels: {kubedrill.io/addon: metrics-server}
spec:
  group: metrics.k8s.io
  version: v1beta1
  groupPriorityMinimum: 100
  versionPriority: 100
  insecureSkipTLSVerify: true
  service: {name: metrics-server, namespace: kube-system}
YAML
  if kubectl -n kube-system rollout status deployment/metrics-server --timeout=120s &&
     kubectl wait --for=condition=Available apiservice/v1beta1.metrics.k8s.io --timeout=60s; then
    return 0
  fi
  _no_metrics_server
}

# A registered API which doesn't answer would block the deletion of Namespaces
_no_metrics_server() {
  echo "warning: metrics-server did not become ready, continuing without it"
  kubectl delete apiservice v1beta1.metrics.k8s.io --ignore-not-found || true
}

# Removes the metrics-server installed above, and nothing else.
remove_metrics_server() {
  local sel=kubedrill.io/addon=metrics-server
  kubectl delete apiservice,clusterrole,clusterrolebinding -l "$sel" --ignore-not-found
  kubectl -n kube-system delete deployment,service,serviceaccount,rolebinding -l "$sel" --ignore-not-found --wait
}
